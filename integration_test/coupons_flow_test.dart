import 'dart:io';
import 'package:cuponera/app_services.dart';
import 'package:cuponera/data/local/drift/app_database.dart';
import 'package:cuponera/presentation/coupon_configuration/coupon_configuration_page.dart';
import 'package:cuponera/presentation/coupon_configuration/coupon_pdf_page.dart';
import 'package:drift_flutter/drift_flutter.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:integration_test/integration_test.dart';
import 'package:printing/printing.dart';
import '../test/support/coupon_fixtures.dart';
import '../test/support/ui_helpers.dart';

void main() {
  IntegrationTestWidgetsFlutterBinding.ensureInitialized();
  testWidgets(
    'iOS: Taquería cuatro por Carta, preview nativa, emitir y reabrir sin duplicación',
    (tester) async {
      final directory = await Directory.systemTemp.createTemp(
        'cuponera_coupons_integration_',
      );
      final path = '${directory.path}/synthetic.sqlite';
      AppDatabase open() => AppDatabase(
        driftDatabase(
          name: 'coupons_integration',
          native: DriftNativeOptions(databasePath: () async => path),
        ),
      );
      var db = open();
      try {
        var s = await AppServices.open(db);
        await seedCouponCatalogs(s);
        await tester.pumpWidget(
          MaterialApp(
            home: Scaffold(
              appBar: AppBar(title: const Text('Prueba sintética')),
              body: CouponConfigurationPage(services: s),
            ),
          ),
        );
        await settleUi(tester);
        await enter(tester, 'issuance_name', 'Emisión ficticia integración');
        await enter(tester, 'issuance_end', '31/12/2026');
        await tapKey(tester, 'select_promotion_p1');
        await tapKey(tester, 'select_all_distributors');
        await enter(tester, 'default_quantity_p1', '7');
        await tapKey(tester, 'apply_default_quantities');
        await tapKey(tester, 'select_distributor_d2');
        await tapKey(tester, 'preview_coupons');
        expect(find.byType(CouponPdfPage), findsOneWidget);
        expect(await db.select(db.coupons).get(), isEmpty);
        await tester.pageBack();
        await settleUi(tester);
        await tapKey(tester, 'issue_coupons');
        await tapKey(tester, 'confirm_issue');
        expect(find.byType(CouponPdfPage), findsOneWidget);
        final issuance = (await s.coupons!.watchIssuances().first).single;
        expect(issuance.template, 'coupon-taqueria-folded-v2');
        expect(
          issuance.batches.single.business!.fields.name,
          'Negocio ficticio',
        );
        expect(
          issuance.batches.single.business!.fields.address,
          'Dirección ficticia del negocio',
        );
        expect(
          issuance.batches.single.promotions.single.coupons.map((c) => c.code),
          everyElement(matches(RegExp(r'^[1-9][0-9]{11}$'))),
        );
        final bytes = await s.couponPdf!.generate(issuance);
        // Native PDF rasterizer, without printer/share UI or any physical canje.
        final pages = await Printing.raster(bytes, dpi: 100).toList();
        expect(pages, hasLength(2));
        expect(pages.first.width, greaterThan(0));
        expect(await db.select(db.coupons).get(), hasLength(7));
        final before = issuance.toJson();
        await tester.pumpWidget(const SizedBox());
        await tester.pump();
        await db.close();
        db = open();
        s = await AppServices.open(db);
        final loaded = await s.coupons!.load(issuance.id);
        expect(loaded.toJson(), before);
        await s.couponPdf!.generate(loaded);
        expect(await db.select(db.coupons).get(), hasLength(7));
        expect(await db.select(db.events).get(), hasLength(6));
        expect(
          (await db.select(db.couponBatches).get()).single.status,
          'prepared',
        );
      } finally {
        await tester.pumpWidget(const SizedBox());
        await tester.pump();
        await db.close();
        await directory.delete(recursive: true);
      }
    },
  );
}
