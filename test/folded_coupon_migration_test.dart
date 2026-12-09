import 'package:cuponera/app_services.dart';
import 'package:cuponera/application/commands/redemption/redemption_commands.dart';
import 'package:cuponera/application/commands/redemption/redemption_command_service.dart';
import 'package:cuponera/data/local/drift/app_database.dart';
import 'package:cuponera/domain/coupons/issuance.dart';
import 'package:cuponera/data/local/drift/drift_redemption_projection_store.dart';
import 'package:drift/native.dart';
import 'package:drift_dev/api/migrations_native.dart';
import 'package:flutter_test/flutter_test.dart';
import 'generated/schema.dart';
import 'support/coupon_fixtures.dart';

void main() {
  for (final from in [7, 8, 9]) {
    for (final invalid in [false, true]) {
      test(
        invalid
            ? 'v$from→v10 rolls back constraints and rows on invalid FK'
            : 'v$from→v10 preserves ten tables including redeemed coupons and immutable historical issuance',
        () async {
          final source = AppDatabase(NativeDatabase.memory());
          final old = await SchemaVerifier(GeneratedHelper()).schemaAt(from);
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
            'redemptions',
          ];
          try {
            final s = await AppServices.open(source);
            final command = prepareCouponTest(
              await seedCouponCatalogs(
                s,
                template: from == 8
                    ? CouponIssuance.taqueriaLegacyTemplate
                    : CouponIssuance.commercialTemplate,
              ),
            );
            await s.couponCommands!.execute(command);
            final c =
                command.issuance.batches.first.promotions.first.coupons.first;
            await RedemptionCommandService(
              events: s.couponCommands!.events,
              projection: DriftRedemptionProjectionStore(source),
              context: s.commands.context,
              clock: () => couponTestTime,
            ).redeem(
              RedeemCouponCommand(
                operationId: 'migrated-redemption',
                couponId: c.id,
                occurredAt: couponTestTime,
              ),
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
                  [for (final column in columns) row.data[column]],
                );
              }
            }
            if (invalid) {
              raw.execute(
                "UPDATE redemptions SET coupon_id = 'missing-' || coupon_id",
              );
            }
            final before = {
              for (final t in tables)
                t: raw
                    .select('SELECT * FROM $t')
                    .map((r) => Map<String, Object?>.from(r))
                    .toList(),
            };
            final oldSql = raw
                .select(
                  "SELECT sql FROM sqlite_master WHERE name='coupon_batches'",
                )
                .single['sql'];
            raw.execute('PRAGMA foreign_keys=ON');
            await source.close();
            final current = AppDatabase(old.newConnection());
            try {
              if (invalid) {
                await expectLater(AppServices.open(current), throwsStateError);
                expect(raw.userVersion, from);
                expect(
                  raw
                      .select(
                        "SELECT sql FROM sqlite_master WHERE name='coupon_batches'",
                      )
                      .single['sql'],
                  oldSql,
                );
              } else {
                await SchemaVerifier(GeneratedHelper()).migrateAndValidate(
                  current,
                  current.schemaVersion,
                  options: const ValidationOptions(validateDropped: true),
                );
                final migrated = await AppServices.open(current);
                expect(
                  (await migrated.coupons!.load(command.issuance.id)).toJson(),
                  command.issuance.toJson(),
                );
                expect(
                  (await migrated.redemptions!.findByCode(c.code))!.redeemedAt,
                  couponTestTime,
                );
                await migrated.couponCommands!.execute(command);
                expect(
                  await current.customSelect('PRAGMA foreign_key_check').get(),
                  isEmpty,
                );
                expect(raw.userVersion, current.schemaVersion);
              }
              for (final t in tables) {
                expect(
                  raw
                      .select(
                        'SELECT ${before[t]!.first.keys.join(',')} FROM $t',
                      )
                      .map((r) => Map<String, Object?>.from(r))
                      .toList(),
                  before[t],
                  reason: t,
                );
              }
            } finally {
              await current.close();
            }
          } finally {
            await source.close();
            old.close();
          }
        },
      );
    }
  }
}
