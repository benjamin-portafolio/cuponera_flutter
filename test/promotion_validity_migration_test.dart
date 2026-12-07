import 'dart:convert';
import 'package:cuponera/app_services.dart';
import 'package:cuponera/application/commands/promotions/promotion_commands.dart';
import 'package:cuponera/application/events/business_event.dart';
import 'package:cuponera/application/events/handlers/promotion_event_handler.dart';
import 'package:cuponera/data/local/drift/app_database.dart';
import 'package:cuponera/data/local/drift/drift_event_history.dart';
import 'package:cuponera/data/local/drift/drift_promotion_projection_store.dart';
import 'package:cuponera/domain/promotions/promotion.dart';
import 'package:drift_dev/api/migrations_native.dart';
import 'package:drift/native.dart';
import 'package:flutter_test/flutter_test.dart';
import 'generated/schema.dart';

final legacyFields = <String, Object?>{
  'name': 'Promoción ficticia',
  'benefit_name': 'Beneficio ficticio',
  'benefit_description': '',
  'terms': '',
  'default_valid_from': 100,
  'default_expires_at': 200,
};

void main() {
  for (final invalid in [false, true]) {
    test(
      invalid
          ? 'fallo v2 → v7 revierte esquema, filas y user_version'
          : 'v2 → v7 conserva filas, revisiones e historia activa/inactiva sin fechas',
      () async {
        final verifier = SchemaVerifier(GeneratedHelper());
        final old = await verifier.schemaAt(2);
        final raw = old.rawDatabase;
        raw.execute(
          "INSERT INTO local_installations VALUES ('local', 'device', 'local:device', 1)",
        );
        for (var i = 1; i <= 2; i++) {
          final active = i == 1 ? 1 : 0;
          final revision = i == 1 ? 1 : 2;
          final last = i == 1 ? 'create-1' : 'deactivate-2';
          raw.execute(
            "INSERT INTO events VALUES (?, 'campaign', ?, 'campaign_created', 1, ?, ?, 'local:device', ?, 1, 0, 'applied', 'not_required')",
            [
              'create-$i',
              'p$i',
              jsonEncode({'benefit_id': 'b$i', 'fields': legacyFields}),
              invalid ? 'missing-device' : 'device',
              i,
            ],
          );
          if (i == 2) {
            raw.execute(
              "INSERT INTO events VALUES ('deactivate-2', 'campaign', 'p2', 'campaign_deactivated', 1, ?, 'device', 'local:device', 3, 2, 1, 'applied', 'not_required')",
              [
                jsonEncode({
                  'benefit_id': 'b2',
                  'base_event_id': 'create-2',
                  'before': legacyFields,
                }),
              ],
            );
          }
          raw.execute(
            'INSERT INTO benefits VALUES (?, ?, ?, ?, ?, 1, ?, ?, ?)',
            [
              'b$i',
              legacyFields['benefit_name'],
              '',
              active,
              revision,
              revision,
              'create-$i',
              last,
            ],
          );
          raw.execute(
            'INSERT INTO campaigns VALUES (?, ?, ?, ?, 100, 200, ?, ?, 1, ?, ?, ?)',
            [
              'p$i',
              'b$i',
              legacyFields['name'],
              '',
              active,
              revision,
              revision,
              'create-$i',
              last,
            ],
          );
        }
        // Also keep an unrelated distributor and its original sequence.
        raw.execute(
          "INSERT INTO events VALUES ('distributor', 'distributor', 'd1', 'distributor_created', 1, '{}', 'device', 'local:device', 4, 1, 0, 'applied', 'not_required')",
        );
        raw.execute(
          "INSERT INTO distributors VALUES ('d1', 'Distribuidor ficticio', NULL, NULL, NULL, NULL, 1, 1, 1, 1, 'distributor', 'distributor')",
        );
        final before = {
          for (final table in [
            'local_installations',
            'events',
            'distributors',
            'benefits',
            'campaigns',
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
            expect(raw.userVersion, 2);
            for (final entry in before.entries) {
              expect(
                raw
                    .select('SELECT * FROM ${entry.key}')
                    .map((r) => Map<String, Object?>.from(r))
                    .toList(),
                entry.value,
              );
            }
            expect(
              raw.select(
                "SELECT name FROM sqlite_master WHERE name LIKE 'tmp_for_copy_%'",
              ),
              isEmpty,
            );
            return;
          }
          await verifier.migrateAndValidate(
            db,
            db.schemaVersion,
            options: const ValidationOptions(validateDropped: true),
          );
          final services = await AppServices.open(db);
          for (final entry in before.entries) {
            final expected = entry.value
                .map((r) => Map<String, Object?>.from(r))
                .toList();
            if (entry.key == 'campaigns') {
              for (final row in expected) {
                row.remove('default_valid_from');
                row.remove('default_expires_at');
              }
            }
            expect(
              (await db.customSelect('SELECT * FROM ${entry.key}').get())
                  .map((r) => r.data)
                  .toList(),
              expected,
            );
          }
          expect(
            (await db.customSelect('PRAGMA table_info(campaigns)').get()).map(
              (r) => r.read<String>('name'),
            ),
            isNot(contains('default_valid_from')),
          );
          expect(
            await db.customSelect('PRAGMA foreign_key_check').get(),
            isEmpty,
          );
          final projection = DriftPromotionProjectionStore(db);
          final inactive = (await projection.findById('p2'))!;
          for (final row in await db.select(db.events).get()) {
            if (row.aggregateType == 'campaign') {
              await PromotionEventHandler(projection).apply(eventFromRow(row));
            }
          }
          expect(
            (await projection.findById('p2'))!.sameRevision(inactive),
            isTrue,
          );
          final base = (await services.promotions.watchActive().first).single;
          expect(
            await services.promotionCommands.execute(
              UpdatePromotionCommand(
                operationId: 'noop',
                occurredAt: DateTime.utc(2026, 12, 2),
                base: base,
                fields: base.fields,
              ),
            ),
            isFalse,
          );
          await services.promotionCommands.execute(
            UpdatePromotionCommand(
              operationId: 'edit-v2',
              occurredAt: DateTime.utc(2026, 12, 2),
              base: base,
              fields: PromotionFields(
                name: 'Editada',
                benefitName: 'Beneficio nuevo',
              ),
            ),
          );
          final edited = (await projection.findById(base.id))!;
          await services.promotionCommands.execute(
            DeactivatePromotionCommand(
              operationId: 'remove-v2',
              occurredAt: DateTime.utc(2026, 12, 2),
              base: edited,
            ),
          );
          final events = await db.select(db.events).get();
          expect(events.map((e) => e.localSequence), [1, 2, 3, 4, 5, 6]);
          expect(events.skip(4).map((e) => e.payloadVersion), everyElement(2));
          for (final event in events.skip(4)) {
            expect(event.payloadJson, isNot(contains('default_valid_from')));
            expect(event.payloadJson, isNot(contains('default_expires_at')));
          }
          expect(await services.promotions.watchActive().first, isEmpty);
        } finally {
          await db.close();
          old.close();
        }
      },
    );
  }
  test(
    'reconstrucción v1 admite edición histórica solo de fechas sin recuperarlas en catálogo',
    () async {
      final db = AppDatabase(NativeDatabase.memory());
      try {
        final services = await AppServices.open(db);
        final context = services.promotionCommands.context;
        Future<void> apply(
          String id,
          String type,
          int base,
          Map<String, Object?> payload,
        ) => services.promotionCommands.events.appendAndApply(
          BusinessEvent(
            eventId: id,
            aggregateId: 'p1',
            aggregateType: 'campaign',
            eventType: type,
            deviceId: context.deviceId,
            operatorId: context.operatorId,
            occurredAt: DateTime.utc(2026, 12, 2),
            baseVersion: base,
            payload: payload,
          ),
          refs: [const LocalEventRef.affects('campaign', 'p1')],
        );
        await apply('create', 'campaign_created', 0, {
          'benefit_id': 'b1',
          'fields': legacyFields,
        });
        final changed = {...legacyFields, 'default_expires_at': 300};
        await apply('edit', 'campaign_updated', 1, {
          'benefit_id': 'b1',
          'base_event_id': 'create',
          'before': legacyFields,
          'after': changed,
        });
        expect(
          (await services.promotions.watchActive().first).single.version,
          2,
        );
        await apply('remove', 'campaign_deactivated', 2, {
          'benefit_id': 'b1',
          'base_event_id': 'edit',
          'before': changed,
        });
        expect(await services.promotions.watchActive().first, isEmpty);
        expect(await db.select(db.events).get(), hasLength(3));
      } finally {
        await db.close();
      }
    },
  );
}
