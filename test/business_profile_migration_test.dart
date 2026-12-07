import 'package:cuponera/app_services.dart';
import 'package:cuponera/application/commands/business/save_business_profile_command.dart';
import 'package:cuponera/data/local/drift/app_database.dart';
import 'package:cuponera/domain/business/business_profile.dart' as domain;
import 'package:drift_dev/api/migrations_native.dart';
import 'package:flutter_test/flutter_test.dart';
import 'generated/schema.dart';

void main() {
  for (final invalid in [false, true]) {
    test(
      invalid
          ? 'v4→v7 revierte ante FK inválida sin alterar historia'
          : 'v4→v7 conserva exactamente las ocho tablas, incluyendo cupones emitidos',
      () async {
        final verifier = SchemaVerifier(GeneratedHelper());
        final old = await verifier.schemaAt(4);
        final raw = old.rawDatabase;
        raw.execute(
          "INSERT INTO local_installations VALUES ('local','device','local:device',1)",
        );
        for (var n = 1; n <= 3; n++) {
          raw.execute(
            "INSERT INTO events VALUES (?, 'coupon_issuance', ?, 'coupons_issued', 1, '{}', ?, 'local:device', ?, 1, 0, 'applied', 'not_required')",
            ['e$n', 'e$n', invalid && n == 3 ? 'missing' : 'device', n],
          );
        }
        raw.execute(
          "INSERT INTO distributors VALUES ('d','Distribuidor ficticio',NULL,NULL,NULL,NULL,1,1,1,1,'e1','e1')",
        );
        raw.execute(
          "INSERT INTO benefits VALUES ('b','Beneficio ficticio','',1,1,1,1,'e2','e2')",
        );
        raw.execute(
          "INSERT INTO campaigns VALUES ('p','b','Promoción ficticia','',1,1,1,1,'e2','e2')",
        );
        raw.execute(
          "INSERT INTO coupon_batches VALUES ('batch','e3',0,'Referencia ficticia','d','Distribuidor ficticio','e1',1,1,1,2,'02/12/2026','02/12/2026','America/Mexico_City','Vigencia ficticia','letter','coupon-v1','prepared')",
        );
        raw.execute(
          "INSERT INTO coupon_batch_promotions VALUES ('detail','batch',0,'p','b','e2','Promoción ficticia','Beneficio ficticio','','',1)",
        );
        raw.execute(
          "INSERT INTO coupons VALUES ('coupon','detail',0,'folio-ficticio','token-no-canjeable-de-prueba','available')",
        );
        final tables = [
          'local_installations',
          'events',
          'distributors',
          'benefits',
          'campaigns',
          'coupon_batches',
          'coupon_batch_promotions',
          'coupons',
        ];
        final before = {
          for (final t in tables)
            t: raw
                .select('SELECT * FROM $t')
                .map((r) => Map<String, Object?>.from(r))
                .toList(),
        };
        final db = AppDatabase(old.newConnection());
        try {
          if (invalid) {
            await expectLater(AppServices.open(db), throwsStateError);
            expect(raw.userVersion, 4);
            expect(
              raw.select(
                "SELECT name FROM sqlite_master WHERE name='business_profile'",
              ),
              isEmpty,
            );
          } else {
            await verifier.migrateAndValidate(
              db,
              db.schemaVersion,
              options: const ValidationOptions(validateDropped: true),
            );
            final s = await AppServices.open(db);
            expect(await s.businessProfile.watch().first, isNull);
            expect(s.commands.context.deviceId, 'device');
            expect(
              await db.customSelect('PRAGMA foreign_key_check').get(),
              isEmpty,
            );
          }
          for (final e in before.entries) {
            expect(
              raw
                  .select(
                    'SELECT ${before[e.key]!.isEmpty ? '*' : before[e.key]!.first.keys.join(',')} FROM ${e.key}',
                  )
                  .map((r) => Map<String, Object?>.from(r))
                  .toList(),
              e.value,
            );
          }
          if (!invalid) {
            final s = await AppServices.open(db);
            await s.businessCommands.execute(
              SaveBusinessProfileCommand(
                operationId: 'new',
                occurredAt: DateTime.utc(2026, 12, 2),
                base: null,
                fields: domain.BusinessFields(name: 'Negocio ficticio'),
              ),
            );
            expect(
              (await db.select(db.events).get()).map((e) => e.localSequence),
              [1, 2, 3, 4],
            );
            expect(await db.select(db.coupons).get(), hasLength(1));
          }
        } finally {
          await db.close();
          old.close();
        }
      },
    );
  }
}
