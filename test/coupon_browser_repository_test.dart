import 'dart:async';
import 'package:cuponera/app_services.dart';
import 'package:cuponera/application/commands/coupons/issue_coupons_command.dart';
import 'package:cuponera/application/commands/distributors/distributor_commands.dart';
import 'package:cuponera/application/commands/promotions/promotion_commands.dart';
import 'package:cuponera/application/commands/redemption/redemption_command_service.dart';
import 'package:cuponera/application/commands/redemption/redemption_commands.dart';
import 'package:cuponera/data/local/drift/app_database.dart';
import 'package:cuponera/data/local/drift/drift_redemption_projection_store.dart';
import 'package:cuponera/data/repositories/drift_coupon_browser_repository.dart';
import 'package:cuponera/domain/coupons/coupon_browser.dart';
import 'package:cuponera/domain/coupons/coupon_validity.dart';
import 'package:cuponera/domain/coupons/issuance.dart';
import 'package:cuponera/domain/distributors/distributor.dart';
import 'package:cuponera/domain/promotions/promotion.dart';
import 'package:drift/native.dart';
import 'package:flutter_test/flutter_test.dart';
import 'support/coupon_fixtures.dart';

void main() {
  late AppDatabase db;
  late AppServices s;
  late IssuanceDraft draft;
  late DriftCouponBrowserRepository repository;
  late TestCouponIdentities ids;
  late CouponIssuance issuance;
  late DateTime now;
  Future<CouponIssuance> issue({
    CouponValidity? validity,
    DateTime? at,
    int? quantity,
  }) async {
    final d = IssuanceDraft(
      name: 'Emisión sintética',
      validity: validity ?? draft.validity,
      promotions: draft.promotions,
      allocations: quantity == null
          ? draft.allocations
          : [
              DistributorAllocation(draft.allocations.first.distributor, {
                'p1': quantity,
              }),
            ],
      paper: draft.paper,
      business: draft.business,
    );
    final command = IssueCouponsCommand.prepare(d, ids, at ?? couponTestTime);
    await s.couponCommands!.execute(command);
    return command.issuance;
  }

  Future<void> redeem(String id, DateTime at) async {
    final commands = RedemptionCommandService(
      events: s.couponCommands!.events,
      projection: DriftRedemptionProjectionStore(db),
      context: s.commands.context,
      clock: () => at,
    );
    await commands.redeem(
      RedeemCouponCommand(
        operationId: 'redeem-$id',
        couponId: id,
        occurredAt: at,
      ),
    );
  }

  setUp(() async {
    db = AppDatabase(NativeDatabase.memory());
    s = await AppServices.open(db);
    draft = await seedCouponCatalogs(s);
    ids = TestCouponIdentities('browse');
    now = DateTime.utc(2026, 12, 5, 18);
    repository = DriftCouponBrowserRepository(db, clock: () => now);
    issuance = await issue();
  });
  tearDown(() => db.close());
  test(
    'partitions current states, preserves redeemed after expiration and exact boundaries',
    () async {
      final expired = await issue(
        validity: CouponValidity(
          CouponDate(2026, 12, 2),
          CouponDate(2026, 12, 2),
        ),
      );
      await issue(
        validity: CouponValidity(
          CouponDate(2026, 12, 10),
          CouponDate(2026, 12, 20),
        ),
      );
      await redeem(
        issuance.batches.first.promotions.first.coupons.first.id,
        couponTestTime,
      );
      final oldId = expired.batches.first.promotions.first.coupons.first.id;
      await redeem(oldId, couponTestTime);
      final result = await repository.read(const CouponBrowseQuery(), now);
      expect(
        [
          result.summary.total,
          result.summary.available,
          result.summary.redeemed,
          result.summary.expired,
          result.summary.upcoming,
        ],
        [15, 4, 2, 4, 5],
      );
      expect(
        result.items.singleWhere((c) => c.id == oldId).statusAt(now),
        CouponViewStatus.redeemed,
      );
      final start = issuance.validity.validFrom,
          end = issuance.validity.expiresAt;
      final before = await repository.read(
        const CouponBrowseQuery(),
        start.subtract(const Duration(milliseconds: 1)),
      );
      expect(before.summary.available, 0);
      final atStart = await repository.read(const CouponBrowseQuery(), start);
      expect(atStart.summary.available, 8);
      final atEnd = await repository.read(const CouponBrowseQuery(), end);
      expect(atEnd.summary.available, 0);
      expect(atEnd.summary.redeemed, 2);
      final filtered = await repository.read(
        const CouponBrowseQuery(status: CouponViewStatus.expired),
        now,
      );
      expect(filtered.summary.total, 15);
      expect(filtered.matching, 4);
      expect(filtered.items, hasLength(4));
    },
  );
  test(
    'literal accent-insensitive search supports codes, snapshots, batch and issuance references',
    () async {
      final c = issuance.batches.first.promotions.first.coupons.first;
      for (final text in [
        c.folio,
        c.code,
        issuance.batches.first.id,
        'EMISION SINTETICA',
        'PROMOCIÓN FICTICIA 1',
        'promocion ficticia 1',
      ]) {
        expect(
          (await repository.read(
            CouponBrowseQuery(search: text),
            now,
          )).matching,
          greaterThan(0),
        );
      }
      for (final text in ['%', '_', "' OR 1=1 --"]) {
        expect(
          (await repository.read(
            CouponBrowseQuery(search: text),
            now,
          )).matching,
          0,
        );
      }
    },
  );
  test(
    'emission dates use inclusive business days and same cohort for all counts',
    () async {
      await issue(at: DateTime.utc(2026, 12, 3, 5, 59, 59));
      await issue(at: DateTime.utc(2026, 12, 3, 6));
      final result = await repository.read(
        CouponBrowseQuery(
          issuedFrom: CouponDate(2026, 12, 2),
          issuedThrough: CouponDate(2026, 12, 2),
        ),
        now,
      );
      expect(result.matching, 10);
      expect(result.summary.total, 10);
      expect(
        () => repository.read(
          CouponBrowseQuery(
            issuedFrom: CouponDate(2026, 12, 3),
            issuedThrough: CouponDate(2026, 12, 2),
          ),
          now,
        ),
        throwsArgumentError,
      );
    },
  );
  test(
    'identity filters and snapshots survive catalog edit and deactivation',
    () async {
      final d = (await s.distributors.watchActive().first).firstWhere(
        (d) => d.id == 'd1',
      );
      final p = (await s.promotions.watchActive().first).firstWhere(
        (p) => p.id == 'p1',
      );
      await s.commands.execute(
        UpdateDistributorCommand(
          operationId: 'rename-d',
          occurredAt: now,
          base: d,
          fields: DistributorFields(name: 'Nombre nuevo'),
        ),
      );
      await s.promotionCommands.execute(
        UpdatePromotionCommand(
          operationId: 'rename-p',
          occurredAt: now,
          base: p,
          fields: PromotionFields(
            name: 'Nombre nuevo',
            benefitName: 'Beneficio nuevo',
          ),
        ),
      );
      final d2 = (await s.distributors.watchActive().first).firstWhere(
        (d) => d.id == 'd1',
      );
      final p2 = (await s.promotions.watchActive().first).firstWhere(
        (p) => p.id == 'p1',
      );
      await s.commands.execute(
        DeactivateDistributorCommand(
          operationId: 'off-d',
          occurredAt: now,
          base: d2,
        ),
      );
      await s.promotionCommands.execute(
        DeactivatePromotionCommand(
          operationId: 'off-p',
          occurredAt: now,
          base: p2,
        ),
      );
      final result = await repository.read(
        const CouponBrowseQuery(distributorId: 'd1', promotionId: 'p1'),
        now,
      );
      expect(result.matching, 2);
      expect(result.distributors.map((o) => o.id), contains('d1'));
      expect(result.promotions.map((o) => o.id), contains('p1'));
      expect(result.items.first.distributor, 'Distribuidor ficticio 1');
      expect(result.items.first.benefit, 'Beneficio de prueba 1');
      final events = await db.select(db.events).get();
      await repository.readCoupon(result.items.first.id, now);
      expect(await db.select(db.events).get(), hasLength(events.length));
      expect(await db.select(db.redemptions).get(), isEmpty);
      expect(
        (await db.select(db.couponBatches).get()).every(
          (b) => b.status == 'prepared',
        ),
        isTrue,
      );
    },
  );
  test('stable pagination, page clamp and bounded size', () async {
    await issue(quantity: 25);
    final first = await repository.read(
      const CouponBrowseQuery(pageSize: 7),
      now,
    );
    final second = await repository.read(
      const CouponBrowseQuery(pageSize: 7, page: 1),
      now,
    );
    expect(first.matching, 30);
    expect(first.items, hasLength(7));
    expect(second.items, hasLength(7));
    expect(
      first.items
          .map((c) => c.id)
          .toSet()
          .intersection(second.items.map((c) => c.id).toSet()),
      isEmpty,
    );
    final tail = await repository.read(
      const CouponBrowseQuery(pageSize: 7, page: 999),
      now,
    );
    expect(tail.page, 4);
    expect(tail.items, hasLength(2));
    expect(
      () => repository.read(const CouponBrowseQuery(pageSize: 101), now),
      throwsArgumentError,
    );
  });
  test(
    'reacts to atomic redemption and updates open detail without writing',
    () async {
      final id = issuance.batches.first.promotions.first.coupons.first.id;
      final updated = Completer<CouponBrowsePage>(),
          detail = Completer<CouponDetailResult>();
      final initial = Completer<void>();
      final sub = repository.watch(const CouponBrowseQuery()).listen((data) {
        if (!initial.isCompleted) initial.complete();
        if (data.summary.redeemed == 1 && !updated.isCompleted) {
          updated.complete(data);
        }
      });
      final ds = repository.watchCoupon(id).listen((data) {
        if (data.coupon?.redeemedAt != null && !detail.isCompleted) {
          detail.complete(data);
        }
      });
      try {
        await initial.future.timeout(const Duration(seconds: 5));
        await redeem(id, now);
        expect(
          (await updated.future.timeout(
            const Duration(seconds: 5),
          )).summary.available,
          4,
        );
        expect(
          (await detail.future.timeout(
            const Duration(seconds: 5),
          )).coupon!.statusAt(now),
          CouponViewStatus.redeemed,
        );
      } finally {
        await sub.cancel();
        await ds.cancel();
      }
    },
  );
  test('clock transition refreshes even without database writes', () async {
    final end = issuance.validity.expiresAt;
    final started = DateTime.now();
    repository = DriftCouponBrowserRepository(
      db,
      clock: () => end
          .subtract(const Duration(milliseconds: 150))
          .add(DateTime.now().difference(started)),
    );
    final statuses = <int>[];
    final expired = Completer<void>();
    final sub = repository.watch(const CouponBrowseQuery()).listen((data) {
      statuses.add(data.summary.expired);
      if (data.summary.expired == 5 && !expired.isCompleted) expired.complete();
    });
    try {
      await expired.future.timeout(const Duration(seconds: 5));
      expect(statuses.first, 0);
      expect(statuses.last, 5);
    } finally {
      await sub.cancel();
    }
  });
  test('empty detail and inconsistent redemption state are explicit', () async {
    expect((await repository.readCoupon('unknown', now)).coupon, isNull);
    await db.customStatement(
      "UPDATE coupons SET status = 'redeemed' WHERE coupon_id = ?",
      [issuance.batches.first.promotions.first.coupons.first.id],
    );
    await expectLater(
      repository.read(const CouponBrowseQuery(), now),
      throwsStateError,
    );
  });
}
