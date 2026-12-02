import 'dart:async';
import 'support/ui_helpers.dart';
import 'package:cuponera/app_services.dart';
import 'package:cuponera/application/commands/distributors/distributor_command_service.dart';
import 'package:cuponera/application/commands/distributors/distributor_commands.dart';
import 'package:cuponera/application/events/business_event.dart';
import 'package:cuponera/application/events/local_event_store.dart';
import 'package:cuponera/data/local/drift/app_database.dart';
import 'package:cuponera/domain/distributors/distributor.dart' as domain;
import 'package:cuponera/domain/distributors/distributor_repository.dart';
import 'package:cuponera/main.dart';
import 'package:drift/native.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  late AppDatabase db;
  late AppServices services;
  setUp(() async {
    db = AppDatabase(NativeDatabase.memory());
    services = await AppServices.open(db);
  });
  tearDown(() async => db.close());
  void uiTest(String name, Future<void> Function(WidgetTester) body) {
    testWidgets(name, (tester) async {
      try {
        await body(tester);
      } finally {
        await tester.pumpWidget(const SizedBox());
        await tester.pump(const Duration(seconds: 1));
        await tester.runAsync(() => db.close());
      }
    });
  }

  uiTest('menú cierra, selección/títulos y configuración siguen accesibles', (
    tester,
  ) async {
    await navigate(tester, services);
    expect(find.byKey(const Key('list_empty')), findsOneWidget);
    expect(find.byType(Drawer), findsNothing);
    expect(find.text('Distribuidores'), findsOneWidget);
    await tester.tap(find.byTooltip('Open navigation menu'));
    await settleUi(tester);
    expect(
      tester
          .widget<ListTile>(find.byKey(const Key('nav_distributors')))
          .selected,
      isTrue,
    );
    await tapKey(tester, 'nav_configuration');
    expect(find.text('Configuración de cupones'), findsOneWidget);
    expect(find.byKey(const Key('add_distributor')), findsNothing);
  });
  uiTest('cancelar alta y validar nombre vacío no genera eventos', (
    tester,
  ) async {
    await navigate(tester, services);
    await tapKey(tester, 'add_distributor');
    await enter(tester, 'name', '   ');
    await tapKey(tester, 'save');
    expect(find.text('El nombre es obligatorio.'), findsOneWidget);
    await enter(tester, 'name', 'Dato descartado');
    await tapKey(tester, 'cancel_form');
    expect(await db.select(db.events).get(), isEmpty);
  });
  uiTest(
    'alta, advertencia duplicado permitida, editar/vaciar y confirmar baja lógica',
    (tester) async {
      await navigate(tester, services);
      await tapKey(tester, 'add_distributor');
      await enter(tester, 'name', '  Distribuidor ficticio  ');
      await enter(tester, 'phone', '  001 +52  ');
      await enter(tester, 'notes', 'Nota ficticia');
      await tapKey(tester, 'save');
      final first = ((await tester.runAsync(
        () => services.distributors.watchActive().first,
      ))!).single;
      expect(first.fields.name, 'Distribuidor ficticio');
      expect(first.fields.phone, '001 +52');
      await tapKey(tester, 'add_distributor');
      await enter(tester, 'name', 'Distribuidor ficticio');
      await settleUi(tester);
      expect(find.byKey(const Key('duplicate_warning')), findsOneWidget);
      await tapKey(tester, 'save');
      expect(
        (await tester.runAsync(
          () => services.distributors.watchActive().first,
        ))!,
        hasLength(2),
      );
      await tapKey(tester, 'distributor_${first.id}');
      expect(
        tester
            .widget<TextFormField>(find.byKey(const Key('phone')))
            .controller!
            .text,
        '001 +52',
      );
      await enter(tester, 'name', 'Distribuidor editado');
      await enter(tester, 'phone', '');
      await enter(tester, 'notes', '');
      await tapKey(tester, 'save');
      final edited = ((await tester.runAsync(
        () => services.distributors.watchActive().first,
      ))!).firstWhere((d) => d.id == first.id);
      expect(edited.fields.phone, isNull);
      expect(edited.fields.notes, isNull);
      expect(edited.version, 2);
      await tapKey(tester, 'delete_${first.id}');
      expect(
        find.descendant(
          of: find.byType(AlertDialog),
          matching: find.textContaining('Distribuidor editado'),
        ),
        findsOneWidget,
      );
      expect(find.textContaining('se conservará su historial'), findsOneWidget);
      await tapKey(tester, 'confirm_delete');
      expect(
        (await tester.runAsync(
          () => services.distributors.watchActive().first,
        ))!,
        hasLength(1),
      );
      expect(await db.select(db.distributors).get(), hasLength(2));
      expect(
        (await db.select(db.distributors).get())
            .firstWhere((d) => d.id == first.id)
            .active,
        isFalse,
      );
      expect(await db.select(db.events).get(), hasLength(4));
    },
  );
  uiTest(
    'cancelar edición y baja no cambia datos ni historia; guardar sin cambios',
    (tester) async {
      await _seed(services);
      final original = ((await tester.runAsync(
        () => services.distributors.watchActive().first,
      ))!).single;
      await navigate(tester, services);
      await tapKey(tester, 'distributor_${original.id}');
      await enter(tester, 'name', 'Descartado');
      await tapKey(tester, 'cancel_form');
      await tapKey(tester, 'delete_${original.id}');
      await tapKey(tester, 'cancel_delete');
      final after = ((await tester.runAsync(
        () => services.distributors.watchActive().first,
      ))!).single;
      expect(after.sameRevision(original), isTrue);
      await tapKey(tester, 'distributor_${original.id}');
      await tapKey(tester, 'save');
      expect(find.text('Sin cambios.'), findsOneWidget);
      expect(await db.select(db.events).get(), hasLength(1));
    },
  );
  uiTest(
    'edición y confirmación de baja muestran conflicto si la base cambió',
    (tester) async {
      await _seed(services);
      final base = ((await tester.runAsync(
        () => services.distributors.watchActive().first,
      ))!).single;
      await navigate(tester, services);
      await tapKey(tester, 'distributor_${base.id}');
      await services.commands.execute(
        UpdateDistributorCommand(
          operationId: 'concurrent',
          occurredAt: DateTime.now().toUtc(),
          base: base,
          fields: domain.DistributorFields(name: 'Cambio concurrente'),
        ),
      );
      await enter(tester, 'name', 'Intento anterior');
      await tapKey(tester, 'save');
      expect(find.byKey(const Key('save_error')), findsOneWidget);
      expect(
        tester
            .widget<TextFormField>(find.byKey(const Key('name')))
            .controller!
            .text,
        'Intento anterior',
      );
      await tapKey(tester, 'cancel_form');
      final current = ((await tester.runAsync(
        () => services.distributors.watchActive().first,
      ))!).single;
      await tapKey(tester, 'delete_${base.id}');
      await services.commands.execute(
        UpdateDistributorCommand(
          operationId: 'concurrent2',
          occurredAt: DateTime.now().toUtc(),
          base: current,
          fields: domain.DistributorFields(name: 'Ganador'),
        ),
      );
      await tapKey(tester, 'confirm_delete');
      expect(find.byKey(const Key('delete_error')), findsOneWidget);
      await tapKey(tester, 'cancel_delete');
      expect(await db.select(db.events).get(), hasLength(3));
    },
  );
  uiTest(
    'error tras commit conserva formulario; reintento no duplica operación',
    (tester) async {
      final store = ControlledStore(services.commands.events)
        ..loseNextAcknowledgement = true;
      final controlled = _withStore(services, store);
      await navigate(tester, controlled);
      await tapKey(tester, 'add_distributor');
      await enter(tester, 'name', 'Reintento ficticio');
      await tapKey(tester, 'save');
      expect(find.byKey(const Key('save_error')), findsOneWidget);
      expect(await db.select(db.events).get(), hasLength(1));
      await tapKey(tester, 'save');
      expect(find.text('Distribuidor guardado.'), findsOneWidget);
      expect(await db.select(db.events).get(), hasLength(1));
      expect(
        (await tester.runAsync(
          () => services.distributors.watchActive().first,
        ))!,
        hasLength(1),
      );
    },
  );
  uiTest('guardado en curso bloquea doble envío y cancelar hasta confirmar', (
    tester,
  ) async {
    final store = ControlledStore(services.commands.events)
      ..gate = Completer<void>();
    await navigate(tester, _withStore(services, store));
    await tapKey(tester, 'add_distributor');
    await enter(tester, 'name', 'Guardado ficticio');
    await tester.ensureVisible(find.byKey(const Key('save')));
    await tester.tap(find.byKey(const Key('save')));
    await tester.pump();
    expect(
      tester.widget<FilledButton>(find.byKey(const Key('save'))).onPressed,
      isNull,
    );
    expect(
      tester.widget<IconButton>(find.byKey(const Key('cancel_form'))).onPressed,
      isNull,
    );
    expect(find.text('Guardando…'), findsOneWidget);
    expect(await db.select(db.events).get(), isEmpty);
    store.gate!.complete();
    await settleUi(tester);
    expect(await db.select(db.events).get(), hasLength(1));
  });
  uiTest(
    'baja bloquea doble confirmación y recupera un reintento tras commit',
    (tester) async {
      await _seed(services);
      final base = (await tester.runAsync(
        () => services.distributors.watchActive().first,
      ))!.single;
      final store = ControlledStore(services.commands.events)
        ..loseNextAcknowledgement = true;
      await navigate(tester, _withStore(services, store));
      await tapKey(tester, 'delete_${base.id}');
      store.gate = Completer<void>();
      await tester.tap(find.byKey(const Key('confirm_delete')));
      await tester.pump();
      expect(
        tester
            .widget<FilledButton>(find.byKey(const Key('confirm_delete')))
            .onPressed,
        isNull,
      );
      expect(
        tester
            .widget<TextButton>(find.byKey(const Key('cancel_delete')))
            .onPressed,
        isNull,
      );
      expect(await db.select(db.events).get(), hasLength(1));
      store.gate!.complete();
      await settleUi(tester);
      expect(find.byKey(const Key('delete_error')), findsOneWidget);
      expect(await db.select(db.events).get(), hasLength(2));
      await tapKey(tester, 'confirm_delete');
      expect(find.byKey(const Key('list_empty')), findsOneWidget);
      expect(await db.select(db.events).get(), hasLength(2));
    },
  );
  uiTest('listado muestra carga/error y permite reintentar', (tester) async {
    final controller = StreamController<List<domain.Distributor>>.broadcast();
    final controlled = AppServices(
      businessProfile: services.businessProfile,
      businessCommands: services.businessCommands,
      promotions: services.promotions,
      promotionCommands: services.promotionCommands,
      distributors: ControlledRepository(controller.stream),
      commands: services.commands,
    );
    await tester.pumpWidget(CuponeraApp(services: controlled));
    await tester.pump();
    await tester.tap(find.byTooltip('Open navigation menu'));
    await tester.pump();
    await tester.pump(const Duration(seconds: 1));
    await tester.tap(find.byKey(const Key('nav_distributors')));
    await tester.pump();
    await tester.pump(const Duration(seconds: 1));
    expect(find.byKey(const Key('list_loading')), findsOneWidget);
    controller.addError(StateError('injected'));
    await tester.pump();
    await tester.pump();
    expect(find.byKey(const Key('list_error')), findsOneWidget);
    await tester.tap(find.text('Reintentar'));
    await tester.pump();
    controller.add([]);
    await settleUi(tester);
    expect(find.byKey(const Key('list_empty')), findsOneWidget);
    await tester.pumpWidget(const SizedBox());
    await controller.close();
  });
}

Future<void> _seed(AppServices services) => services.commands.execute(
  CreateDistributorCommand(
    operationId: 'seed',
    occurredAt: DateTime.now().toUtc(),
    distributorId: 'ficticio',
    fields: domain.DistributorFields(name: 'Distribuidor ficticio'),
  ),
);
AppServices _withStore(AppServices services, LocalEventStore store) =>
    AppServices(
      businessProfile: services.businessProfile,
      businessCommands: services.businessCommands,
      promotions: services.promotions,
      promotionCommands: services.promotionCommands,
      distributors: services.distributors,
      commands: DistributorCommandService(
        events: store,
        projection: services.commands.projection,
        context: services.commands.context,
      ),
    );

class ControlledStore implements LocalEventStore {
  ControlledStore(this.inner);
  final LocalEventStore inner;
  bool loseNextAcknowledgement = false;
  Completer<void>? gate;
  @override
  Future<T> atomic<T>(Future<T> Function() action) async {
    await gate?.future;
    final result = await inner.atomic(action);
    if (loseNextAcknowledgement) {
      loseNextAcknowledgement = false;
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

class ControlledRepository implements DistributorRepository {
  ControlledRepository(this.stream);
  final Stream<List<domain.Distributor>> stream;
  @override
  Stream<List<domain.Distributor>> watchActive() => stream;
}
