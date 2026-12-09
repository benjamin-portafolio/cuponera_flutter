import 'dart:io';
import 'package:cuponera/app_services.dart';
import 'package:cuponera/data/local/drift/app_database.dart';
import 'package:cuponera/main.dart';
import 'package:drift_flutter/drift_flutter.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:integration_test/integration_test.dart';
import '../test/support/ui_helpers.dart';

void main() {
  IntegrationTestWidgetsFlutterBinding.ensureInitialized();
  testWidgets('perfil del negocio: menú, alta, reapertura SQLite y edición', (
    tester,
  ) async {
    final dir = await Directory.systemTemp.createTemp(
      'cuponera_business_integration_',
    );
    AppDatabase openDb() => AppDatabase(
      driftDatabase(
        name: 'business_test',
        native: DriftNativeOptions(
          databasePath: () async => '${dir.path}/test.sqlite',
        ),
      ),
    );
    var db = openDb();
    Future<void> navigate(AppServices services) async {
      await tester.pumpWidget(CuponeraApp(services: services));
      await settleUi(tester);
      await tester.tap(find.byTooltip('Open navigation menu'));
      await settleUi(tester);
      await tapKey(tester, 'nav_business');
    }

    try {
      var services = await AppServices.open(db);
      await navigate(services);
      await enter(tester, 'business_name', 'Negocio ficticio integración');
      await enter(tester, 'business_description', 'Descripción ficticia');
      await enter(tester, 'business_address', 'Dirección ficticia');
      await enter(tester, 'business_hours', 'Lun–sáb 9–18');
      await enter(tester, 'business_phone', '+52 001');
      const short = 'https://maps.app.goo.gl/PBUh4ecAFepLdvao9';
      const full =
          'https://www.google.com/maps/search/?api=1&query=19.4326%2C-99.1332';
      await enter(tester, 'business_google_maps_url', short);
      await tapKey(tester, 'business_save');
      expect(find.text('Datos del negocio guardados.'), findsOneWidget);
      final original = (await services.businessProfile.watch().first)!;
      final device = services.commands.context.deviceId;
      await tester.pumpWidget(const SizedBox());
      await tester.pump();
      await db.close();
      db = openDb();
      services = await AppServices.open(db);
      expect(services.commands.context.deviceId, device);
      expect(
        (await services.businessProfile.watch().first)!.sameRevision(original),
        isTrue,
      );
      await navigate(services);
      expect(
        tester
            .widget<TextFormField>(find.byKey(const Key('business_name')))
            .controller!
            .text,
        'Negocio ficticio integración',
      );
      expect(
        tester
            .widget<TextFormField>(
              find.byKey(const Key('business_google_maps_url')),
            )
            .controller!
            .text,
        short,
      );
      await enter(tester, 'business_google_maps_url', full);
      await enter(tester, 'business_name', 'Negocio ficticio editado');
      await enter(tester, 'business_phone', '');
      await tapKey(tester, 'business_save');
      final saved = (await services.businessProfile.watch().first)!;
      expect(saved.version, 2);
      expect(saved.fields.googleMapsUrl, full);
      expect(saved.fields.phone, isNull);
      expect(saved.fields.description, 'Descripción ficticia');
      expect(saved.fields.address, 'Dirección ficticia');
      expect(saved.fields.openingHours, 'Lun–sáb 9–18');
      expect(await db.select(db.events).get(), hasLength(2));
      await tester.pumpWidget(const SizedBox());
      await tester.pump();
      await db.close();
      db = openDb();
      services = await AppServices.open(db);
      await navigate(services);
      expect(
        tester
            .widget<TextFormField>(
              find.byKey(const Key('business_google_maps_url')),
            )
            .controller!
            .text,
        full,
      );
      await enter(tester, 'business_google_maps_url', '');
      await tapKey(tester, 'business_save');
      expect(
        (await services.businessProfile.watch().first)!.fields.googleMapsUrl,
        isNull,
      );
      expect(tester.takeException(), isNull);
    } finally {
      await tester.pumpWidget(const SizedBox());
      await tester.pump();
      await db.close();
      await dir.delete(recursive: true);
    }
  });
}
