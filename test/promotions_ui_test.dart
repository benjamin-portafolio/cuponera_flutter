import 'dart:async';
import 'support/ui_helpers.dart';
import 'package:cuponera/app_services.dart';
import 'package:cuponera/application/commands/promotions/promotion_command_service.dart';
import 'package:cuponera/application/commands/promotions/promotion_commands.dart';
import 'package:cuponera/application/events/business_event.dart';
import 'package:cuponera/application/events/local_event_store.dart';
import 'package:cuponera/data/local/drift/app_database.dart';
import 'package:cuponera/domain/promotions/promotion.dart' as domain;
import 'package:cuponera/domain/promotions/promotion_repository.dart';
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
    await _navigate(tester, services);
    expect(find.byKey(const Key('list_empty')), findsOneWidget);
    expect(find.byType(Drawer), findsNothing);
    expect(find.text('Promociones'), findsOneWidget);
    await tester.tap(find.byTooltip('Open navigation menu'));
    await settleUi(tester);
    expect(
      tester.widget<ListTile>(find.byKey(const Key('nav_promotions'))).selected,
      isTrue,
    );
    await tapKey(tester, 'nav_configuration');
    expect(find.text('Configuración de cupones'), findsOneWidget);
    expect(find.byKey(const Key('add_promotion')), findsNothing);
  });
  uiTest('cancelar alta y validar nombre vacío no genera eventos', (
    tester,
  ) async {
    await _navigate(tester, services);
    await tapKey(tester, 'add_promotion');
    await _required(tester);
    await enter(tester, 'name', '   ');
    await tapKey(tester, 'save');
    expect(find.text('El nombre es obligatorio.'), findsOneWidget);
    await enter(tester, 'name', 'Dato descartado');
    await tapKey(tester, 'cancel_form');
    expect(await db.select(db.events).get(), isEmpty);
  });
  uiTest('alta, nombres repetidos, editar/vaciar y confirmar baja lógica', (
    tester,
  ) async {
    await _navigate(tester, services);
    await tapKey(tester, 'add_promotion');
    await _required(tester);
    await enter(tester, 'name', '  Promoción ficticio  ');
    await enter(tester, 'benefit', '  Beneficio ficticio  ');
    await enter(tester, 'description', 'Descripción ficticia');
    await tapKey(tester, 'save');
    final first = ((await tester.runAsync(
      () => services.promotions.watchActive().first,
    ))!).single;
    expect(first.fields.name, 'Promoción ficticio');
    expect(first.fields.benefitName, 'Beneficio ficticio');
    await tapKey(tester, 'add_promotion');
    await _required(tester);
    await enter(tester, 'name', 'Promoción ficticio');
    await settleUi(tester);
    expect(find.byKey(const Key('save_error')), findsNothing);
    await tapKey(tester, 'save');
    expect(
      (await tester.runAsync(() => services.promotions.watchActive().first))!,
      hasLength(2),
    );
    await tapKey(tester, 'promotion_${first.id}');
    expect(
      tester
          .widget<TextFormField>(find.byKey(const Key('benefit')))
          .controller!
          .text,
      'Beneficio ficticio',
    );
    await enter(tester, 'name', 'Promoción editada');
    await enter(tester, 'terms', '');
    await enter(tester, 'description', '');
    await tapKey(tester, 'save');
    final edited = ((await tester.runAsync(
      () => services.promotions.watchActive().first,
    ))!).firstWhere((d) => d.id == first.id);
    expect(edited.fields.terms, '');
    expect(edited.fields.benefitDescription, '');
    expect(edited.version, 2);
    await tapKey(tester, 'delete_${first.id}');
    expect(
      find.descendant(
        of: find.byType(AlertDialog),
        matching: find.textContaining('Promoción editada'),
      ),
      findsOneWidget,
    );
    expect(find.textContaining('se conservará su historial'), findsOneWidget);
    await tapKey(tester, 'confirm_delete');
    expect(
      (await tester.runAsync(() => services.promotions.watchActive().first))!,
      hasLength(1),
    );
    expect(await db.select(db.campaigns).get(), hasLength(2));
    expect(
      (await db.select(db.campaigns).get())
          .firstWhere((d) => d.campaignId == first.id)
          .active,
      isFalse,
    );
    expect(await db.select(db.events).get(), hasLength(4));
  });
  uiTest(
    'cancelar edición y baja no cambia datos ni historia; guardar sin cambios',
    (tester) async {
      await _seed(services);
      final original = ((await tester.runAsync(
        () => services.promotions.watchActive().first,
      ))!).single;
      await _navigate(tester, services);
      await tapKey(tester, 'promotion_${original.id}');
      await enter(tester, 'name', 'Descartado');
      await tapKey(tester, 'cancel_form');
      await tapKey(tester, 'delete_${original.id}');
      await tapKey(tester, 'cancel_delete');
      final after = ((await tester.runAsync(
        () => services.promotions.watchActive().first,
      ))!).single;
      expect(after.sameRevision(original), isTrue);
      await tapKey(tester, 'promotion_${original.id}');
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
        () => services.promotions.watchActive().first,
      ))!).single;
      await _navigate(tester, services);
      await tapKey(tester, 'promotion_${base.id}');
      await services.promotionCommands.execute(
        UpdatePromotionCommand(
          operationId: 'concurrent',
          occurredAt: DateTime.now().toUtc(),
          base: base,
          fields: _fields('Cambio concurrente'),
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
        () => services.promotions.watchActive().first,
      ))!).single;
      await tapKey(tester, 'delete_${base.id}');
      await services.promotionCommands.execute(
        UpdatePromotionCommand(
          operationId: 'concurrent2',
          occurredAt: DateTime.now().toUtc(),
          base: current,
          fields: _fields('Ganador'),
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
      final store = ControlledStore(services.promotionCommands.events)
        ..loseNextAcknowledgement = true;
      final controlled = _withStore(services, store);
      await _navigate(tester, controlled);
      await tapKey(tester, 'add_promotion');
      await _required(tester);
      await enter(tester, 'name', 'Reintento ficticio');
      await tapKey(tester, 'save');
      expect(find.byKey(const Key('save_error')), findsOneWidget);
      expect(await db.select(db.events).get(), hasLength(1));
      await tapKey(tester, 'save');
      expect(find.text('Promoción guardada.'), findsOneWidget);
      expect(await db.select(db.events).get(), hasLength(1));
      expect(
        (await tester.runAsync(() => services.promotions.watchActive().first))!,
        hasLength(1),
      );
    },
  );
  uiTest('guardado en curso bloquea doble envío y cancelar hasta confirmar', (
    tester,
  ) async {
    final store = ControlledStore(services.promotionCommands.events)
      ..gate = Completer<void>();
    await _navigate(tester, _withStore(services, store));
    await tapKey(tester, 'add_promotion');
    await _required(tester);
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
        () => services.promotions.watchActive().first,
      ))!.single;
      final store = ControlledStore(services.promotionCommands.events)
        ..loseNextAcknowledgement = true;
      await _navigate(tester, _withStore(services, store));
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
  uiTest('alta y edición no piden fechas; validan beneficio', (tester) async {
    await _navigate(tester, services);
    await tapKey(tester, 'add_promotion');
    expect(find.byKey(const Key('valid_from')), findsNothing);
    expect(find.byKey(const Key('valid_until')), findsNothing);
    expect(find.byIcon(Icons.calendar_month_outlined), findsNothing);
    await enter(tester, 'name', 'Sin vigencia en catálogo');
    await tapKey(tester, 'save');
    expect(find.text('El beneficio es obligatorio.'), findsOneWidget);
    expect(await db.select(db.events).get(), isEmpty);
    await enter(tester, 'benefit', 'Producto');
    await tapKey(tester, 'save');
    final saved = (await tester.runAsync(
      () => services.promotions.watchActive().first,
    ))!.single;
    await tapKey(tester, 'promotion_${saved.id}');
    expect(find.byKey(const Key('valid_from')), findsNothing);
    expect(find.byKey(const Key('valid_until')), findsNothing);
    await tapKey(tester, 'save');
    expect(find.text('Sin cambios.'), findsOneWidget);
    expect(await db.select(db.events).get(), hasLength(1));
  });
  uiTest('cambiar datos después de un commit sin acuse no duplica el alta', (
    tester,
  ) async {
    final store = ControlledStore(services.promotionCommands.events)
      ..loseNextAcknowledgement = true;
    await _navigate(tester, _withStore(services, store));
    await tapKey(tester, 'add_promotion');
    await _required(tester);
    await enter(tester, 'name', 'Confirmada');
    await tapKey(tester, 'save');
    expect(find.byKey(const Key('save_error')), findsOneWidget);
    await enter(tester, 'name', 'Contenido diferente');
    await tapKey(tester, 'save');
    expect(
      find.textContaining('ya se confirmó con otros datos'),
      findsOneWidget,
    );
    expect(await db.select(db.events).get(), hasLength(1));
    await tapKey(tester, 'cancel_form');
  });
  uiTest('listado muestra carga/error y permite reintentar', (tester) async {
    final controller = StreamController<List<domain.Promotion>>.broadcast();
    final controlled = AppServices(
      businessProfile: services.businessProfile,
      businessCommands: services.businessCommands,
      distributors: services.distributors,
      commands: services.commands,
      promotions: ControlledRepository(controller.stream),
      promotionCommands: services.promotionCommands,
    );
    await tester.pumpWidget(CuponeraApp(services: controlled));
    await tester.pump();
    await tester.tap(find.byTooltip('Open navigation menu'));
    await tester.pump();
    await tester.pump(const Duration(seconds: 1));
    await tester.tap(find.byKey(const Key('nav_promotions')));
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

Future<void> _seed(AppServices services) => services.promotionCommands.execute(
  CreatePromotionCommand(
    operationId: 'seed',
    occurredAt: DateTime.now().toUtc(),
    promotionId: 'ficticio',
    benefitId: 'benefit-ficticio',
    fields: _fields('Promoción ficticia'),
  ),
);
AppServices _withStore(AppServices services, LocalEventStore store) =>
    AppServices(
      businessProfile: services.businessProfile,
      businessCommands: services.businessCommands,
      distributors: services.distributors,
      commands: services.commands,
      promotions: services.promotions,
      promotionCommands: PromotionCommandService(
        events: store,
        projection: services.promotionCommands.projection,
        context: services.promotionCommands.context,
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

class ControlledRepository implements PromotionRepository {
  ControlledRepository(this.stream);
  final Stream<List<domain.Promotion>> stream;
  @override
  Stream<List<domain.Promotion>> watchActive() => stream;
}

Future<void> _navigate(WidgetTester tester, AppServices services) async {
  await tester.pumpWidget(CuponeraApp(services: services));
  await settleUi(tester);
  await tester.tap(find.byTooltip('Open navigation menu'));
  await settleUi(tester);
  await tapKey(tester, 'nav_promotions');
}

Future<void> _required(WidgetTester tester) async {
  await enter(tester, 'benefit', 'Producto ficticio');
}

domain.PromotionFields _fields(String name) =>
    domain.PromotionFields(name: name, benefitName: 'Producto ficticio');
