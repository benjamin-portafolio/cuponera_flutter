import 'dart:async';
import 'package:cuponera/app_services.dart';
import 'package:cuponera/application/commands/redemption/redemption_commands.dart';
import 'package:cuponera/application/commands/redemption/redemption_command_service.dart';
import 'package:cuponera/data/local/drift/app_database.dart';
import 'package:cuponera/data/local/drift/drift_redemption_projection_store.dart';
import 'package:cuponera/main.dart';
import 'package:cuponera/presentation/redemption/coupon_review_page.dart';
import 'package:cuponera/presentation/redemption/redemption_home_page.dart';
import 'package:drift/native.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mobile_scanner/mobile_scanner.dart';
import 'support/coupon_fixtures.dart';
import 'support/fake_coupon_camera.dart';
import 'support/ui_helpers.dart';

class ControlledRedemption extends RedemptionCommandService {
  ControlledRedemption(AppServices s, AppDatabase db)
    : super(
        events: s.couponCommands!.events,
        projection: DriftRedemptionProjectionStore(db),
        context: s.commands.context,
        clock: () => couponTestTime,
      );
  final gate = Completer<void>();
  bool loseResponse = false;
  bool wait = false;
  int calls = 0;
  @override
  Future<void> redeem(RedeemCouponCommand command) async {
    calls++;
    if (wait) await gate.future;
    await super.redeem(command);
    if (loseResponse) {
      loseResponse = false;
      throw StateError('synthetic lost response');
    }
  }
}

void main() {
  late AppDatabase db;
  late AppServices services;
  late String code;
  late String id;
  late FakeCouponCamera camera;
  late MobileScannerPlatform previous;
  setUp(() async {
    db = AppDatabase(NativeDatabase.memory());
    services = await AppServices.open(db);
    final issue = prepareCouponTest(await seedCouponCatalogs(services));
    await services.couponCommands!.execute(issue);
    final c = issue.issuance.batches.first.promotions.first.coupons.first;
    code = c.code;
    id = c.id;
    previous = MobileScannerPlatform.instance;
    camera = FakeCouponCamera();
    MobileScannerPlatform.instance = camera;
  });
  tearDown(() async {
    MobileScannerPlatform.instance = previous;
    await camera.captures.close();
    await db.close();
  });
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

  Future<void> home(WidgetTester t) async {
    await t.pumpWidget(
      MaterialApp(
        home: Scaffold(
          body: RedemptionHomePage(
            services: services,
            clock: () => couponTestTime,
          ),
        ),
      ),
    );
    await settleUi(t);
  }

  Future<void> manual(WidgetTester t, String value) async {
    await tapKey(t, 'enter_coupon_code');
    await enter(t, 'manual_coupon_code', value);
    await tapKey(t, 'lookup_manual_coupon');
  }

  Future<void> review(
    WidgetTester t, {
    String? value,
    RedemptionCommandService? commands,
    DateTime Function()? clock,
  }) async {
    await t.pumpWidget(
      MaterialApp(
        home: Builder(
          builder: (context) => Scaffold(
            body: TextButton(
              onPressed: () => Navigator.push<void>(
                context,
                MaterialPageRoute(
                  builder: (_) => CouponReviewPage(
                    code: value ?? code,
                    repository: services.redemptions!,
                    commands: commands ?? services.redemptionCommands!,
                    clock: clock ?? () => couponTestTime,
                  ),
                ),
              ),
              child: const Text('Abrir'),
            ),
          ),
        ),
      ),
    );
    await t.tap(find.text('Abrir'));
    await settleUi(t);
  }

  uiTest('app starts with scan action and can return home from menu', (
    t,
  ) async {
    await t.pumpWidget(CuponeraApp(services: services));
    await settleUi(t);
    expect(find.byKey(const Key('scan_coupon')), findsOneWidget);
    await t.tap(find.byTooltip('Open navigation menu'));
    await settleUi(t);
    await tapKey(t, 'nav_distributors');
    await t.tap(find.byTooltip('Open navigation menu'));
    await settleUi(t);
    await tapKey(t, 'nav_home');
    expect(find.text('Canjear un cupón'), findsOneWidget);
  });
  uiTest('manual lookup shows snapshots; cancellation leaves canje untouched', (
    t,
  ) async {
    await home(t);
    await manual(t, code);
    expect(find.text('Beneficio de prueba 1'), findsOneWidget);
    expect(
      find.text('Presentar antes de caducar. Un solo uso.'),
      findsOneWidget,
    );
    expect(find.textContaining('Distribuidor ficticio 1'), findsOneWidget);
    await t.ensureVisible(find.text('Cancelar'));
    await settleUi(t);
    await t.tap(find.text('Cancelar'));
    await settleUi(t);
    expect(await db.select(db.redemptions).get(), isEmpty);
    expect(find.byKey(const Key('scan_coupon')), findsOneWidget);
  });
  uiTest(
    'camera stops repeated frames, confirms one canje and returns to home',
    (t) async {
      await home(t);
      await tapKey(t, 'scan_coupon');
      expect(camera.starts, 1);
      expect(camera.options!.formats, [BarcodeFormat.code128]);
      camera.detect(code);
      camera.detect(code);
      await settleUi(t);
      expect(find.byType(CouponReviewPage), findsOneWidget);
      expect(camera.stops, greaterThanOrEqualTo(1));
      expect(await db.select(db.redemptions).get(), isEmpty);
      await tapKey(t, 'confirm_redemption');
      expect(find.text('Cupón canjeado correctamente'), findsOneWidget);
      expect(find.byKey(const Key('scan_coupon')), findsOneWidget);
      expect(await db.select(db.redemptions).get(), hasLength(1));
      await manual(t, code);
      expect(find.text('Cupón ya canjeado.'), findsOneWidget);
      expect(find.textContaining('Canje registrado:'), findsOneWidget);
    },
  );
  uiTest('denied camera permission allows manual code without consumption', (
    t,
  ) async {
    camera.denied = true;
    await home(t);
    await tapKey(t, 'scan_coupon');
    expect(find.textContaining('Permiso de cámara denegado'), findsOneWidget);
    await t.tap(find.text('Ingresar código'));
    await settleUi(t);
    await enter(t, 'manual_coupon_code', code);
    await tapKey(t, 'lookup_manual_coupon');
    expect(find.text('Beneficio de prueba 1'), findsOneWidget);
    expect(await db.select(db.redemptions).get(), isEmpty);
  });
  uiTest(
    'camera pauses/resumes with app lifecycle and cancels without consumption',
    (t) async {
      await home(t);
      await tapKey(t, 'scan_coupon');
      t.binding.handleAppLifecycleStateChanged(AppLifecycleState.inactive);
      await settleUi(t);
      expect(camera.stops, greaterThan(0));
      t.binding.handleAppLifecycleStateChanged(AppLifecycleState.resumed);
      await settleUi(t);
      expect(camera.starts, 2);
      await t.ensureVisible(find.text('Cancelar'));
      await settleUi(t);
      await t.tap(find.text('Cancelar'));
      await settleUi(t);
      expect(await db.select(db.redemptions).get(), isEmpty);
    },
  );
  for (final entry in {
    'https://invalid.test': 'Código no reconocido.',
    '999999999999': 'Cupón no registrado en esta base.',
    '000000000001': 'Este cupón es una muestra sin valor.',
  }.entries) {
    uiTest('rejects ${entry.value} without canje', (t) async {
      await review(t, value: entry.key);
      expect(find.text(entry.value), findsOneWidget);
      expect(find.byKey(const Key('confirm_redemption')), findsNothing);
      expect(await db.select(db.redemptions).get(), isEmpty);
    });
  }
  uiTest('expired and not-yet-valid results are distinct', (t) async {
    await review(t, clock: () => DateTime.utc(2027, 1, 2));
    expect(find.text('Cupón vencido.'), findsOneWidget);
    await t.pumpWidget(const SizedBox());
    await t.pump();
    await review(t, clock: () => DateTime.utc(2026, 11, 1));
    expect(find.text('Cupón aún no vigente.'), findsOneWidget);
    expect(await db.select(db.redemptions).get(), isEmpty);
  });
  uiTest('double submit and back are blocked until persistence completes', (
    t,
  ) async {
    final controlled = ControlledRedemption(services, db)..wait = true;
    await review(t, commands: controlled);
    await t.tap(find.byKey(const Key('confirm_redemption')));
    await t.pump();
    expect(find.text('Registrando canje…'), findsOneWidget);
    await t.tap(find.byKey(const Key('confirm_redemption')));
    await t.pump();
    await t.binding.handlePopRoute();
    await t.pump();
    expect(find.byType(CouponReviewPage), findsOneWidget);
    expect(controlled.calls, 1);
    expect(await db.select(db.redemptions).get(), isEmpty);
    controlled.gate.complete();
    await settleUi(t);
    expect(find.byType(CouponReviewPage), findsNothing);
    expect(await db.select(db.redemptions).get(), hasLength(1));
  });
  uiTest('lost response retains attempt and retry returns original success', (
    t,
  ) async {
    final controlled = ControlledRedemption(services, db)..loseResponse = true;
    await review(t, commands: controlled);
    await tapKey(t, 'confirm_redemption');
    expect(find.text('Reintentar canje'), findsOneWidget);
    expect(find.byType(CouponReviewPage), findsOneWidget);
    expect(await db.select(db.redemptions).get(), hasLength(1));
    await tapKey(t, 'confirm_redemption');
    expect(find.byType(CouponReviewPage), findsNothing);
    expect(await db.select(db.redemptions).get(), hasLength(1));
  });
  uiTest('expiration after lookup rejects confirmation', (t) async {
    var now = couponTestTime;
    final commands = RedemptionCommandService(
      events: services.couponCommands!.events,
      projection: DriftRedemptionProjectionStore(db),
      context: services.commands.context,
      clock: () => now,
    );
    await review(t, commands: commands, clock: () => now);
    now = DateTime.utc(2027, 1, 2);
    await tapKey(t, 'confirm_redemption');
    expect(find.text('Cupón vencido.'), findsOneWidget);
    expect(await db.select(db.redemptions).get(), isEmpty);
    expect((await services.redemptions!.findByCode(code))!.id, id);
  });
}
