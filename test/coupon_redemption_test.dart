import 'dart:io';
import 'package:cuponera/app_services.dart';
import 'package:cuponera/application/commands/redemption/redemption_commands.dart';
import 'package:cuponera/application/commands/redemption/redemption_command_service.dart';
import 'package:cuponera/application/events/business_event.dart';
import 'package:cuponera/application/events/handlers/redemption_event_handler.dart';
import 'package:cuponera/data/local/drift/app_database.dart';
import 'package:cuponera/data/local/drift/drift_event_history.dart';
import 'package:cuponera/data/local/drift/drift_redemption_projection_store.dart';
import 'package:cuponera/domain/redemption/coupon_redemption.dart';
import 'package:drift/native.dart';
import 'package:flutter_test/flutter_test.dart';
import 'support/coupon_fixtures.dart';

void main() {
  late AppDatabase db;
  late AppServices services;
  late String couponId, code;
  late DateTime now;
  late RedemptionCommandService commands;
  RedeemCouponCommand attempt([String id = 'redeem-test']) =>
      RedeemCouponCommand(operationId: id, couponId: couponId, occurredAt: now);
  setUp(() async {
    db = AppDatabase(NativeDatabase.memory());
    services = await AppServices.open(db);
    final issue = prepareCouponTest(await seedCouponCatalogs(services));
    await services.couponCommands!.execute(issue);
    final c = issue.issuance.batches.first.promotions.first.coupons.first;
    couponId = c.id;
    code = c.code;
    now = couponTestTime;
    commands = RedemptionCommandService(
      events: services.couponCommands!.events,
      projection: DriftRedemptionProjectionStore(db),
      context: services.commands.context,
      clock: () => now,
    );
  });
  tearDown(() => db.close());

  test('parser rejects samples, malformed content, URL and historic folio', () {
    for (final value in [
      '',
      'https://example.test',
      '123',
      'C-uuid',
      '1' * 65,
      'CPN1:abcd',
    ]) {
      expect(
        () => parseCouponCode(value),
        throwsA(
          isA<CouponRejected>().having(
            (e) => e.reason,
            'reason',
            CouponRejection.malformed,
          ),
        ),
      );
    }
    for (final value in ['000000000001', 'DEMO:${'A' * 32}']) {
      expect(
        () => parseCouponCode(value),
        throwsA(
          isA<CouponRejected>().having(
            (e) => e.reason,
            'reason',
            CouponRejection.sample,
          ),
        ),
      );
    }
    expect(parseCouponCode(' $code\n'), code);
    expect(parseCouponCode('CPN1:${'A' * 32}'), 'CPN1:${'A' * 32}');
  });
  test(
    'lookup uses immutable snapshots; prepared batches can redeem without delivery',
    () async {
      final found = (await services.redemptions!.findByCode(code))!;
      found.validate(now);
      expect(found.benefit, 'Beneficio de prueba 1');
      expect(found.terms, contains('Un solo uso'));
      expect(await services.redemptions!.findByCode('999999999999'), isNull);
      expect(
        (await db.select(db.couponBatches).get()).first.status,
        'prepared',
      );
      expect(await db.select(db.redemptions).get(), isEmpty);
      await commands.redeem(attempt());
      expect((await services.redemptions!.findByCode(code))!.redeemedAt, now);
    },
  );
  test(
    'one atomic canje, reattempt and replay keep identities, history and PDF snapshots',
    () async {
      final before = (await services.coupons!.watchIssuances().first).single
          .toJson();
      final command = attempt();
      await commands.redeem(command);
      final row = (await db.select(db.events).get()).last;
      expect(row.deliveryStatus, 'not_required');
      expect(row.applicationStatus, 'applied');
      expect(row.payloadJson, isNot(contains(code)));
      now = DateTime.utc(2027, 2, 1);
      await commands.redeem(command); // Lost response after expiration.
      await RedemptionEventHandler(
        DriftRedemptionProjectionStore(db),
      ).apply(eventFromRow(row));
      expect(await db.select(db.redemptions).get(), hasLength(1));
      expect(
        (await db.select(db.coupons).get()).where(
          (c) => c.status == 'redeemed',
        ),
        hasLength(1),
      );
      expect(
        (await services.coupons!.watchIssuances().first).single.toJson(),
        before,
      );
      expect(
        (await db.select(db.events).get()).where(
          (e) => e.eventType == 'coupon_redeemed',
        ),
        hasLength(1),
      );
      final changed = RedeemCouponCommand(
        operationId: command.operationId,
        couponId: command.couponId,
        occurredAt: command.occurredAt.add(const Duration(seconds: 1)),
      );
      await expectLater(
        commands.redeem(changed),
        throwsA(isA<OperationIdentityConflict>()),
      );
    },
  );
  test(
    'repeated presentation and concurrent confirmations give one success',
    () async {
      final results = await Future.wait([
        for (final id in ['one', 'two'])
          commands
              .redeem(attempt(id))
              .then<Object?>((_) => null, onError: (Object e) => e),
      ]);
      expect(results.where((r) => r == null), hasLength(1));
      expect(
        results.whereType<CouponRejected>().single.reason,
        CouponRejection.redeemed,
      );
      expect(await db.select(db.redemptions).get(), hasLength(1));
      await expectLater(
        commands.redeem(attempt('third')),
        throwsA(
          isA<CouponRejected>().having((e) => e.redeemedAt, 'date', isNotNull),
        ),
      );
    },
  );
  test(
    'start inclusive, end exclusive and expiration between lookup and confirm',
    () async {
      final c = (await services.redemptions!.findByCode(code))!;
      expect(
        () => c.validate(c.validFrom.subtract(const Duration(milliseconds: 1))),
        throwsA(
          isA<CouponRejected>().having(
            (e) => e.reason,
            'reason',
            CouponRejection.notStarted,
          ),
        ),
      );
      c.validate(c.validFrom);
      c.validate(c.expiresAt.subtract(const Duration(milliseconds: 1)));
      expect(
        () => c.validate(c.expiresAt),
        throwsA(
          isA<CouponRejected>().having(
            (e) => e.reason,
            'reason',
            CouponRejection.expired,
          ),
        ),
      );
      final oldAttempt = attempt();
      now = c.expiresAt;
      await expectLater(
        commands.redeem(oldAttempt),
        throwsA(
          isA<CouponRejected>().having(
            (e) => e.reason,
            'reason',
            CouponRejection.expired,
          ),
        ),
      );
      expect(await db.select(db.redemptions).get(), isEmpty);
    },
  );
  test(
    'failed status update rolls back event and redemption; same attempt can retry',
    () async {
      final count = (await db.select(db.events).get()).length;
      await db.customStatement(
        "CREATE TRIGGER reject_redemption BEFORE UPDATE OF status ON coupons WHEN NEW.status = 'redeemed' BEGIN SELECT RAISE(ABORT, 'synthetic failure'); END",
      );
      final command = attempt();
      await expectLater(commands.redeem(command), throwsA(anything));
      expect(await db.select(db.events).get(), hasLength(count));
      expect(await db.select(db.redemptions).get(), isEmpty);
      expect(
        (await services.redemptions!.findByCode(code))!.redeemedAt,
        isNull,
      );
      await db.customStatement('DROP TRIGGER reject_redemption');
      await commands.redeem(command);
      expect(await db.select(db.redemptions).get(), hasLength(1));
    },
  );
  test(
    'invalid payload/version, unknown ID and future timestamp do not write',
    () async {
      final count = (await db.select(db.events).get()).length;
      for (final version in [2, 3]) {
        final e = BusinessEvent(
          eventId: 'bad-$version',
          aggregateId: couponId,
          aggregateType: 'coupon',
          eventType: 'coupon_redeemed',
          payloadVersion: version,
          deviceId: services.commands.context.deviceId,
          operatorId: services.commands.context.operatorId,
          occurredAt: now,
          baseVersion: 0,
          payload: {'coupon_id': couponId},
        );
        await expectLater(
          commands.events.appendAndApply(
            e,
            refs: [LocalEventRef.affects('coupon', couponId)],
          ),
          throwsFormatException,
        );
      }
      await expectLater(
        commands.redeem(
          RedeemCouponCommand(
            operationId: 'unknown',
            couponId: 'missing',
            occurredAt: now,
          ),
        ),
        throwsA(isA<CouponRejected>()),
      );
      await expectLater(
        commands.redeem(
          RedeemCouponCommand(
            operationId: 'future',
            couponId: couponId,
            occurredAt: now.add(const Duration(days: 1)),
          ),
        ),
        throwsFormatException,
      );
      expect(await db.select(db.events).get(), hasLength(count));
      expect(await db.select(db.redemptions).get(), isEmpty);
    },
  );
  test('database enforces unique redemption even for a second event', () async {
    await commands.redeem(attempt());
    final row = (await db.select(db.redemptions).get()).single;
    await expectLater(
      db.customStatement(
        'INSERT INTO redemptions(coupon_id,event_id,redeemed_at) VALUES (?,?,?)',
        [couponId, row.eventId, row.redeemedAt],
      ),
      throwsA(anything),
    );
    expect(await db.select(db.redemptions).get(), hasLength(1));
  });
  test('file reopen retains canje and blocks another presentation', () async {
    await db.close();
    final directory = await Directory.systemTemp.createTemp(
      'cuponera_canjes_test_',
    );
    AppDatabase open() =>
        AppDatabase(NativeDatabase(File('${directory.path}/synthetic.sqlite')));
    var fileDb = open();
    try {
      var s = await AppServices.open(fileDb);
      final issue = prepareCouponTest(await seedCouponCatalogs(s));
      await s.couponCommands!.execute(issue);
      final c = issue.issuance.batches.first.promotions.first.coupons.first;
      await s.redemptionCommands!.redeem(
        RedeemCouponCommand(
          operationId: 'persisted',
          couponId: c.id,
          occurredAt: DateTime.now().toUtc(),
        ),
      );
      await fileDb.close();
      fileDb = open();
      s = await AppServices.open(fileDb);
      final found = (await s.redemptions!.findByCode(c.code))!;
      expect(
        () => found.validate(DateTime.now()),
        throwsA(
          isA<CouponRejected>().having(
            (e) => e.reason,
            'reason',
            CouponRejection.redeemed,
          ),
        ),
      );
    } finally {
      await fileDb.close();
      await directory.delete(recursive: true);
    }
  });
}
