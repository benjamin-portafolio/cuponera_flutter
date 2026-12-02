import 'dart:io';
import 'package:cuponera/app_services.dart';
import 'package:cuponera/application/commands/promotions/promotion_commands.dart';
import 'package:cuponera/application/commands/promotions/promotion_command_service.dart';
import 'package:cuponera/application/commands/distributors/distributor_commands.dart';
import 'package:cuponera/application/events/business_event.dart';
import 'package:cuponera/application/events/event_processor.dart';
import 'package:cuponera/application/events/handlers/distributor_event_handler.dart';
import 'package:cuponera/application/events/handlers/promotion_event_handler.dart';
import 'package:cuponera/application/events/payloads/promotion_created_payload.dart';
import 'package:cuponera/application/events/payloads/promotion_updated_payload.dart';
import 'package:cuponera/application/events/payloads/promotion_deactivated_payload.dart';
import 'package:cuponera/application/events/projections/promotion_projection_store.dart';
import 'package:cuponera/data/local/drift/app_database.dart';
import 'package:cuponera/data/local/drift/drift_distributor_projection_store.dart';
import 'package:cuponera/data/local/drift/drift_promotion_projection_store.dart';
import 'package:cuponera/data/local/drift/drift_local_event_store.dart';
import 'package:cuponera/domain/distributors/distributor.dart' as distributors;
import 'package:cuponera/domain/promotions/promotion.dart' as domain;
import 'package:drift/native.dart';
import 'package:flutter_test/flutter_test.dart';

final instant = DateTime.utc(2026, 12, 2, 18);
domain.PromotionFields fields({
  String name = 'Promoción ficticia',
  String benefit = 'Producto ficticio',
  String? description,
  String? terms,
}) => domain.PromotionFields(
  name: name,
  benefitName: benefit,
  benefitDescription: description,
  terms: terms,
);
CreatePromotionCommand create(
  String operation,
  String id, {
  domain.PromotionFields? value,
  String? benefitId,
}) => CreatePromotionCommand(
  operationId: operation,
  occurredAt: instant,
  promotionId: id,
  benefitId: benefitId ?? 'benefit-$id',
  fields: value ?? fields(),
);

void main() {
  late AppDatabase db;
  late AppServices services;
  late DriftPromotionProjectionStore projection;
  setUp(() async {
    db = AppDatabase(NativeDatabase.memory());
    services = await AppServices.open(db);
    projection = DriftPromotionProjectionStore(db);
  });
  tearDown(() async => db.close());

  test('texto requerido y opcional y contratos v2 sin fechas', () {
    expect(
      fields(
        name: ' Nombre ',
        benefit: ' Beneficio ',
        description: ' ',
        terms: '\n',
      ).name,
      'Nombre',
    );
    expect(fields(description: ' ').benefitDescription, '');
    expect(fields(terms: ' ').terms, '');
    expect(() => fields(name: ' '), throwsArgumentError);
    expect(() => fields(benefit: ' '), throwsArgumentError);
    final payload = PromotionCreatedPayload(benefitId: 'b', fields: fields());
    expect(PromotionCreatedPayload.fromJson(payload.toJson()).fields, fields());
    final update = PromotionUpdatedPayload(
      benefitId: 'b',
      baseEventId: 'base',
      before: fields(),
      after: fields(name: 'Nuevo'),
    );
    expect(
      PromotionUpdatedPayload.fromJson(update.toJson()).after.name,
      'Nuevo',
    );
    final deactivate = PromotionDeactivatedPayload(
      benefitId: 'b',
      baseEventId: 'base',
      before: fields(),
    );
    expect(
      PromotionDeactivatedPayload.fromJson(deactivate.toJson()).before,
      fields(),
    );
    expect(
      () => PromotionCreatedPayload.fromJson({
        ...payload.toJson(),
        'extra': true,
      }),
      throwsFormatException,
    );
    expect(
      () => PromotionCreatedPayload.fromJson({
        ...payload.toJson(),
        'benefit_id': '',
      }),
      throwsFormatException,
    );
    final json = Map<String, Object?>.from(payload.toJson()['fields'] as Map);
    expect(
      () => PromotionCreatedPayload.fromJson({
        'benefit_id': 'b',
        'fields': {...json, 'default_valid_from': 'invalid'},
      }),
      throwsFormatException,
    );
    expect(
      () => PromotionCreatedPayload.fromJson({
        'benefit_id': 'b',
        'fields': {...json, 'terms': null},
      }),
      throwsFormatException,
    );
  });
  test(
    'alta activa, duplicados de nombre y beneficio privado no compartido',
    () async {
      await services.promotionCommands.execute(create('op1', 'p1'));
      await services.promotionCommands.execute(create('op2', 'p2'));
      final base = (await projection.findById('p1'))!;
      await services.promotionCommands.execute(
        UpdatePromotionCommand(
          operationId: 'edit',
          occurredAt: instant,
          base: base,
          fields: fields(benefit: 'Cambiado', description: ' Solo aquí '),
        ),
      );
      expect((await projection.findById('p1'))!.fields.benefitName, 'Cambiado');
      expect(
        (await projection.findById('p2'))!.fields.benefitName,
        'Producto ficticio',
      );
      await expectLater(
        services.promotionCommands.execute(
          create('shared', 'p3', benefitId: base.benefitId),
        ),
        throwsA(isA<Exception>()),
      );
      // A different benefit inserted before a duplicate campaign must roll back too.
      await expectLater(
        services.promotionCommands.execute(
          create('duplicate-campaign', 'p1', benefitId: 'must-not-remain'),
        ),
        throwsA(isA<Exception>()),
      );
      expect(await db.select(db.events).get(), hasLength(3));
      expect(await db.select(db.benefits).get(), hasLength(2));
      expect(await services.promotions.watchActive().first, hasLength(2));
    },
  );
  test(
    'edición conserva identidad/alta, vacía textos y sin cambios no emite',
    () async {
      await services.promotionCommands.execute(
        create(
          'op1',
          'p1',
          value: fields(description: 'Descripción', terms: 'Condiciones'),
        ),
      );
      final base = (await projection.findById('p1'))!;
      final changed = fields(name: 'Editada', description: ' ', terms: ' ');
      await services.promotionCommands.execute(
        UpdatePromotionCommand(
          operationId: 'op2',
          occurredAt: instant.add(const Duration(seconds: 1)),
          base: base,
          fields: changed,
        ),
      );
      final current = (await projection.findById('p1'))!;
      expect(current.createdAt, base.createdAt);
      expect(current.createdEventId, base.createdEventId);
      expect(current.benefitId, base.benefitId);
      expect(current.version, 2);
      expect(current.fields.benefitDescription, '');
      expect(current.fields.terms, '');
      expect(
        await services.promotionCommands.execute(
          UpdatePromotionCommand(
            operationId: 'noop',
            occurredAt: instant,
            base: current,
            fields: changed,
          ),
        ),
        isFalse,
      );
      expect(await db.select(db.events).get(), hasLength(2));
      final benefit = await db.select(db.benefits).getSingle();
      expect(benefit.version, 2);
      expect(benefit.lastEventId, 'op2');
    },
  );
  test(
    'baja conserva ambos registros/historia y replay antiguo no reactiva',
    () async {
      final command = create('op1', 'p1');
      await services.promotionCommands.execute(command);
      final base = (await projection.findById('p1'))!;
      final original = eventFromRow(await db.select(db.events).getSingle());
      final remove = DeactivatePromotionCommand(
        operationId: 'op2',
        occurredAt: instant,
        base: base,
      );
      await services.promotionCommands.execute(remove);
      await services.promotionCommands.execute(remove);
      await services.promotionCommands.execute(command);
      await PromotionEventHandler(projection).apply(original);
      expect(await services.promotions.watchActive().first, isEmpty);
      expect((await projection.findById('p1'))!.active, isFalse);
      expect((await db.select(db.benefits).getSingle()).active, isFalse);
      expect(await db.select(db.events).get(), hasLength(2));
      await expectLater(
        services.promotionCommands.execute(
          UpdatePromotionCommand(
            operationId: 'late',
            occurredAt: instant,
            base: base,
            fields: fields(name: 'Tardía'),
          ),
        ),
        throwsA(isA<domain.PromotionConflict>()),
      );
    },
  );
  test(
    'reintentos de alta/edición y colisión de identidad de operación',
    () async {
      final command = create('op1', 'p1');
      await services.promotionCommands.execute(command);
      await services.promotionCommands.execute(command);
      final base = (await projection.findById('p1'))!;
      final update = UpdatePromotionCommand(
        operationId: 'op2',
        occurredAt: instant,
        base: base,
        fields: fields(name: 'Nueva'),
      );
      await services.promotionCommands.execute(update);
      await services.promotionCommands.execute(update);
      await expectLater(
        services.promotionCommands.execute(
          create('op1', 'p1', value: fields(name: 'Otro contenido')),
        ),
        throwsA(isA<OperationIdentityConflict>()),
      );
      expect(await db.select(db.events).get(), hasLength(2));
    },
  );
  test('edición y baja obsoletas incluso sin cambios se rechazan', () async {
    await services.promotionCommands.execute(create('op1', 'p1'));
    final base = (await projection.findById('p1'))!;
    await services.promotionCommands.execute(
      UpdatePromotionCommand(
        operationId: 'op2',
        occurredAt: instant,
        base: base,
        fields: fields(name: 'Ganadora'),
      ),
    );
    await expectLater(
      services.promotionCommands.execute(
        UpdatePromotionCommand(
          operationId: 'stale',
          occurredAt: instant,
          base: base,
          fields: base.fields,
        ),
      ),
      throwsA(isA<domain.PromotionConflict>()),
    );
    await expectLater(
      services.promotionCommands.execute(
        DeactivatePromotionCommand(
          operationId: 'stale-delete',
          occurredAt: instant,
          base: base,
        ),
      ),
      throwsA(isA<domain.PromotionConflict>()),
    );
    expect(await db.select(db.events).get(), hasLength(2));
  });
  test(
    'dos ediciones concurrentes de la misma base solo confirman una',
    () async {
      await services.promotionCommands.execute(create('op1', 'p1'));
      final base = (await projection.findById('p1'))!;
      Future<bool> edit(String id) async {
        try {
          await services.promotionCommands.execute(
            UpdatePromotionCommand(
              operationId: id,
              occurredAt: instant,
              base: base,
              fields: fields(name: id),
            ),
          );
          return true;
        } on domain.PromotionConflict {
          return false;
        }
      }

      expect(
        (await Future.wait([edit('a'), edit('b')])).where((ok) => ok),
        hasLength(1),
      );
      expect(await db.select(db.events).get(), hasLength(2));
    },
  );
  test(
    'rollback tras proyección completa y reintentos de alta, edición y baja',
    () async {
      final failing = FailingPromotionProjection(projection);
      final store = DriftLocalEventStore(
        db,
        EventProcessor(
          DistributorEventHandler(DriftDistributorProjectionStore(db)),
          promotions: PromotionEventHandler(failing),
        ),
      );
      final commands = PromotionCommandService(
        events: store,
        projection: projection,
        context: services.promotionCommands.context,
      );
      final command = create('op1', 'p1');
      await expectLater(commands.execute(command), throwsStateError);
      expect(await db.select(db.events).get(), isEmpty);
      expect(await db.select(db.campaigns).get(), isEmpty);
      expect(await db.select(db.benefits).get(), isEmpty);
      failing.fail = false;
      await commands.execute(command);
      final base = (await projection.findById('p1'))!;
      final update = UpdatePromotionCommand(
        operationId: 'op2',
        occurredAt: instant,
        base: base,
        fields: fields(name: 'Editada'),
      );
      failing.fail = true;
      await expectLater(commands.execute(update), throwsStateError);
      expect((await projection.findById('p1'))!.sameRevision(base), isTrue);
      failing.fail = false;
      await commands.execute(update);
      final edited = (await projection.findById('p1'))!;
      final remove = DeactivatePromotionCommand(
        operationId: 'op3',
        occurredAt: instant,
        base: edited,
      );
      failing.fail = true;
      await expectLater(commands.execute(remove), throwsStateError);
      expect((await projection.findById('p1'))!.sameRevision(edited), isTrue);
      expect(await db.select(db.events).get(), hasLength(2));
      failing.fail = false;
      await commands.execute(remove);
      expect((await projection.findById('p1'))!.active, isFalse);
      expect(await db.select(db.events).get(), hasLength(3));
    },
  );
  test(
    'FK y CHECK rechazan nombres vacíos y referencias inexistentes',
    () async {
      await services.promotionCommands.execute(create('op1', 'p1'));
      await expectLater(
        db.customStatement("UPDATE campaigns SET name = ' '"),
        throwsA(isA<Exception>()),
      );
      await expectLater(
        db.customStatement("UPDATE campaigns SET benefit_id = 'missing'"),
        throwsA(isA<Exception>()),
      );
      await expectLater(
        db.customStatement(
          "DELETE FROM benefits WHERE benefit_id = 'benefit-p1'",
        ),
        throwsA(isA<Exception>()),
      );
      expect((await projection.findById('p1'))!.version, 1);
    },
  );
  test(
    'contratos/versiones/referencias rechazados y handler revalida sin comando',
    () async {
      final context = services.promotionCommands.context;
      BusinessEvent event({
        int version = 2,
        String type = 'campaign',
        String? device,
        Map<String, Object?>? payload,
      }) => BusinessEvent(
        eventId: 'direct',
        aggregateType: type,
        aggregateId: 'p1',
        eventType: PromotionCreatedPayload.eventType,
        deviceId: device ?? context.deviceId,
        operatorId: context.operatorId,
        occurredAt: instant,
        baseVersion: 0,
        payloadVersion: version,
        payload:
            payload ??
            PromotionCreatedPayload(benefitId: 'b1', fields: fields()).toJson(),
      );
      final store = services.promotionCommands.events;
      await expectLater(
        store.appendAndApply(event(), refs: []),
        throwsArgumentError,
      );
      for (final invalid in [
        event(version: 3),
        event(type: 'unknown'),
        event(payload: {'name': 'invalid'}),
      ]) {
        await expectLater(
          store.appendAndApply(
            invalid,
            refs: [LocalEventRef.affects(invalid.aggregateType, 'p1')],
          ),
          throwsFormatException,
        );
      }
      await expectLater(
        store.appendAndApply(
          event(device: 'other'),
          refs: [const LocalEventRef.affects('campaign', 'p1')],
        ),
        throwsStateError,
      );
      expect(await db.select(db.events).get(), isEmpty);
      await services.promotionCommands.execute(create('op1', 'p1'));
      final base = (await projection.findById('p1'))!;
      final stale = BusinessEvent(
        eventId: 'stale',
        aggregateType: 'campaign',
        aggregateId: 'p1',
        eventType: PromotionDeactivatedPayload.eventType,
        deviceId: context.deviceId,
        operatorId: context.operatorId,
        occurredAt: instant,
        baseVersion: 9,
        payloadVersion: 2,
        payload: PromotionDeactivatedPayload(
          benefitId: base.benefitId,
          baseEventId: base.lastEventId,
          before: base.fields,
        ).toJson(),
      );
      await expectLater(
        store.appendAndApply(
          stale,
          refs: [const LocalEventRef.affects('campaign', 'p1')],
        ),
        throwsA(isA<domain.PromotionConflict>()),
      );
      expect(await db.select(db.events).get(), hasLength(1));
    },
  );
  test(
    'disco conserva promociones activas/inactivas, historial e instalación al reabrir',
    () async {
      await db.close();
      final dir = await Directory.systemTemp.createTemp('cuponera_promotions_');
      final file = File('${dir.path}/test.sqlite');
      var disk = AppDatabase(NativeDatabase(file));
      try {
        final first = await AppServices.open(disk);
        final context = first.promotionCommands.context;
        await first.commands.execute(
          CreateDistributorCommand(
            operationId: 'distributor',
            occurredAt: instant,
            distributorId: 'd1',
            fields: distributors.DistributorFields(
              name: 'Distribuidor ficticio',
            ),
          ),
        );
        await first.promotionCommands.execute(create('op1', 'p1'));
        await first.promotionCommands.execute(create('op2', 'p2'));
        final before = (await first.promotions.watchActive().first).firstWhere(
          (p) => p.id == 'p1',
        );
        await first.promotionCommands.execute(
          DeactivatePromotionCommand(
            operationId: 'op3',
            occurredAt: instant,
            base: before,
          ),
        );
        await disk.close();
        disk = AppDatabase(NativeDatabase(file));
        final second = await AppServices.open(disk);
        expect(second.promotionCommands.context.deviceId, context.deviceId);
        expect(second.promotionCommands.context.operatorId, context.operatorId);
        expect((await second.promotions.watchActive().first).single.id, 'p2');
        expect(
          (await DriftPromotionProjectionStore(disk).findById('p1'))!.active,
          isFalse,
        );
        await second.promotionCommands.execute(create('op1', 'p1'));
        expect(await disk.select(disk.events).get(), hasLength(4));
        expect(
          (await disk.select(disk.events).get()).map((e) => e.deliveryStatus),
          everyElement('not_required'),
        );
        expect(
          (await disk.select(disk.events).get()).map((e) => e.localSequence),
          [1, 2, 3, 4],
        );
        expect(await second.distributors.watchActive().first, hasLength(1));
        expect(
          await disk.customSelect('PRAGMA foreign_key_check').get(),
          isEmpty,
        );
      } finally {
        await disk.close();
        await dir.delete(recursive: true);
      }
    },
  );
}

class FailingPromotionProjection implements PromotionProjectionStore {
  FailingPromotionProjection(this.inner);
  final PromotionProjectionStore inner;
  bool fail = true;
  @override
  Future<domain.Promotion?> findById(String id) => inner.findById(id);
  @override
  Future<bool> alreadyApplied(BusinessEvent event) =>
      inner.alreadyApplied(event);
  @override
  Future<void> insert(domain.Promotion value) async {
    await inner.insert(value);
    if (fail) throw StateError('Injected failure after both projections');
  }

  @override
  Future<void> update(domain.Promotion value) async {
    await inner.update(value);
    if (fail) throw StateError('Injected failure after both projections');
  }
}
