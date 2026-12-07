import 'dart:io';
import 'package:cuponera/app_services.dart';
import 'package:cuponera/data/local/drift/app_database.dart';
import 'package:cuponera/main.dart';
import 'package:drift_flutter/drift_flutter.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:integration_test/integration_test.dart';
import '../test/support/coupon_fixtures.dart';
import '../test/support/ui_helpers.dart';

void main() {
  final binding = IntegrationTestWidgetsFlutterBinding.ensureInitialized();
  testWidgets(
    'iOS: consulta, detalle sin consumo, canje y consulta tras reapertura',
    (tester) async {
      final directory = await Directory.systemTemp.createTemp(
        'cuponera_browser_integration_',
      );
      final path = '${directory.path}/synthetic.sqlite';
      AppDatabase open() => AppDatabase(
        driftDatabase(
          name: 'browser_integration',
          native: DriftNativeOptions(databasePath: () async => path),
        ),
      );
      var db = open();
      try {
        var services = await AppServices.open(db);
        final command = prepareCouponTest(await seedCouponCatalogs(services));
        await services.couponCommands!.execute(command);
        final c = command.issuance.batches.first.promotions.first.coupons.first;
        Future<void> navigateTo(String key) async {
          await tester.tap(find.byTooltip('Open navigation menu'));
          await settleUi(tester);
          await tapKey(tester, key);
        }

        Future<void> browse() async {
          await navigateTo('nav_coupons');
          await enter(tester, 'coupon_search', c.folio);
          await tester.pump(const Duration(milliseconds: 400));
          await settleUi(tester);
        }

        await tester.pumpWidget(CuponeraApp(services: services));
        await settleUi(tester);
        await browse();
        expect(find.text('1 cupón · Orden: folio'), findsOneWidget);
        if (const bool.fromEnvironment('CAPTURE_COUPON_BROWSER')) {
          FocusManager.instance.primaryFocus?.unfocus();
          await settleUi(tester);
          final image = await binding.takeScreenshot('cupones-consulta');
          await File(
            '${Directory.systemTemp.path}/cuponera-browser-list.png',
          ).writeAsBytes(image);
        }
        await tapKey(tester, 'coupon_${c.id}');
        expect(find.text('Beneficio de prueba 1'), findsOneWidget);
        expect(await db.select(db.redemptions).get(), isEmpty);
        await tester.pageBack();
        await settleUi(tester);
        await navigateTo('nav_home');
        await tapKey(tester, 'enter_coupon_code');
        await enter(tester, 'manual_coupon_code', c.code);
        await tapKey(tester, 'lookup_manual_coupon');
        await tapKey(tester, 'confirm_redemption');
        await browse();
        await tapKey(tester, 'coupon_status_redeemed');
        expect(find.text('1 cupón · Orden: folio'), findsOneWidget);
        await tapKey(tester, 'coupon_${c.id}');
        await tester.ensureVisible(find.text('Canje confirmado'));
        expect(find.text('Canje confirmado'), findsOneWidget);
        await tester.pumpWidget(const SizedBox());
        await tester.pump();
        await db.close();
        db = open();
        services = await AppServices.open(db);
        await tester.pumpWidget(CuponeraApp(services: services));
        await settleUi(tester);
        await browse();
        expect(find.text('Canjeado'), findsOneWidget);
        expect(await db.select(db.redemptions).get(), hasLength(1));
      } finally {
        await tester.pumpWidget(const SizedBox());
        await tester.pump();
        await db.close();
        await directory.delete(recursive: true);
      }
    },
  );
}
