import 'dart:async';
import 'package:cuponera/app_services.dart';
import 'package:cuponera/application/commands/business/business_profile_command_service.dart';
import 'package:cuponera/application/commands/business/save_business_profile_command.dart';
import 'package:cuponera/application/events/business_event.dart';
import 'package:cuponera/application/events/local_event_store.dart';
import 'package:cuponera/data/local/drift/app_database.dart';
import 'package:cuponera/domain/business/business_profile.dart' as domain;
import 'package:cuponera/domain/business/business_profile_repository.dart';
import 'package:cuponera/main.dart';
import 'package:cuponera/presentation/business/business_profile_page.dart';
import 'package:drift/native.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'support/ui_helpers.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  late AppDatabase db;
  late AppServices services;
  setUp(() async {
    db = AppDatabase(NativeDatabase.memory());
    services = await AppServices.open(db);
  });
  tearDown(() => db.close());

  Future<void> open(WidgetTester tester) async {
    await tester.pumpWidget(CuponeraApp(services: services));
    await settleUi(tester);
    await tester.tap(find.byTooltip('Open navigation menu'));
    await settleUi(tester);
    await tapKey(tester, 'nav_business');
  }

  Future<void> close(WidgetTester tester) async {
    await tester.pumpWidget(const SizedBox());
    await tester.pump(const Duration(seconds: 1));
  }

  testWidgets(
    'menú, nombre requerido, guardar seis campos, reapertura y vaciar opcionales',
    (tester) async {
      try {
        await open(tester);
        expect(find.text('Datos del negocio'), findsOneWidget);
        await tapKey(tester, 'business_save');
        expect(find.text('El nombre es obligatorio.'), findsOneWidget);
        expect(await db.select(db.events).get(), isEmpty);
        await enter(tester, 'business_name', ' Negocio ficticio ');
        await enter(tester, 'business_description', 'Descripción ficticia');
        await enter(tester, 'business_address', 'Dirección ficticia');
        await enter(tester, 'business_hours', 'Lun–sáb 9–18\nDomingo cerrado');
        await enter(tester, 'business_phone', '+52 001 ext. 02');
        await enter(
          tester,
          'business_google_maps_url',
          'https://example.com/maps',
        );
        await tapKey(tester, 'business_save');
        expect(
          find.text('Pega un enlace válido de Google Maps desde Compartir.'),
          findsOneWidget,
        );
        expect(await db.select(db.events).get(), isEmpty);
        await enter(
          tester,
          'business_google_maps_url',
          'https://maps.app.goo.gl/PBUh4ecAFepLdvao9',
        );
        await tapKey(tester, 'business_save');
        expect(find.text('Datos del negocio guardados.'), findsOneWidget);
        expect(await db.select(db.businessProfiles).get(), hasLength(1));
        await close(tester);
        await open(tester);
        String text(String key) =>
            tester.widget<TextFormField>(find.byKey(Key(key))).controller!.text;
        expect(text('business_name'), 'Negocio ficticio');
        expect(text('business_description'), 'Descripción ficticia');
        expect(text('business_address'), 'Dirección ficticia');
        expect(text('business_hours'), 'Lun–sáb 9–18\nDomingo cerrado');
        expect(text('business_phone'), '+52 001 ext. 02');
        expect(
          text('business_google_maps_url'),
          'https://maps.app.goo.gl/PBUh4ecAFepLdvao9',
        );
        await tapKey(tester, 'business_save');
        expect(find.text('Sin cambios.'), findsOneWidget);
        expect(await db.select(db.events).get(), hasLength(1));
        for (final key in [
          'business_description',
          'business_address',
          'business_hours',
          'business_phone',
          'business_google_maps_url',
        ]) {
          await enter(tester, key, ' ');
        }
        await tapKey(tester, 'business_save');
        final p = (await tester.runAsync(
          () => services.businessProfile.watch().first,
        ))!;
        expect(p.version, 2);
        expect([
          p.fields.description,
          p.fields.address,
          p.fields.openingHours,
          p.fields.phone,
          p.fields.googleMapsUrl,
        ], everyElement(isNull));
        expect(tester.takeException(), isNull);
      } finally {
        await close(tester);
      }
    },
  );

  testWidgets(
    'conflicto conserva borrador y recargar requiere confirmar descarte',
    (tester) async {
      await services.businessCommands.execute(
        SaveBusinessProfileCommand(
          operationId: 'seed',
          occurredAt: DateTime.utc(2026, 12, 2),
          base: null,
          fields: domain.BusinessFields(name: 'Original'),
        ),
      );
      try {
        await open(tester);
        await enter(tester, 'business_name', 'Borrador');
        final base = (await tester.runAsync(
          () => services.businessProfile.watch().first,
        ))!;
        await services.businessCommands.execute(
          SaveBusinessProfileCommand(
            operationId: 'other',
            occurredAt: DateTime.utc(2026, 12, 2),
            base: base,
            fields: domain.BusinessFields(name: 'Actualizado externamente'),
          ),
        );
        await tapKey(tester, 'business_save');
        expect(find.byKey(const Key('business_save_error')), findsOneWidget);
        expect(
          tester
              .widget<TextFormField>(find.byKey(const Key('business_name')))
              .controller!
              .text,
          'Borrador',
        );
        expect(
          tester
              .widget<FilledButton>(find.byKey(const Key('business_save')))
              .onPressed,
          isNull,
        );
        await tapKey(tester, 'business_reload');
        await tester.tap(find.text('Cancelar'));
        await settleUi(tester);
        expect(
          tester
              .widget<TextFormField>(find.byKey(const Key('business_name')))
              .controller!
              .text,
          'Borrador',
        );
        await tapKey(tester, 'business_reload');
        await tapKey(tester, 'business_confirm_reload');
        expect(
          tester
              .widget<TextFormField>(find.byKey(const Key('business_name')))
              .controller!
              .text,
          'Actualizado externamente',
        );
        expect(await db.select(db.events).get(), hasLength(2));
      } finally {
        await close(tester);
      }
    },
  );

  testWidgets(
    'doble envío bloqueado y acuse perdido recuperado sin duplicar evento',
    (tester) async {
      final store = LostAckStore(services.businessCommands.events);
      services = withBusiness(
        services,
        commands: BusinessProfileCommandService(
          events: store,
          projection: services.businessCommands.projection,
          context: services.businessCommands.context,
        ),
      );
      try {
        await open(tester);
        await enter(tester, 'business_name', 'Negocio ficticio');
        final button = find.byKey(const Key('business_save'));
        await tester.ensureVisible(button);
        final submit = tester.widget<FilledButton>(button).onPressed!;
        submit();
        submit();
        await tester.pump();
        expect(tester.widget<FilledButton>(button).onPressed, isNull);
        store.gate.complete();
        await settleUi(tester);
        expect(find.byKey(const Key('business_save_error')), findsOneWidget);
        expect(await db.select(db.events).get(), hasLength(1));
        expect(
          tester
              .widget<TextFormField>(find.byKey(const Key('business_name')))
              .enabled,
          isFalse,
        );
        await tapKey(tester, 'business_save');
        expect(find.text('Datos del negocio guardados.'), findsOneWidget);
        expect(await db.select(db.events).get(), hasLength(1));
        await enter(tester, 'business_name', 'Edición siguiente');
        await tapKey(tester, 'business_save');
        expect(await db.select(db.events).get(), hasLength(2));
      } finally {
        await close(tester);
      }
    },
  );

  testWidgets('error de carga permite reintentar sin crear perfil vacío', (
    tester,
  ) async {
    final repository = ErrorOnceRepository();
    services = withBusiness(services, repository: repository);
    try {
      // Isolate this form's first read: the coupon screen now also reads the profile.
      await tester.pumpWidget(
        MaterialApp(
          home: Scaffold(body: BusinessProfilePage(services: services)),
        ),
      );
      await settleUi(tester);
      expect(
        find.text('No se pudieron cargar los datos del negocio.'),
        findsOneWidget,
      );
      await tapKey(tester, 'business_retry_load');
      expect(find.byKey(const Key('business_name')), findsOneWidget);
      expect(await db.select(db.businessProfiles).get(), isEmpty);
    } finally {
      await close(tester);
    }
  });
}

AppServices withBusiness(
  AppServices s, {
  BusinessProfileCommandService? commands,
  BusinessProfileRepository? repository,
}) => AppServices(
  distributors: s.distributors,
  commands: s.commands,
  promotions: s.promotions,
  promotionCommands: s.promotionCommands,
  businessProfile: repository ?? s.businessProfile,
  businessCommands: commands ?? s.businessCommands,
);

class LostAckStore implements LocalEventStore {
  LostAckStore(this.inner);
  final LocalEventStore inner;
  final gate = Completer<void>();
  bool fail = true;
  @override
  Future<T> atomic<T>(Future<T> Function() action) async {
    await gate.future;
    final result = await inner.atomic(action);
    if (fail) {
      fail = false;
      throw StateError('Injected lost acknowledgement');
    }
    return result;
  }

  @override
  Future<void> appendAndApply(
    BusinessEvent event, {
    required List<LocalEventRef> refs,
  }) => inner.appendAndApply(event, refs: refs);
}

class ErrorOnceRepository implements BusinessProfileRepository {
  bool fail = true;
  @override
  Stream<domain.BusinessProfile?> watch() {
    if (fail) {
      fail = false;
      return Stream.error(StateError('Injected read failure'));
    }
    return Stream.value(null);
  }
}
