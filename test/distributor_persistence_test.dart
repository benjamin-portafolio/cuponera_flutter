import 'dart:io';
import 'package:cuponera/app_services.dart';
import 'package:cuponera/application/commands/distributors/distributor_commands.dart';
import 'package:cuponera/application/commands/distributors/distributor_command_service.dart';
import 'package:cuponera/application/events/business_event.dart';
import 'package:cuponera/application/events/event_processor.dart';
import 'package:cuponera/application/events/handlers/distributor_event_handler.dart';
import 'package:cuponera/application/events/payloads/distributor_created_payload.dart';
import 'package:cuponera/application/events/payloads/distributor_updated_payload.dart';
import 'package:cuponera/application/events/payloads/distributor_deactivated_payload.dart';
import 'package:cuponera/application/events/projections/distributor_projection_store.dart';
import 'package:cuponera/data/local/drift/app_database.dart';
import 'package:cuponera/data/local/drift/drift_distributor_projection_store.dart';
import 'package:cuponera/data/local/drift/drift_local_event_store.dart';
import 'package:cuponera/domain/distributors/distributor.dart' as domain;
import 'package:drift/native.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:sqlite3/sqlite3.dart';

final instant = DateTime.utc(2026, 12, 1, 18);
CreateDistributorCommand create(
  String operation,
  String id, {
  domain.DistributorFields? fields,
}) => CreateDistributorCommand(
  operationId: operation,
  occurredAt: instant,
  distributorId: id,
  fields: fields ?? domain.DistributorFields(name: 'Distribuidor de prueba'),
);

void main() {
  late AppDatabase db;
  late AppServices services;
  late DriftDistributorProjectionStore projection;
  setUp(() async {
    db = AppDatabase(NativeDatabase.memory());
    services = await AppServices.open(db);
    projection = DriftDistributorProjectionStore(db);
  });
  tearDown(() async => db.close());

  test('normalización, teléfono textual y nombre obligatorio', () {
    for (final name in ['', ' ', '\n\t']) {
      expect(() => domain.DistributorFields(name: name), throwsArgumentError);
    }
    final value = domain.DistributorFields(
      name: '  Prueba  ',
      address: ' ',
      phone: '  001 +52  ',
      contactName: '',
      notes: '\n nota \n',
    );
    expect(value.name, 'Prueba');
    expect(value.address, isNull);
    expect(value.contactName, isNull);
    expect(value.phone, '001 +52');
    expect(value.notes, 'nota');
  });
  test(
    'contratos tipados v1, nulos explícitos y rechazo de datos inválidos',
    () {
      final fields = domain.DistributorFields(name: '  Prueba ');
      expect(
        DistributorCreatedPayload.fromJson(
          DistributorCreatedPayload(fields).toJson(),
        ).fields,
        fields,
      );
      final update = DistributorUpdatedPayload(
        baseEventId: 'event',
        before: fields,
        after: domain.DistributorFields(name: 'Otro'),
      );
      expect(
        DistributorUpdatedPayload.fromJson(update.toJson()).after.name,
        'Otro',
      );
      final deactivate = DistributorDeactivatedPayload(
        baseEventId: 'event',
        before: fields,
      );
      expect(
        DistributorDeactivatedPayload.fromJson(deactivate.toJson()).before,
        fields,
      );
      expect(
        () => DistributorCreatedPayload.fromJson({'name': 12}),
        throwsFormatException,
      );
      expect(
        () => DistributorUpdatedPayload.fromJson({
          ...update.toJson(),
          'extra': true,
        }),
        throwsFormatException,
      );
      expect(
        () => DistributorDeactivatedPayload.fromJson({
          ...deactivate.toJson(),
          'base_event_id': '',
        }),
        throwsFormatException,
      );
    },
  );
  test('nombres repetidos permitidos y solo diez tablas standalone', () async {
    await services.commands.execute(create('op1', 'd1'));
    await services.commands.execute(create('op2', 'd2'));
    expect(await services.distributors.watchActive().first, hasLength(2));
    final events = await db.select(db.events).get();
    expect(events.map((e) => e.deliveryStatus), everyElement('not_required'));
    expect(events.map((e) => e.applicationStatus), everyElement('applied'));
    expect(events.map((e) => e.localSequence), [1, 2]);
    final tables = await db
        .customSelect(
          "SELECT name FROM sqlite_master WHERE type='table' AND name NOT LIKE 'sqlite_%' ORDER BY name",
        )
        .get();
    expect(tables.map((r) => r.read<String>('name')), [
      'benefits',
      'business_profile',
      'campaigns',
      'coupon_batch_promotions',
      'coupon_batches',
      'coupons',
      'distributors',
      'events',
      'local_installations',
      'redemptions',
    ]);
  });
  test(
    'edición conserva identidad/alta y retira opcionales; sin cambios no emite',
    () async {
      await services.commands.execute(
        create(
          'op1',
          'd1',
          fields: domain.DistributorFields(
            name: 'Prueba',
            address: 'Dirección ficticia',
            phone: '001',
            contactName: 'Contacto ficticio',
            notes: 'Nota',
          ),
        ),
      );
      final base = (await projection.findById('d1'))!;
      final fields = domain.DistributorFields(
        name: 'Editado',
        address: ' ',
        phone: '',
        contactName: ' ',
        notes: '\n',
      );
      await services.commands.execute(
        UpdateDistributorCommand(
          operationId: 'op2',
          occurredAt: instant.add(const Duration(seconds: 1)),
          base: base,
          fields: fields,
        ),
      );
      final current = (await projection.findById('d1'))!;
      expect(current.id, base.id);
      expect(current.createdEventId, base.createdEventId);
      expect(current.createdAt, base.createdAt);
      expect(current.version, 2);
      expect(current.fields, fields);
      expect(current.fields.phone, isNull);
      expect(
        await services.commands.execute(
          UpdateDistributorCommand(
            operationId: 'noop',
            occurredAt: instant,
            base: current,
            fields: fields,
          ),
        ),
        isFalse,
      );
      expect(await db.select(db.events).get(), hasLength(2));
    },
  );
  test(
    'baja conserva fila e historia, se oculta y no se resucita al reaplicar alta',
    () async {
      await services.commands.execute(create('op1', 'd1'));
      final base = (await projection.findById('d1'))!;
      final original = eventFromRow(await db.select(db.events).getSingle());
      final command = DeactivateDistributorCommand(
        operationId: 'op2',
        occurredAt: instant,
        base: base,
      );
      await services.commands.execute(command);
      await services.commands.execute(command);
      expect(await services.distributors.watchActive().first, isEmpty);
      expect((await projection.findById('d1'))!.active, isFalse);
      await DistributorEventHandler(projection).apply(original);
      expect((await projection.findById('d1'))!.version, 2);
      expect(await db.select(db.events).get(), hasLength(2));
    },
  );
  test(
    'edición y eliminación rechazan versión anterior incluso sin cambios',
    () async {
      await services.commands.execute(create('op1', 'd1'));
      final base = (await projection.findById('d1'))!;
      await services.commands.execute(
        UpdateDistributorCommand(
          operationId: 'op2',
          occurredAt: instant,
          base: base,
          fields: domain.DistributorFields(name: 'Ganador'),
        ),
      );
      await expectLater(
        services.commands.execute(
          UpdateDistributorCommand(
            operationId: 'stale',
            occurredAt: instant,
            base: base,
            fields: base.fields,
          ),
        ),
        throwsA(isA<domain.DistributorConflict>()),
      );
      await expectLater(
        services.commands.execute(
          DeactivateDistributorCommand(
            operationId: 'staleDelete',
            occurredAt: instant,
            base: base,
          ),
        ),
        throwsA(isA<domain.DistributorConflict>()),
      );
      expect(await db.select(db.events).get(), hasLength(2));
    },
  );
  test('registro eliminado desde apertura impide editarlo', () async {
    await services.commands.execute(create('op1', 'd1'));
    final base = (await projection.findById('d1'))!;
    await services.commands.execute(
      DeactivateDistributorCommand(
        operationId: 'op2',
        occurredAt: instant,
        base: base,
      ),
    );
    await expectLater(
      services.commands.execute(
        UpdateDistributorCommand(
          operationId: 'late',
          occurredAt: instant,
          base: base,
          fields: domain.DistributorFields(name: 'Tardío'),
        ),
      ),
      throwsA(isA<domain.DistributorConflict>()),
    );
  });
  test(
    'dos ediciones concurrentes de la misma base: solo una confirma',
    () async {
      await services.commands.execute(create('op1', 'd1'));
      final base = (await projection.findById('d1'))!;
      Future<bool> edit(String id) async {
        try {
          await services.commands.execute(
            UpdateDistributorCommand(
              operationId: id,
              occurredAt: instant,
              base: base,
              fields: domain.DistributorFields(name: id),
            ),
          );
          return true;
        } on domain.DistributorConflict {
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
    'reintentos de alta/edición recuperan confirmación e impiden colisión de contenido',
    () async {
      final command = create('op1', 'd1');
      await services.commands.execute(command);
      await services.commands.execute(command);
      final base = (await projection.findById('d1'))!;
      final update = UpdateDistributorCommand(
        operationId: 'op2',
        occurredAt: instant,
        base: base,
        fields: domain.DistributorFields(name: 'Nuevo'),
      );
      await services.commands.execute(update);
      await services.commands.execute(update);
      expect(await db.select(db.events).get(), hasLength(2));
      await expectLater(
        services.commands.execute(
          create(
            'op1',
            'd1',
            fields: domain.DistributorFields(name: 'Otro contenido'),
          ),
        ),
        throwsA(isA<OperationIdentityConflict>()),
      );
      expect((await projection.findById('d1'))!.fields.name, 'Nuevo');
    },
  );
  test(
    'event store valida referencias, versión del contrato y contexto',
    () async {
      final store = services.commands.events;
      final context = services.commands.context;
      BusinessEvent event({int version = 1, String? device}) => BusinessEvent(
        eventId: 'direct',
        aggregateId: 'd1',
        eventType: DistributorCreatedPayload.eventType,
        deviceId: device ?? context.deviceId,
        operatorId: context.operatorId,
        occurredAt: instant,
        baseVersion: 0,
        payloadVersion: version,
        payload: DistributorCreatedPayload(
          domain.DistributorFields(name: 'Prueba'),
        ).toJson(),
      );
      await expectLater(
        store.appendAndApply(event(), refs: []),
        throwsArgumentError,
      );
      await expectLater(
        store.appendAndApply(
          event(version: 2),
          refs: [const LocalEventRef.affects('distributor', 'd1')],
        ),
        throwsFormatException,
      );
      await expectLater(
        store.appendAndApply(
          event(device: 'otro'),
          refs: [const LocalEventRef.affects('distributor', 'd1')],
        ),
        throwsStateError,
      );
      expect(await db.select(db.events).get(), isEmpty);
    },
  );
  test(
    'fallo después de escribir proyección revierte fila y evento; reintento usa mismos IDs',
    () async {
      final failing = FailingProjection(projection);
      final store = DriftLocalEventStore(
        db,
        EventProcessor(DistributorEventHandler(failing)),
      );
      final service = DistributorCommandService(
        events: store,
        projection: projection,
        context: services.commands.context,
      );
      final command = create('op1', 'd1');
      await expectLater(service.execute(command), throwsStateError);
      expect(await db.select(db.events).get(), isEmpty);
      expect(await projection.findById('d1'), isNull);
      failing.fail = false;
      await service.execute(command);
      final base = (await projection.findById('d1'))!;
      failing.fail = true;
      final update = UpdateDistributorCommand(
        operationId: 'op2',
        occurredAt: instant,
        base: base,
        fields: domain.DistributorFields(name: 'Editado'),
      );
      await expectLater(service.execute(update), throwsStateError);
      expect((await projection.findById('d1'))!.sameRevision(base), isTrue);
      expect(await db.select(db.events).get(), hasLength(1));
      failing.fail = false;
      await service.execute(update);
      expect((await projection.findById('d1'))!.version, 2);
    },
  );
  test(
    'handler revalida base dentro del store aunque se omita el command service',
    () async {
      await services.commands.execute(create('op1', 'd1'));
      final base = (await projection.findById('d1'))!;
      final context = services.commands.context;
      final stale = BusinessEvent(
        eventId: 'stale',
        aggregateId: base.id,
        eventType: DistributorDeactivatedPayload.eventType,
        deviceId: context.deviceId,
        operatorId: context.operatorId,
        occurredAt: instant,
        baseVersion: 9,
        payload: DistributorDeactivatedPayload(
          baseEventId: base.lastEventId,
          before: base.fields,
        ).toJson(),
      );
      await expectLater(
        services.commands.events.appendAndApply(
          stale,
          refs: [LocalEventRef.affects('distributor', base.id)],
        ),
        throwsA(isA<domain.DistributorConflict>()),
      );
      expect(await db.select(db.events).get(), hasLength(1));
    },
  );
  test(
    'base en disco y contexto sobreviven cerrar y reabrir; reintento histórico',
    () async {
      await db.close();
      final dir = await Directory.systemTemp.createTemp('cuponera_test_');
      final file = File('${dir.path}/test.sqlite');
      var disk = AppDatabase(NativeDatabase(file));
      try {
        final first = await AppServices.open(disk);
        final context = first.commands.context;
        await first.commands.execute(create('op1', 'd1'));
        await disk.close();
        disk = AppDatabase(NativeDatabase(file));
        final second = await AppServices.open(disk);
        expect(second.commands.context.deviceId, context.deviceId);
        expect(second.commands.context.operatorId, context.operatorId);
        expect(await second.distributors.watchActive().first, hasLength(1));
        await second.commands.execute(create('op1', 'd1'));
        expect(await disk.select(disk.events).get(), hasLength(1));
        expect(
          (await disk.customSelect('PRAGMA user_version').getSingle())
              .read<int>('user_version'),
          disk.schemaVersion,
        );
        expect(
          (await disk.customSelect('PRAGMA foreign_keys').getSingle())
              .read<int>('foreign_keys'),
          1,
        );
      } finally {
        await disk.close();
        await dir.delete(recursive: true);
      }
    },
  );
  test('base desconocida v0 se rechaza sin borrar sus datos', () async {
    await db.close();
    final dir = await Directory.systemTemp.createTemp('cuponera_unknown_');
    final file = File('${dir.path}/test.sqlite');
    final raw = sqlite3.open(file.path);
    raw.execute('CREATE TABLE legacy (value TEXT)');
    raw.execute("INSERT INTO legacy VALUES ('conservar')");
    raw.close();
    final unknown = AppDatabase(NativeDatabase(file));
    await expectLater(AppServices.open(unknown), throwsStateError);
    await unknown.close();
    final check = sqlite3.open(file.path);
    expect(
      check.select('SELECT value FROM legacy').single['value'],
      'conservar',
    );
    expect(check.userVersion, 0);
    check.close();
    await dir.delete(recursive: true);
  });
  test('versión futura se rechaza sin downgrade ni pérdida de datos', () async {
    await db.close();
    final dir = await Directory.systemTemp.createTemp('cuponera_future_');
    final file = File('${dir.path}/test.sqlite');
    final raw = sqlite3.open(file.path);
    raw.execute('CREATE TABLE legacy (value TEXT)');
    raw.execute("INSERT INTO legacy VALUES ('conservar')");
    raw.userVersion = 10;
    raw.close();
    final unknown = AppDatabase(NativeDatabase(file));
    await expectLater(AppServices.open(unknown), throwsStateError);
    await unknown.close();
    final check = sqlite3.open(file.path);
    expect(check.userVersion, 10);
    expect(
      check.select('SELECT value FROM legacy').single['value'],
      'conservar',
    );
    check.close();
    await dir.delete(recursive: true);
  });
}

class FailingProjection implements DistributorProjectionStore {
  FailingProjection(this.inner);
  final DistributorProjectionStore inner;
  bool fail = true;
  @override
  Future<domain.Distributor?> findById(String id) => inner.findById(id);
  @override
  Future<bool> alreadyApplied(BusinessEvent event) =>
      inner.alreadyApplied(event);
  @override
  Future<void> insert(domain.Distributor value) async {
    await inner.insert(value);
    if (fail) throw StateError('Injected projection failure');
  }

  @override
  Future<void> update(domain.Distributor value) async {
    await inner.update(value);
    if (fail) throw StateError('Injected projection failure');
  }
}
