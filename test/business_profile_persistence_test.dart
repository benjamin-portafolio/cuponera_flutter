import 'dart:io';
import 'package:cuponera/app_services.dart';
import 'package:cuponera/application/commands/business/business_profile_command_service.dart';
import 'package:cuponera/application/commands/business/save_business_profile_command.dart';
import 'package:cuponera/application/events/business_event.dart';
import 'package:cuponera/application/events/event_processor.dart';
import 'package:cuponera/application/events/handlers/business_profile_event_handler.dart';
import 'package:cuponera/application/events/handlers/distributor_event_handler.dart';
import 'package:cuponera/application/events/payloads/business_profile_payload.dart';
import 'package:cuponera/application/events/projections/business_profile_projection_store.dart';
import 'package:cuponera/data/local/drift/app_database.dart';
import 'package:cuponera/data/local/drift/drift_business_profile_projection_store.dart';
import 'package:cuponera/data/local/drift/drift_distributor_projection_store.dart';
import 'package:cuponera/data/local/drift/drift_local_event_store.dart';
import 'package:cuponera/domain/business/business_profile.dart' as domain;
import 'package:drift/native.dart';
import 'package:flutter_test/flutter_test.dart';

final instant = DateTime.utc(2026, 12, 2, 12);
SaveBusinessProfileCommand save(
  String id, {
  domain.BusinessProfile? base,
  domain.BusinessFields? fields,
}) => SaveBusinessProfileCommand(
  operationId: id,
  occurredAt: instant,
  base: base,
  fields: fields ?? domain.BusinessFields(name: 'Negocio ficticio'),
);

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  late AppDatabase db;
  late AppServices services;
  late DriftBusinessProfileProjectionStore projection;
  setUp(() async {
    db = AppDatabase(NativeDatabase.memory());
    services = await AppServices.open(db);
    projection = DriftBusinessProfileProjectionStore(db);
  });
  tearDown(() => db.close());

  test(
    'perfil ausente hasta guardar; trim, opcionales NULL, teléfono textual y singleton',
    () async {
      expect(await services.businessProfile.watch().first, isNull);
      expect(() => domain.BusinessFields(name: '  '), throwsArgumentError);
      final fields = domain.BusinessFields(
        name: ' Negocio ficticio ',
        description: ' \n ',
        address: ' Calle ficticia 1 ',
        openingHours: ' Lun–sáb 9:00–18:00 ',
        phone: ' +52 001 ext. 02 ',
      );
      await services.businessCommands.execute(save('create', fields: fields));
      final p = (await projection.find())!;
      expect(p.fields.name, 'Negocio ficticio');
      expect(p.fields.description, isNull);
      expect(p.fields.address, 'Calle ficticia 1');
      expect(p.fields.phone, '+52 001 ext. 02');
      final event = await db.select(db.events).getSingle();
      expect(event.aggregateType, 'business_profile');
      expect(event.aggregateId, 'main');
      expect(event.applicationStatus, 'applied');
      expect(event.deliveryStatus, 'not_required');
      await expectLater(
        db.customStatement(
          "INSERT INTO business_profile SELECT 'other',name,description,address,opening_hours,phone,version,created_at,updated_at,created_event_id,last_event_id FROM business_profile",
        ),
        throwsA(anything),
      );
      await expectLater(
        db.customStatement("UPDATE business_profile SET name=' '"),
        throwsA(anything),
      );
      expect(await db.select(db.businessProfiles).get(), hasLength(1));
      expect(await db.customSelect('PRAGMA foreign_key_check').get(), isEmpty);
    },
  );

  test(
    'editar conserva alta; vaciar opcionales; no-op no crea evento; base obsoleta falla',
    () async {
      await services.businessCommands.execute(
        save(
          'create',
          fields: domain.BusinessFields(
            name: 'Anterior',
            description: 'Descripción ficticia',
            address: 'Dirección ficticia',
            openingHours: '9–18',
            phone: '001',
          ),
        ),
      );
      final base = (await projection.find())!;
      await services.businessCommands.execute(
        save(
          'edit',
          base: base,
          fields: domain.BusinessFields(
            name: 'Nuevo',
            description: ' ',
            address: '',
            openingHours: '\n',
            phone: ' ',
          ),
        ),
      );
      final edited = (await projection.find())!;
      expect(edited.version, 2);
      expect(edited.createdEventId, base.createdEventId);
      expect(edited.createdAt, base.createdAt);
      expect([
        edited.fields.description,
        edited.fields.address,
        edited.fields.openingHours,
        edited.fields.phone,
      ], everyElement(isNull));
      expect(
        await services.businessCommands.execute(
          save('noop', base: edited, fields: edited.fields),
        ),
        isFalse,
      );
      await expectLater(
        services.businessCommands.execute(
          save('stale', base: base, fields: base.fields),
        ),
        throwsA(isA<domain.BusinessProfileConflict>()),
      );
      await expectLater(
        services.businessCommands.execute(save('second-create')),
        throwsA(isA<domain.BusinessProfileConflict>()),
      );
      expect(await db.select(db.events).get(), hasLength(2));
    },
  );

  test(
    'reintentos y reaplicación históricos no revierten edición; colisión de contenido falla',
    () async {
      final create = save('create');
      await services.businessCommands.execute(create);
      final original = eventFromRow(await db.select(db.events).getSingle());
      final base = (await projection.find())!;
      final edit = save(
        'edit',
        base: base,
        fields: domain.BusinessFields(name: 'Editado'),
      );
      await services.businessCommands.execute(edit);
      await services.businessCommands.execute(edit);
      await services.businessCommands.execute(create);
      await BusinessProfileEventHandler(projection).apply(original);
      expect((await projection.find())!.fields.name, 'Editado');
      expect((await projection.find())!.version, 2);
      await expectLater(
        services.businessCommands.execute(
          save('create', fields: domain.BusinessFields(name: 'Distinto')),
        ),
        throwsA(isA<OperationIdentityConflict>()),
      );
      expect(await db.select(db.events).get(), hasLength(2));
    },
  );

  test('dos altas o ediciones concurrentes: solo una confirma', () async {
    Future<bool> attempt(SaveBusinessProfileCommand command) async {
      try {
        await services.businessCommands.execute(command);
        return true;
      } on domain.BusinessProfileConflict {
        return false;
      }
    }

    expect(
      (await Future.wait([
        attempt(save('a')),
        attempt(save('b')),
      ])).where((ok) => ok),
      hasLength(1),
    );
    final base = (await projection.find())!;
    expect(
      (await Future.wait([
        attempt(
          save(
            'c',
            base: base,
            fields: domain.BusinessFields(name: 'C'),
          ),
        ),
        attempt(
          save(
            'd',
            base: base,
            fields: domain.BusinessFields(name: 'D'),
          ),
        ),
      ])).where((ok) => ok),
      hasLength(1),
    );
    expect(await db.select(db.events).get(), hasLength(2));
  });

  test(
    'fallo después de proyectar revierte evento y fila; mismo intento recuperable',
    () async {
      final failing = FailingBusinessProjection(projection);
      final events = DriftLocalEventStore(
        db,
        EventProcessor(
          DistributorEventHandler(DriftDistributorProjectionStore(db)),
          business: BusinessProfileEventHandler(failing),
        ),
      );
      final commands = BusinessProfileCommandService(
        events: events,
        projection: projection,
        context: services.businessCommands.context,
      );
      final create = save('create');
      await expectLater(commands.execute(create), throwsStateError);
      expect(await projection.find(), isNull);
      expect(await db.select(db.events).get(), isEmpty);
      failing.fail = false;
      await commands.execute(create);
      final base = (await projection.find())!;
      failing.fail = true;
      final edit = save(
        'edit',
        base: base,
        fields: domain.BusinessFields(name: 'Editado'),
      );
      await expectLater(commands.execute(edit), throwsStateError);
      expect((await projection.find())!.sameRevision(base), isTrue);
      expect(await db.select(db.events).get(), hasLength(1));
      failing.fail = false;
      await commands.execute(edit);
      expect((await projection.find())!.version, 2);
    },
  );

  test(
    'decoder estricto y handler rechazan contrato, agregado y base inválidos',
    () async {
      expect(
        () => BusinessProfileCreatedPayload.fromJson({'name': 'N'}),
        throwsFormatException,
      );
      final fields = BusinessProfileCreatedPayload(
        domain.BusinessFields(name: 'N'),
      ).toJson();
      expect(
        () => BusinessProfileCreatedPayload.fromJson({...fields, 'phone': 123}),
        throwsFormatException,
      );
      final context = services.businessCommands.context;
      Future<void> apply({
        String id = 'main',
        int version = 2,
        int base = 0,
        Map<String, Object?>? payload,
      }) => services.businessCommands.events.appendAndApply(
        BusinessEvent(
          eventId: 'bad',
          aggregateType: 'business_profile',
          aggregateId: id,
          eventType: BusinessProfileCreatedPayload.eventType,
          deviceId: context.deviceId,
          operatorId: context.operatorId,
          occurredAt: instant,
          baseVersion: base,
          payloadVersion: version,
          payload: payload ?? fields,
        ),
        refs: [LocalEventRef.affects('business_profile', id)],
      );
      await expectLater(apply(id: 'other'), throwsFormatException);
      await expectLater(apply(version: 3), throwsFormatException);
      await expectLater(
        apply(base: 1),
        throwsA(isA<domain.BusinessProfileConflict>()),
      );
      await expectLater(
        apply(payload: {...fields, 'extra': ''}),
        throwsFormatException,
      );
      expect(await db.select(db.events).get(), isEmpty);
    },
  );

  test(
    'perfil e identidad de instalación sobreviven cerrar y reabrir SQLite',
    () async {
      await db.close();
      final dir = await Directory.systemTemp.createTemp('cuponera_business_');
      final file = File('${dir.path}/test.sqlite');
      var disk = AppDatabase(NativeDatabase(file));
      try {
        final first = await AppServices.open(disk);
        await first.businessCommands.execute(
          save(
            'create',
            fields: domain.BusinessFields(
              name: 'Negocio ficticio',
              description: 'Descripción ficticia',
              address: 'Dirección ficticia',
              openingHours: '9–18',
              phone: '001',
              googleMapsUrl: 'https://maps.app.goo.gl/PBUh4ecAFepLdvao9',
            ),
          ),
        );
        final profile = (await first.businessProfile.watch().first)!;
        final device = first.commands.context.deviceId;
        await disk.close();
        disk = AppDatabase(NativeDatabase(file));
        final second = await AppServices.open(disk);
        expect(second.commands.context.deviceId, device);
        expect(
          (await second.businessProfile.watch().first)!.sameRevision(profile),
          isTrue,
        );
        expect(await disk.select(disk.events).get(), hasLength(1));
      } finally {
        await disk.close();
        await dir.delete(recursive: true);
      }
    },
  );
}

class FailingBusinessProjection implements BusinessProfileProjectionStore {
  FailingBusinessProjection(this.inner);
  final BusinessProfileProjectionStore inner;
  bool fail = true;
  @override
  Future<domain.BusinessProfile?> find() => inner.find();
  @override
  Future<bool> alreadyApplied(BusinessEvent event) =>
      inner.alreadyApplied(event);
  @override
  Future<void> insert(domain.BusinessProfile profile) async {
    await inner.insert(profile);
    if (fail) throw StateError('Injected failure');
  }

  @override
  Future<void> update(domain.BusinessProfile profile) async {
    await inner.update(profile);
    if (fail) throw StateError('Injected failure');
  }
}
