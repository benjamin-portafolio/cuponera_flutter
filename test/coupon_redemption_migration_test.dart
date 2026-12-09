import 'package:cuponera/app_services.dart';
import 'package:cuponera/data/local/drift/app_database.dart';
import 'package:drift/native.dart';
import 'package:drift_dev/api/migrations_native.dart';
import 'package:flutter_test/flutter_test.dart';
import 'generated/schema.dart';
import 'support/coupon_fixtures.dart';

void main() {
  for (final invalid in [false, true]) {
    test(
      invalid
          ? 'v6→v7 rollback preserves old constraints and all rows'
          : 'v6→v7 preserves all nine tables, immutable coupons and installation',
      () async {
        final source = AppDatabase(NativeDatabase.memory());
        final old = await SchemaVerifier(GeneratedHelper()).schemaAt(6);
        final raw = old.rawDatabase;
        final tables = [
          'local_installations',
          'events',
          'distributors',
          'benefits',
          'campaigns',
          'business_profile',
          'coupon_batches',
          'coupon_batch_promotions',
          'coupons',
        ];
        try {
          final s = await AppServices.open(source);
          await s.couponCommands!.execute(
            prepareCouponTest(await seedCouponCatalogs(s)),
          );
          for (final table in tables) {
            final columns = raw
                .select('PRAGMA table_info($table)')
                .map((r) => r['name'] as String)
                .toList();
            for (final row
                in await source.customSelect('SELECT * FROM $table').get()) {
              raw.execute(
                'INSERT INTO $table (${columns.join(',')}) VALUES (${List.filled(columns.length, '?').join(',')})',
                [for (final c in columns) row.data[c]],
              );
            }
          }
          if (invalid) {
            raw.execute(
              "UPDATE coupons SET batch_promotion_id = 'missing-' || batch_promotion_id",
            );
          }
          final before = {
            for (final t in tables)
              t: raw
                  .select('SELECT * FROM $t')
                  .map((r) => Map<String, Object?>.from(r))
                  .toList(),
          };
          raw.execute('PRAGMA foreign_keys=ON');
          await source.close();
          final db = AppDatabase(old.newConnection());
          try {
            if (invalid) {
              await expectLater(AppServices.open(db), throwsStateError);
              expect(raw.userVersion, 6);
              expect(
                raw.select(
                  "SELECT name FROM sqlite_master WHERE name='redemptions'",
                ),
                isEmpty,
              );
            } else {
              await SchemaVerifier(GeneratedHelper()).migrateAndValidate(
                db,
                db.schemaVersion,
                options: const ValidationOptions(validateDropped: true),
              );
              expect(await db.select(db.redemptions).get(), isEmpty);
              final services = await AppServices.open(db);
              expect(
                (await services.coupons!.watchIssuances().first).single.total,
                5,
              );
              expect(
                await db.customSelect('PRAGMA foreign_key_check').get(),
                isEmpty,
              );
            }
            for (final table in tables) {
              expect(
                raw
                    .select(
                      'SELECT ${before[table]!.first.keys.join(',')} FROM $table',
                    )
                    .map((r) => Map<String, Object?>.from(r))
                    .toList(),
                before[table],
                reason: table,
              );
            }
          } finally {
            await db.close();
          }
        } finally {
          await source.close();
          old.close();
        }
      },
    );
  }
}
