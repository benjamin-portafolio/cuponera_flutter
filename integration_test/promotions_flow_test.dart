import 'dart:io';
import 'package:cuponera/app_services.dart';
import 'package:cuponera/data/local/drift/app_database.dart';
import 'package:drift_flutter/drift_flutter.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:integration_test/integration_test.dart';
import '../test/support/ui_helpers.dart';
import 'package:cuponera/main.dart';

void main() {
  IntegrationTestWidgetsFlutterBinding.ensureInitialized();
  testWidgets('SQLite nativa: alta por UI, reapertura, edición y baja', (
    tester,
  ) async {
    // Disposable test database, separate from cuponera.sqlite.
    final directory = await Directory.systemTemp.createTemp(
      'cuponera_integration_',
    );
    final filePath = '${directory.path}/test.sqlite';
    AppDatabase open() => AppDatabase(
      driftDatabase(
        name: 'cuponera_integration',
        native: DriftNativeOptions(databasePath: () async => filePath),
      ),
    );
    var db = open();
    try {
      var services = await AppServices.open(db);
      await tester.pumpWidget(CuponeraApp(services: services));
      await settleUi(tester);
      await tester.tap(find.byTooltip('Open navigation menu'));
      await settleUi(tester);
      await tapKey(tester, 'nav_promotions');
      await tapKey(tester, 'add_promotion');
      await enter(tester, 'name', 'Promoción ficticio integración');
      await enter(tester, 'benefit', 'Producto ficticio');
      await enter(tester, 'description', 'Descripción completa ficticia');

      await tapKey(tester, 'save');
      final original = (await services.promotions.watchActive().first).single;
      final deviceId = services.promotionCommands.context.deviceId;
      await tester.pumpWidget(const SizedBox());
      await tester.pump();
      await db.close();
      db = open();
      services = await AppServices.open(db);
      expect(services.promotionCommands.context.deviceId, deviceId);
      expect(
        (await services.promotions.watchActive().first).single.id,
        original.id,
      );
      await tester.pumpWidget(CuponeraApp(services: services));
      await settleUi(tester);
      await tester.tap(find.byTooltip('Open navigation menu'));
      await settleUi(tester);
      await tapKey(tester, 'nav_promotions');
      await tapKey(tester, 'promotion_${original.id}');
      await enter(tester, 'name', 'Promoción ficticio editado');
      await enter(tester, 'description', '');
      await tapKey(tester, 'save');
      expect(
        (await services.promotions.watchActive().first)
            .single
            .fields
            .benefitDescription,
        '',
      );
      await tapKey(tester, 'delete_${original.id}');
      await tapKey(tester, 'cancel_delete');
      expect(await services.promotions.watchActive().first, hasLength(1));
      await tapKey(tester, 'delete_${original.id}');
      await tapKey(tester, 'confirm_delete');
      expect(find.byKey(const Key('list_empty')), findsOneWidget);
      expect(await services.promotions.watchActive().first, isEmpty);
      final row = await db.select(db.campaigns).getSingle();
      expect(row.active, isFalse);
      expect(row.campaignId, original.id);
      expect(await db.select(db.events).get(), hasLength(3));
      expect((await db.select(db.benefits).getSingle()).active, isFalse);
      await tester.pumpWidget(const SizedBox());
      await tester.pump();
      await db.close();
      db = open();
      services = await AppServices.open(db);
      expect(await services.promotions.watchActive().first, isEmpty);
      expect(
        (await db.select(db.campaigns).getSingle()).campaignId,
        original.id,
      );
      expect(await db.select(db.events).get(), hasLength(3));
    } finally {
      await tester.pumpWidget(const SizedBox());
      await tester.pump();
      await db.close();
      await directory.delete(recursive: true);
    }
  });
}
