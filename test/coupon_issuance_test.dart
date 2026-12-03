import 'dart:convert';
import 'dart:io';
import 'dart:typed_data';
import 'package:cuponera/app_services.dart';
import 'package:cuponera/application/commands/coupons/issue_coupons_command.dart';
import 'package:cuponera/application/commands/distributors/distributor_commands.dart';
import 'package:cuponera/application/commands/promotions/promotion_commands.dart';
import 'package:cuponera/application/events/business_event.dart';
import 'package:cuponera/application/events/handlers/coupon_event_handler.dart';
import 'package:cuponera/application/events/payloads/coupons_issued_payload.dart';
import 'package:cuponera/application/ports/coupon_pdf_exporter.dart';
import 'package:cuponera/data/adapters/coupon_pdf_exporter.dart';
import 'package:cuponera/data/adapters/secure_coupon_identity_generator.dart';
import 'package:cuponera/data/local/drift/app_database.dart';
import 'package:cuponera/data/local/drift/drift_coupon_projection_store.dart';
import 'package:cuponera/data/local/drift/drift_event_history.dart';
import 'package:cuponera/domain/coupons/coupon_validity.dart';
import 'package:cuponera/domain/coupons/issuance.dart';
import 'package:cuponera/domain/distributors/distributor.dart';
import 'package:cuponera/domain/promotions/promotion.dart';
import 'package:cuponera/domain/business/business_profile.dart' as business;
import 'package:cuponera/domain/coupons/coupon_business_snapshot.dart';
import 'package:cuponera/application/commands/business/save_business_profile_command.dart';
import 'package:drift/native.dart';
import 'package:flutter_test/flutter_test.dart';
import 'support/coupon_fixtures.dart';

void main() {
  test(
    'cantidades rechazan fracciones, negativos, vacío, desborde y aceptan cero',
    () {
      for (final s in [
        '-1',
        '1.5',
        '1,5',
        '',
        'NaN',
        '1e3',
        '1001',
        '99999999999999999999',
      ]) {
        expect(() => couponQuantity(s), throwsArgumentError, reason: s);
      }
      expect(couponQuantity('0'), 0);
      expect(couponQuantity(' 12 '), 12);
    },
  );
  test(
    'vigencia inclusiva, cambio de año, zona del negocio y DST histórico',
    () {
      final one = CouponValidity(
        CouponDate(2026, 12, 31),
        CouponDate(2026, 12, 31),
      );
      expect(one.validFrom, DateTime.utc(2026, 12, 31, 6));
      expect(one.expiresAt, DateTime.utc(2027, 1, 1, 6));
      expect(
        CouponValidity.today(DateTime.utc(2026, 12, 2, 3)).toString(),
        '01/12/2026',
      );
      final dst = CouponValidity(
        CouponDate(2022, 4, 3),
        CouponDate(2022, 4, 3),
      );
      expect(
        dst.expiresAt.difference(dst.validFrom),
        const Duration(hours: 23),
      );
      expect(() => CouponDate.parse('31/02/2026'), throwsArgumentError);
      expect(
        () => CouponValidity(CouponDate(2026, 12, 3), CouponDate(2026, 12, 2)),
        throwsArgumentError,
      );
    },
  );
  group('emisión transaccional', () {
    late AppDatabase db;
    late AppServices s;
    late IssuanceDraft draft;
    setUp(() async {
      db = AppDatabase(NativeDatabase.memory());
      s = await AppServices.open(db);
      draft = await seedCouponCatalogs(s);
    });
    tearDown(() async => db.close());
    BusinessEvent issuanceEvent(
      CouponIssuance issuance,
      Map<String, Object?> payload, {
      int version = 3,
    }) => BusinessEvent(
      eventId: issuance.id,
      aggregateId: issuance.id,
      aggregateType: CouponsIssuedPayload.aggregateType,
      eventType: CouponsIssuedPayload.eventType,
      payloadVersion: version,
      deviceId: s.commands.context.deviceId,
      operatorId: s.commands.context.operatorId,
      occurredAt: issuance.issuedAt,
      baseVersion: 0,
      payload: payload,
    );
    Map<String, Object?> copyPayload(CouponIssuance i) =>
        jsonDecode(jsonEncode(i.toJson())) as Map<String, Object?>;
    Iterable<Map<String, dynamic>> payloadCoupons(
      Map<String, Object?> payload,
    ) => (payload['batches'] as List)
        .expand((b) => b['promotions'] as List)
        .expand((p) => p['coupons'] as List)
        .cast<Map<String, dynamic>>();
    test(
      'negocio congelado por lote; editar y reaplicar no altera reimpresión',
      () async {
        final c = prepareCouponTest(draft);
        await s.couponCommands!.execute(c);
        final before = (await s.coupons!.load(c.issuance.id)).toJson();
        final profile = (await s.businessProfile.watch().first)!;
        await s.businessCommands.execute(
          SaveBusinessProfileCommand(
            operationId: 'business-edit',
            occurredAt: couponTestTime,
            base: profile,
            fields: business.BusinessFields(
              name: 'Nombre posterior',
              description: 'Descripción posterior',
              address: 'Otra dirección',
              openingHours: 'Otro horario',
              phone: 'Otro teléfono',
            ),
          ),
        );
        final event = (await db.select(db.events).get()).firstWhere(
          (e) => e.eventId == c.issuance.id,
        );
        await CouponEventHandler(
          DriftCouponProjectionStore(db),
        ).apply(eventFromRow(event));
        await s.couponCommands!.execute(c);
        final loaded = await s.coupons!.load(c.issuance.id);
        expect(loaded.toJson(), before);
        expect(
          loaded.batches.map((b) => b.business!.fields),
          everyElement(profile.fields),
        );
        final rows = await db.select(db.couponBatches).get();
        expect(
          rows.map((b) => b.businessEventId),
          everyElement(profile.lastEventId),
        );
        expect(
          rows.map((b) => b.businessNameSnapshot),
          everyElement(profile.fields.name),
        );
        await DefaultCouponPdfExporter(
          readFont: (path) async =>
              ByteData.sublistView(await File(path).readAsBytes()),
        ).generate(loaded);
        expect(await db.select(db.coupons).get(), hasLength(5));
      },
    );
    test(
      'cambio de negocio tras revisión revierte emisión y permite preparar con opcionales ausentes',
      () async {
        final c = prepareCouponTest(draft);
        final profile = (await s.businessProfile.watch().first)!;
        await s.businessCommands.execute(
          SaveBusinessProfileCommand(
            operationId: 'business-edit',
            occurredAt: couponTestTime,
            base: profile,
            fields: business.BusinessFields(name: 'Solo nombre'),
          ),
        );
        await expectLater(
          s.couponCommands!.execute(c),
          throwsA(isA<CouponBusinessConflict>()),
        );
        expect(await db.select(db.coupons).get(), isEmpty);
        expect(await db.select(db.couponBatches).get(), isEmpty);
        expect(await db.select(db.events).get(), hasLength(6));
        final newDraft = IssuanceDraft(
          name: draft.name,
          validity: draft.validity,
          promotions: draft.promotions,
          allocations: draft.allocations,
          paper: draft.paper,
          business: await s.businessProfile.watch().first,
        );
        final next = prepareCouponTest(newDraft, 'after-edit');
        await s.couponCommands!.execute(next);
        final loaded = await s.coupons!.load(next.issuance.id);
        expect(loaded.batches.first.business!.fields.name, 'Solo nombre');
        expect(loaded.batches.first.business!.fields.phone, isNull);
        await DefaultCouponPdfExporter(
          readFont: (path) async =>
              ByteData.sublistView(await File(path).readAsBytes()),
        ).generate(loaded);
      },
    );
    test('sin perfil guardado no se preparan cupones nuevos', () {
      final missing = IssuanceDraft(
        name: draft.name,
        validity: draft.validity,
        promotions: draft.promotions,
        allocations: draft.allocations,
        paper: draft.paper,
      );
      expect(() => prepareCouponTest(missing), throwsArgumentError);
    });
    test(
      'decoder v2 conserva la plantilla histórica sin datos del negocio',
      () async {
        final i = prepareCouponTest(draft).issuance;
        final payload = copyPayload(i)
          ..['template'] = CouponIssuance.legacyTemplate;
        for (final b in payload['batches'] as List) {
          b.remove('business');
        }
        final event = issuanceEvent(i, payload, version: 2);
        await s.couponCommands!.events.appendAndApply(
          event,
          refs: [LocalEventRef.affects(event.aggregateType, event.aggregateId)],
        );
        final loaded = await s.coupons!.load(i.id);
        expect(loaded.template, CouponIssuance.legacyTemplate);
        expect(loaded.batches.first.business, isNull);
        expect(canonicalJson(loaded.toJson()), canonicalJson(payload));
      },
    );
    test('v3 exige snapshot completo y común, rechaza mezclar contratos', () {
      final i = prepareCouponTest(draft).issuance;
      final missing = copyPayload(i);
      (missing['batches'] as List).first.remove('business');
      expect(
        () => CouponsIssuedPayload.fromEvent(issuanceEvent(i, missing)),
        throwsFormatException,
      );
      final changed = copyPayload(i);
      (changed['batches'] as List).last['business']['name'] = 'Otro negocio';
      expect(
        () => CouponsIssuedPayload.fromEvent(issuanceEvent(i, changed)),
        throwsFormatException,
      );
      final malformed = copyPayload(i);
      (malformed['batches'] as List).first['business']['phone'] = 123;
      expect(
        () => CouponsIssuedPayload.fromEvent(issuanceEvent(i, malformed)),
        throwsFormatException,
      );
      expect(
        () => CouponsIssuedPayload.fromEvent(
          issuanceEvent(i, i.toJson(), version: 2),
        ),
        throwsFormatException,
      );
    });
    test(
      'emisión v3 persiste folio y barras de 12 dígitos sin prefijos',
      () async {
        final c = prepareCouponTest(draft);
        await s.couponCommands!.execute(c);
        final rows = await db.select(db.coupons).get();
        for (final row in rows) {
          expect(row.token, matches(RegExp(r'^[1-9][0-9]{11}$')));
          expect(row.folio, row.token);
          expect(row.couponId, isNot(row.token));
        }
        expect((await db.select(db.events).get()).last.payloadVersion, 3);
      },
    );
    test(
      'historia v1 conserva códigos y folios al cargar, reaplicar y exportar',
      () async {
        final i = prepareCouponTest(draft, 'legacy').issuance;
        final payload = copyPayload(i);
        payload['template'] = CouponIssuance.legacyTemplate;
        for (final b in payload['batches'] as List) {
          b.remove('business');
        }
        var n = 0;
        for (final c in payloadCoupons(payload)) {
          c['code'] =
              'CPN1:${(++n).toRadixString(16).padLeft(32, '0').toUpperCase()}';
          c['folio'] = 'C-${c['id']}';
        }
        final event = issuanceEvent(i, payload, version: 1);
        final store = s.couponCommands!.events;
        final refs = [
          LocalEventRef.affects(event.aggregateType, event.aggregateId),
        ];
        await store.appendAndApply(event, refs: refs);
        await store.appendAndApply(event, refs: refs);
        await CouponEventHandler(DriftCouponProjectionStore(db)).apply(event);
        final loaded = await s.coupons!.load(i.id);
        expect(canonicalJson(loaded.toJson()), canonicalJson(payload));
        final bytes = await DefaultCouponPdfExporter(
          readFont: (path) async =>
              ByteData.sublistView(await File(path).readAsBytes()),
        ).generate(loaded);
        expect(String.fromCharCodes(bytes.take(5)), '%PDF-');
        await s.couponCommands!.execute(prepareCouponTest(draft, 'current'));
        expect(await db.select(db.coupons).get(), hasLength(10));
        expect((await s.coupons!.load(i.id)).toJson(), loaded.toJson());
      },
    );
    test(
      'v2 rechaza códigos largos, muestras, letras y folios distintos; v1 no admite v2',
      () async {
        final i = prepareCouponTest(draft).issuance;
        for (final code in [
          '1234567890123',
          '12345678901',
          '000000000001',
          'A23456789012',
          'CPN1:${'A' * 32}',
          'DEMO:${'A' * 32}',
          '123456789012\n',
        ]) {
          final payload = copyPayload(i);
          final c = payloadCoupons(payload).first;
          c['code'] = code;
          c['folio'] = code;
          await expectLater(
            s.couponCommands!.events.appendAndApply(
              issuanceEvent(i, payload),
              refs: [
                LocalEventRef.affects(CouponsIssuedPayload.aggregateType, i.id),
              ],
            ),
            throwsFormatException,
          );
        }
        final payload = copyPayload(i);
        payloadCoupons(payload).first['folio'] = '1234567890123';
        expect(
          () => CouponsIssuedPayload.fromEvent(issuanceEvent(i, payload)),
          throwsFormatException,
        );
        expect(
          () => CouponsIssuedPayload.fromEvent(
            issuanceEvent(i, i.toJson(), version: 1),
          ),
          throwsFormatException,
        );
        expect(
          () => CouponsIssuedPayload.fromEvent(
            issuanceEvent(i, i.toJson(), version: 4),
          ),
          throwsFormatException,
        );
        expect(await db.select(db.coupons).get(), isEmpty);
        expect(await db.select(db.events).get(), hasLength(5));
      },
    );
    test('matriz, totales, duplicados, promociones ajenas y emisión vacía', () {
      expect(draft.total, 5);
      expect(draft.promotionTotal('p1'), 2);
      expect(draft.promotionTotal('p2'), 3);
      IssuanceDraft make({
        List<Promotion>? ps,
        List<DistributorAllocation>? allocations,
      }) => IssuanceDraft(
        name: 'Test',
        validity: draft.validity,
        promotions: ps ?? draft.promotions,
        allocations: allocations ?? draft.allocations,
        paper: draft.paper,
      );
      expect(
        () => make(ps: [draft.promotions.first, draft.promotions.first]),
        throwsArgumentError,
      );
      expect(
        () => make(
          allocations: [draft.allocations.first, draft.allocations.first],
        ),
        throwsArgumentError,
      );
      expect(
        () => make(
          allocations: [
            DistributorAllocation(draft.allocations.first.distributor, {
              'other': 1,
            }),
          ],
        ),
        throwsArgumentError,
      );
      expect(
        () => make(
          allocations: [
            DistributorAllocation(draft.allocations.first.distributor, {
              'p1': -1,
            }),
          ],
        ),
        throwsArgumentError,
      );
      expect(
        () => make(
          allocations: [
            DistributorAllocation(draft.allocations.first.distributor, {
              'p1': 0,
            }),
          ],
        ),
        throwsArgumentError,
      );
    });
    test(
      'un commit crea 2 lotes, 3 detalles positivos y 5 cupones; reintento e historia idempotentes',
      () async {
        final c = prepareCouponTest(draft);
        await s.couponCommands!.execute(c);
        await s.couponCommands!.execute(c);
        expect(await db.select(db.couponBatches).get(), hasLength(2));
        expect(await db.select(db.couponBatchPromotions).get(), hasLength(3));
        expect(await db.select(db.coupons).get(), hasLength(5));
        final events = await db.select(db.events).get();
        expect(events, hasLength(6));
        expect(
          events.map((e) => e.deliveryStatus),
          everyElement('not_required'),
        );
        expect(events.map((e) => e.applicationStatus), everyElement('applied'));
        final event = eventFromRow(events.last);
        await CouponEventHandler(DriftCouponProjectionStore(db)).apply(event);
        expect(await db.select(db.coupons).get(), hasLength(5));
        final loaded = await s.coupons!.load(c.issuance.id);
        expect(
          canonicalJson(loaded.toJson()),
          canonicalJson(c.issuance.toJson()),
        );
        expect(
          (await db.select(db.couponBatches).get()).map((b) => b.status),
          everyElement('prepared'),
        );
        final changed = {...event.payload, 'name': 'Cambio'};
        final context = s.commands.context;
        await expectLater(
          s.couponCommands!.events.appendAndApply(
            BusinessEvent(
              eventId: event.eventId,
              aggregateId: event.aggregateId,
              eventType: event.eventType,
              aggregateType: event.aggregateType,
              deviceId: context.deviceId,
              operatorId: context.operatorId,
              occurredAt: event.occurredAt,
              baseVersion: 0,
              payload: changed,
            ),
            refs: [
              LocalEventRef.affects(event.aggregateType, event.aggregateId),
            ],
          ),
          throwsA(isA<OperationIdentityConflict>()),
        );
      },
    );
    test(
      'reloj con microsegundos se conserva a precisión SQLite y doble envío concurrente es idempotente',
      () async {
        final now = DateTime.utc(2026, 12, 2, 12, 0, 0, 123, 456);
        final c = IssueCouponsCommand.prepare(
          draft,
          TestCouponIdentities(),
          now,
        );
        expect(c.issuance.issuedAt.microsecond, 0);
        await Future.wait([
          s.couponCommands!.execute(c),
          s.couponCommands!.execute(c),
        ]);
        expect(await db.select(db.coupons).get(), hasLength(5));
        expect(await db.select(db.events).get(), hasLength(6));
        expect(
          (await s.coupons!.load(c.issuance.id)).toJson(),
          c.issuance.toJson(),
        );
      },
    );
    test(
      'fallo en segundo distribuidor revierte evento, primer lote y toda su numeración',
      () async {
        // Inject a failure after the first batch has already been inserted.
        await db.customStatement(
          "CREATE TRIGGER fail_second BEFORE INSERT ON coupon_batches WHEN NEW.distributor_id = 'd2' BEGIN SELECT RAISE(ABORT, 'synthetic failure'); END",
        );
        final c = prepareCouponTest(draft);
        await expectLater(s.couponCommands!.execute(c), throwsA(anything));
        expect(await db.select(db.couponBatches).get(), isEmpty);
        expect(await db.select(db.couponBatchPromotions).get(), isEmpty);
        expect(await db.select(db.coupons).get(), isEmpty);
        expect(await db.select(db.events).get(), hasLength(5));
        await db.customStatement('DROP TRIGGER fail_second');
        await s.couponCommands!.execute(c);
        final rows = await db.select(db.events).get();
        expect(rows.map((e) => e.localSequence), [1, 2, 3, 4, 5, 6]);
        expect(
          (await s.coupons!.load(c.issuance.id)).toJson(),
          c.issuance.toJson(),
        );
      },
    );
    test(
      'colisión de token entre emisiones revierte y no ignora conflictos únicos',
      () async {
        final first = prepareCouponTest(draft, 'first');
        await s.couponCommands!.execute(first);
        final next = prepareCouponTest(draft, 'second');
        await expectLater(s.couponCommands!.execute(next), throwsA(anything));
        expect(await db.select(db.couponBatches).get(), hasLength(2));
        expect(await db.select(db.coupons).get(), hasLength(5));
        expect(await db.select(db.events).get(), hasLength(6));
      },
    );
    test(
      'editar/desactivar catálogos no altera snapshots; reaplicar no cambia lo emitido',
      () async {
        final c = prepareCouponTest(draft);
        await s.couponCommands!.execute(c);
        final d = draft.allocations.first.distributor;
        await s.commands.execute(
          UpdateDistributorCommand(
            operationId: 'editd',
            occurredAt: couponTestTime,
            base: d,
            fields: DistributorFields(name: 'Nombre posterior'),
          ),
        );
        final p = draft.promotions.first;
        await s.promotionCommands.execute(
          UpdatePromotionCommand(
            operationId: 'editp',
            occurredAt: couponTestTime,
            base: p,
            fields: PromotionFields(
              name: 'Otra promoción',
              benefitName: 'Otro beneficio',
              terms: 'Otras condiciones',
            ),
          ),
        );
        final current = (await s.promotions.watchActive().first).firstWhere(
          (v) => v.id == p.id,
        );
        await s.promotionCommands.execute(
          DeactivatePromotionCommand(
            operationId: 'off',
            occurredAt: couponTestTime,
            base: current,
          ),
        );
        final event = (await db.select(db.events).get()).firstWhere(
          (e) => e.eventType == CouponsIssuedPayload.eventType,
        );
        await CouponEventHandler(
          DriftCouponProjectionStore(db),
        ).apply(eventFromRow(event));
        expect(
          (await s.coupons!.load(c.issuance.id)).toJson(),
          c.issuance.toJson(),
        );
      },
    );
    test('catálogo cambiado tras revisión impide emisión completa', () async {
      final c = prepareCouponTest(draft);
      await s.promotionCommands.execute(
        DeactivatePromotionCommand(
          operationId: 'off',
          occurredAt: couponTestTime,
          base: draft.promotions.first,
        ),
      );
      await expectLater(s.couponCommands!.execute(c), throwsStateError);
      expect(await db.select(db.couponBatches).get(), isEmpty);
      expect(await db.select(db.coupons).get(), isEmpty);
    });
    test('códigos DEMO y payloads desconocidos nunca se emiten', () async {
      final sample = buildIssuance(
        draft,
        PreviewCouponIdentityGenerator(),
        couponTestTime,
        preview: true,
      );
      await expectLater(
        s.couponCommands!.execute(IssueCouponsCommand(sample)),
        throwsArgumentError,
      );
      expect(
        () => CouponIssuance.fromJson('sample', sample.toJson()),
        throwsFormatException,
      );
      final c = prepareCouponTest(draft);
      expect(
        () => CouponIssuance.fromJson(c.issuance.id, {
          ...c.issuance.toJson(),
          'extra': true,
        }),
        throwsFormatException,
      );
      expect(await db.select(db.coupons).get(), isEmpty);
    });
    for (final terms in [
      List.filled(3000, 'Condición extensa.').join(' '),
      'Carácter sin glifo 🎟',
    ]) {
      test(
        'PDF bloquea promesas que no se pueden imprimir completas: ${terms.length} caracteres',
        () async {
          final original = prepareCouponTest(draft).issuance;
          final b = original.batches.first, p = b.promotions.first;
          final changed = IssuedPromotion(
            id: p.id,
            campaignId: p.campaignId,
            benefitId: p.benefitId,
            catalogEventId: p.catalogEventId,
            name: p.name,
            benefit: p.benefit,
            description: p.description,
            terms: terms,
            coupons: p.coupons,
          );
          final i = CouponIssuance(
            id: original.id,
            name: original.name,
            issuedAt: original.issuedAt,
            validity: original.validity,
            paper: original.paper,
            template: original.template,
            batches: [
              IssuedBatch(
                id: b.id,
                distributorId: b.distributorId,
                distributorName: b.distributorName,
                catalogEventId: b.catalogEventId,
                business: b.business,
                promotions: [changed],
              ),
            ],
          );
          final exporter = DefaultCouponPdfExporter(
            readFont: (path) async =>
                ByteData.sublistView(await File(path).readAsBytes()),
          );
          await expectLater(
            exporter.generate(i),
            throwsA(isA<CouponPdfLayoutException>()),
          );
          expect(await db.select(db.coupons).get(), isEmpty);
        },
      );
    }
    test(
      'fallo PDF posterior al commit permite regenerar desde persistidos sin emitir',
      () async {
        final c = prepareCouponTest(draft);
        await s.couponCommands!.execute(c);
        final loaded = await s.coupons!.load(c.issuance.id);
        await expectLater(
          FailingCouponPdf().generate(loaded),
          throwsStateError,
        );
        for (final paper in CouponPaper.values) {
          final doc = CouponIssuance(
            id: loaded.id,
            name: loaded.name,
            issuedAt: loaded.issuedAt,
            validity: loaded.validity,
            paper: paper,
            template: loaded.template,
            batches: loaded.batches,
          );
          final bytes = await DefaultCouponPdfExporter(
            readFont: (path) async =>
                ByteData.sublistView(await File(path).readAsBytes()),
          ).generate(doc);
          expect(String.fromCharCodes(bytes.take(5)), '%PDF-');
        }
        expect(await db.select(db.events).get(), hasLength(6));
        expect(await db.select(db.coupons).get(), hasLength(5));
        expect(
          (await s.coupons!.load(c.issuance.id)).toJson(),
          loaded.toJson(),
        );
      },
    );
  });
  test(
    'reapertura de archivo sintético recupera la emisión y el mismo intento',
    () async {
      final dir = await Directory.systemTemp.createTemp(
        'cuponera-issuance-test-',
      );
      final file = File('${dir.path}/synthetic.sqlite');
      var db = AppDatabase(NativeDatabase(file));
      try {
        var s = await AppServices.open(db);
        final draft = await seedCouponCatalogs(s);
        final c = prepareCouponTest(draft);
        await s.couponCommands!.execute(c);
        await db.close();
        db = AppDatabase(NativeDatabase(file));
        s = await AppServices.open(db);
        await s.couponCommands!.execute(c);
        expect(
          (await s.coupons!.load(c.issuance.id)).toJson(),
          c.issuance.toJson(),
        );
        expect(await db.select(db.coupons).get(), hasLength(5));
      } finally {
        await db.close();
        await dir.delete(recursive: true);
      }
    },
  );
  test(
    'generador seguro produce códigos numéricos de exactamente 12 dígitos',
    () {
      final g = SecureCouponIdentityGenerator();
      final codes = List.generate(1000, (_) => g.code());
      expect(codes.toSet(), hasLength(1000));
      expect(codes, everyElement(matches(RegExp(r'^[1-9][0-9]{11}$'))));
    },
  );
}

class FailingCouponPdf implements CouponPdfExporter {
  @override
  Future<Uint8List> generate(CouponIssuance issuance) async =>
      throw StateError('synthetic PDF failure');
}
