import 'package:cuponera/app_services.dart';
import 'package:cuponera/data/local/drift/app_database.dart';
import 'package:drift_dev/api/migrations_native.dart';
import 'package:flutter_test/flutter_test.dart';
import 'generated/schema.dart';

void main() {
  for (final invalid in [false, true]) {
    test(
      invalid
          ? 'v3→v7 con fallo revierte las cuatro tablas nuevas y conserva user_version'
          : 'v3→v7 conserva instalación, historia y todos los catálogos',
      () async {
        final verifier = SchemaVerifier(GeneratedHelper());
        final old = await verifier.schemaAt(3);
        final raw = old.rawDatabase;
        raw.execute(
          "INSERT INTO local_installations VALUES ('local','device','local:device',1)",
        );
        for (var n = 1; n <= 2; n++) {
          raw.execute(
            "INSERT INTO events VALUES (?, 'campaign', ?, 'campaign_created', 2, '{}', ?, 'local:device', ?, 1, 0, 'applied', 'not_required')",
            ['p$n', 'p$n', invalid && n == 2 ? 'missing' : 'device', n],
          );
          raw.execute(
            "INSERT INTO benefits VALUES (?, ?, '', ?, ?, 1, 1, ?, ?)",
            ['b$n', 'Beneficio ficticio $n', n == 1 ? 1 : 0, n, 'p$n', 'p$n'],
          );
          raw.execute(
            "INSERT INTO campaigns VALUES (?, ?, ?, '', ?, ?, 1, 1, ?, ?)",
            [
              'p$n',
              'b$n',
              'Promoción ficticia $n',
              n == 1 ? 1 : 0,
              n,
              'p$n',
              'p$n',
            ],
          );
        }
        raw.execute(
          "INSERT INTO events VALUES ('d1','distributor','d1','distributor_created',1,'{}','device','local:device',3,1,0,'applied','not_required')",
        );
        raw.execute(
          "INSERT INTO distributors VALUES ('d1','Distribuidor ficticio',NULL,NULL,NULL,NULL,1,1,1,1,'d1','d1')",
        );
        final before = {
          for (final table in [
            'local_installations',
            'events',
            'benefits',
            'campaigns',
            'distributors',
          ])
            table: raw
                .select('SELECT * FROM $table')
                .map((r) => Map<String, Object?>.from(r))
                .toList(),
        };
        final db = AppDatabase(old.newConnection());
        try {
          if (invalid) {
            await expectLater(AppServices.open(db), throwsStateError);
            expect(raw.userVersion, 3);
            expect(
              raw.select(
                "SELECT name FROM sqlite_master WHERE name IN ('coupon_batches','coupon_batch_promotions','coupons')",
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
            expect(s.commands.context.deviceId, 'device');
            expect(await db.select(db.coupons).get(), isEmpty);
            expect(
              await db.customSelect('PRAGMA foreign_key_check').get(),
              isEmpty,
            );
          }
          for (final e in before.entries) {
            expect(
              raw
                  .select('SELECT * FROM ${e.key}')
                  .map((r) => Map<String, Object?>.from(r))
                  .toList(),
              e.value,
            );
          }
        } finally {
          await db.close();
          old.close();
        }
      },
    );
  }
}
