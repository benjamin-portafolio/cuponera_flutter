import 'dart:io';
import 'package:cuponera/app_services.dart';
import 'package:cuponera/data/local/drift/app_database.dart';
import 'package:drift_flutter/drift_flutter.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:integration_test/integration_test.dart';
import '../test/support/ui_helpers.dart';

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
      await navigate(tester, services);
      await tapKey(tester, 'add_distributor');
      await enter(tester, 'name', 'Distribuidor ficticio integración');
      await enter(tester, 'phone', '001234');
      await tapKey(tester, 'save');
      final original = (await services.distributors.watchActive().first).single;
      final deviceId = services.commands.context.deviceId;
      await tester.pumpWidget(const SizedBox());
      await tester.pump();
      await db.close();
      db = open();
      services = await AppServices.open(db);
      expect(services.commands.context.deviceId, deviceId);
      expect(
        (await services.distributors.watchActive().first).single.id,
        original.id,
      );
      await navigate(tester, services);
      await tapKey(tester, 'distributor_${original.id}');
      await enter(tester, 'name', 'Distribuidor ficticio editado');
      await enter(tester, 'phone', '');
      await tapKey(tester, 'save');
      expect(
        (await services.distributors.watchActive().first).single.fields.phone,
        isNull,
      );
      await tapKey(tester, 'delete_${original.id}');
      await tapKey(tester, 'cancel_delete');
      expect(await services.distributors.watchActive().first, hasLength(1));
      await tapKey(tester, 'delete_${original.id}');
      await tapKey(tester, 'confirm_delete');
      expect(find.byKey(const Key('list_empty')), findsOneWidget);
      expect(await services.distributors.watchActive().first, isEmpty);
      final row = await db.select(db.distributors).getSingle();
      expect(row.active, isFalse);
      expect(row.id, original.id);
      expect(await db.select(db.events).get(), hasLength(3));
    } finally {
      await tester.pumpWidget(const SizedBox());
      await tester.pump();
      await db.close();
      await directory.delete(recursive: true);
    }
  });
}
