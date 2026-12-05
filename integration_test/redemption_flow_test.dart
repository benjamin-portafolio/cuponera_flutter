import 'dart:io';
import 'package:cuponera/app_services.dart';
import 'package:cuponera/data/local/drift/app_database.dart';
import 'package:cuponera/main.dart';
import 'package:cuponera/domain/redemption/coupon_redemption.dart';
import 'package:drift_flutter/drift_flutter.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:integration_test/integration_test.dart';
import '../test/support/coupon_fixtures.dart';
import '../test/support/ui_helpers.dart';

void main() {
  IntegrationTestWidgetsFlutterBinding.ensureInitialized();
  testWidgets(
    'iOS: Inicio, consulta manual, cancelación, canje y reapertura SQLite',
    (tester) async {
      final directory = await Directory.systemTemp.createTemp(
        'cuponera_redemption_integration_',
      );
      final path = '${directory.path}/synthetic.sqlite';
      AppDatabase open() => AppDatabase(
        driftDatabase(
          name: 'redemption_integration',
          native: DriftNativeOptions(databasePath: () async => path),
        ),
      );
      var db = open();
      try {
        var s = await AppServices.open(db);
        final issue = prepareCouponTest(await seedCouponCatalogs(s));
        await s.couponCommands!.execute(issue);
        final code =
            issue.issuance.batches.first.promotions.first.coupons.first.code;
        Future<void> lookup() async {
          await tapKey(tester, 'enter_coupon_code');
          await enter(tester, 'manual_coupon_code', code);
          await tapKey(tester, 'lookup_manual_coupon');
        }

        await tester.pumpWidget(CuponeraApp(services: s));
        await settleUi(tester);
        expect(find.byKey(const Key('scan_coupon')), findsOneWidget);
        await lookup();
        expect(find.text('Beneficio de prueba 1'), findsOneWidget);
        await tester.ensureVisible(find.text('Cancelar'));
        await settleUi(tester);
        await tester.tap(find.text('Cancelar'));
        await settleUi(tester);
        expect(await db.select(db.redemptions).get(), isEmpty);
        await lookup();
        await tapKey(tester, 'confirm_redemption');
        expect(find.text('Cupón canjeado correctamente'), findsOneWidget);
        expect(await db.select(db.redemptions).get(), hasLength(1));
        await tester.pumpWidget(const SizedBox());
        await tester.pump();
        await db.close();
        db = open();
        s = await AppServices.open(db);
        final found = (await s.redemptions!.findByCode(code))!;
        expect(
          () => found.validate(DateTime.now()),
          throwsA(isA<CouponRejected>()),
        );
        await tester.pumpWidget(CuponeraApp(services: s));
        await settleUi(tester);
        await lookup();
        expect(find.text('Cupón ya canjeado.'), findsOneWidget);
        expect(find.textContaining('Canje registrado:'), findsOneWidget);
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
