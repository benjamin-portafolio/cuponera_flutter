import 'dart:convert';
import 'package:cuponera/app_services.dart';
import 'package:cuponera/application/commands/distributors/distributor_commands.dart';
import 'package:cuponera/application/commands/promotions/promotion_commands.dart';
import 'package:cuponera/data/local/drift/app_database.dart';
import 'package:cuponera/domain/distributors/distributor.dart' as distributors;
import 'package:cuponera/domain/promotions/promotion.dart';
import 'package:drift_dev/api/migrations_native.dart';
import 'package:drift/native.dart';
import 'package:flutter_test/flutter_test.dart';
import 'generated/schema.dart';

void main() {
  test(
    'migración v1 → v7 validada contra esquema Drift conserva cada fila previa',
    () async {
      final verifier = SchemaVerifier(GeneratedHelper());
      final old = await verifier.schemaAt(1);
      final raw = old.rawDatabase;
      final time = DateTime.utc(2026, 12, 1).millisecondsSinceEpoch;
      final payload = jsonEncode({
        'name': 'Distribuidor ficticio',
        'address': null,
        'phone': '001',
        'contact_name': null,
        'notes': null,
      });
      raw.execute(
        "INSERT INTO local_installations VALUES ('local', 'device-preserved', 'local:device-preserved', ?)",
        [time],
      );
      raw.execute(
        "INSERT INTO events VALUES ('old-event', 'distributor', 'd1', 'distributor_created', 1, ?, 'device-preserved', 'local:device-preserved', 1, ?, 0, 'applied', 'not_required')",
        [payload, time],
      );
      raw.execute(
        "INSERT INTO distributors VALUES ('d1', 'Distribuidor ficticio', NULL, '001', NULL, NULL, 1, 1, ?, ?, 'old-event', 'old-event')",
        [time, time],
      );
      final before = {
        for (final table in ['local_installations', 'events', 'distributors'])
          table: raw
              .select('SELECT * FROM $table')
              .map((row) => Map<String, Object?>.from(row))
              .toList(),
      };
      final db = AppDatabase(old.newConnection());
      try {
        await verifier.migrateAndValidate(
          db,
          db.schemaVersion,
          options: const ValidationOptions(validateDropped: true),
        );
        final services = await AppServices.open(db);
        for (final table in before.keys) {
          expect(
            (await db.customSelect('SELECT * FROM $table').get())
                .map((r) => r.data)
                .toList(),
            before[table],
            reason: 'Conservar $table sin modificación',
          );
        }
        expect(services.commands.context.deviceId, 'device-preserved');
        expect(await db.select(db.campaigns).get(), isEmpty);
        expect(await db.select(db.benefits).get(), isEmpty);
        final distributor =
            (await services.distributors.watchActive().first).single;
        await services.commands.execute(
          UpdateDistributorCommand(
            operationId: 'edit-old',
            occurredAt: DateTime.utc(2026, 12, 2),
            base: distributor,
            fields: distributors.DistributorFields(
              name: 'Editado después de migrar',
            ),
          ),
        );
        await services.promotionCommands.execute(
          CreatePromotionCommand(
            operationId: 'new-promotion',
            occurredAt: DateTime.utc(2026, 12, 2),
            promotionId: 'p1',
            benefitId: 'b1',
            fields: PromotionFields(
              name: 'Promoción ficticia',
              benefitName: 'Beneficio ficticio',
            ),
          ),
        );
        expect(
          (await services.distributors.watchActive().first).single.version,
          2,
        );
        expect(await services.promotions.watchActive().first, hasLength(1));
        expect((await db.select(db.events).get()).map((e) => e.localSequence), [
          1,
          2,
          3,
        ]);
        expect(
          await db.customSelect('PRAGMA foreign_key_check').get(),
          isEmpty,
        );
        expect(
          (await db.customSelect('PRAGMA foreign_keys').getSingle()).read<int>(
            'foreign_keys',
          ),
          1,
        );
        expect(
          (await db.customSelect('PRAGMA user_version').getSingle()).read<int>(
            'user_version',
          ),
          db.schemaVersion,
        );
      } finally {
        await db.close();
        old.close();
      }
    },
  );
  test(
    'v1 con tabla inesperada se rechaza sin aceptar una campaigns ajena',
    () async {
      final old = await SchemaVerifier(GeneratedHelper()).schemaAt(1);
      final raw = old.rawDatabase;
      raw.execute(
        "INSERT INTO local_installations VALUES ('local', 'preserved', 'local:preserved', 1)",
      );
      raw.execute('CREATE TABLE campaigns (legacy TEXT)');
      raw.execute("INSERT INTO campaigns VALUES ('conservar')");
      final db = AppDatabase(old.newConnection());
      try {
        await expectLater(AppServices.open(db), throwsStateError);
        expect(raw.userVersion, 1);
        expect(
          raw.select("SELECT name FROM sqlite_master WHERE name='benefits'"),
          isEmpty,
        );
        expect(
          raw.select('SELECT * FROM campaigns').single['legacy'],
          'conservar',
        );
        expect(
          raw
              .select('SELECT device_id FROM local_installations')
              .single['device_id'],
          'preserved',
        );
      } finally {
        await db.close();
        old.close();
      }
    },
  );
  test(
    'migración fallida revierte ambas tablas y conserva versión/datos previos',
    () async {
      final old = await SchemaVerifier(GeneratedHelper()).schemaAt(1);
      final raw = old.rawDatabase;
      raw.execute(
        "INSERT INTO local_installations VALUES ('local', 'preserved', 'local:preserved', 1)",
      );
      // Inject a legacy FK violation detected after both CREATE TABLE statements.
      raw.execute(
        "INSERT INTO events VALUES ('invalid', 'distributor', 'd1', 'distributor_created', 1, '{}', 'missing-device', 'local:missing-device', 1, 1, 0, 'applied', 'not_required')",
      );
      final db = AppDatabase(old.newConnection());
      try {
        await expectLater(AppServices.open(db), throwsStateError);
        expect(raw.userVersion, 1);
        expect(
          raw.select("SELECT name FROM sqlite_master WHERE name='benefits'"),
          isEmpty,
        );
        expect(
          raw.select("SELECT name FROM sqlite_master WHERE name='campaigns'"),
          isEmpty,
        );
        expect(
          raw.select('SELECT event_id FROM events').single['event_id'],
          'invalid',
        );
        expect(
          raw
              .select('SELECT device_id FROM local_installations')
              .single['device_id'],
          'preserved',
        );
      } finally {
        await db.close();
        old.close();
      }
    },
  );
  test(
    'esquema v7 recién creado coincide con contrato y solo contiene diez tablas',
    () async {
      final db = AppDatabase(NativeDatabase.memory());
      try {
        await AppServices.open(db);
        await db.validateDatabaseSchema(
          options: const ValidationOptions(validateDropped: true),
        );
        final names = await db
            .customSelect(
              "SELECT name FROM sqlite_master WHERE type='table' AND name NOT LIKE 'sqlite_%' ORDER BY name",
            )
            .get();
        expect(names.map((r) => r.read<String>('name')), [
          'benefits',
          'business_profile',
          'campaigns',
          'coupon_batch_promotions',
          'coupon_batches',
          'coupons',
          'distributors',
          'events',
          'local_installations',
          'redemptions',
        ]);
      } finally {
        await db.close();
      }
    },
  );
}
