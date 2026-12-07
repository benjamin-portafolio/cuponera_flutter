import 'dart:convert';
import 'dart:io';
import 'dart:typed_data';
import 'package:cuponera/app_services.dart';
import 'package:cuponera/application/events/business_event.dart';
import 'package:cuponera/application/events/handlers/coupon_event_handler.dart';
import 'package:cuponera/data/adapters/coupon_pdf_exporter.dart';
import 'package:cuponera/data/local/drift/app_database.dart';
import 'package:cuponera/data/local/drift/drift_coupon_projection_store.dart';
import 'package:cuponera/data/local/drift/drift_event_history.dart';
import 'package:cuponera/domain/coupons/issuance.dart';
import 'package:drift/native.dart';
import 'package:drift_dev/api/migrations_native.dart';
import 'package:flutter_test/flutter_test.dart';
import 'generated/schema.dart';
import 'support/coupon_fixtures.dart';

void main() {
  for (final invalid in [false, true]) {
    test(
      invalid
          ? 'v5→v7 revierte reconstrucción ante FK inválida'
          : 'v5→v7 conserva perfil, cupones v1/v2, historia, instalación y reimpresión',
      () async {
        final source = AppDatabase(NativeDatabase.memory());
        final old = await SchemaVerifier(GeneratedHelper()).schemaAt(5);
        final raw = old.rawDatabase;
        var sourceClosed = false;
        try {
          final s = await AppServices.open(source);
          final draft = await seedCouponCatalogs(s);
          final history = <String, Map<String, Object?>>{};
          for (final version in [1, 2]) {
            final i = prepareCouponTest(draft, 'legacy-v$version').issuance;
            final payload =
                jsonDecode(jsonEncode(i.toJson())) as Map<String, Object?>;
            payload['template'] = CouponIssuance.legacyTemplate;
            var n = 0;
            for (final b in payload['batches'] as List) {
              b.remove('business');
              for (final p in b['promotions'] as List) {
                for (final c in p['coupons'] as List) {
                  if (version == 1) {
                    c['code'] =
                        'CPN1:${(++n).toRadixString(16).padLeft(32, '0').toUpperCase()}';
                    c['folio'] = 'C-${c['id']}';
                  }
                }
              }
            }
            history[i.id] = payload;
            await s.couponCommands!.events.appendAndApply(
              BusinessEvent(
                eventId: i.id,
                aggregateId: i.id,
                aggregateType: 'coupon_issuance',
                eventType: 'coupons_issued',
                payloadVersion: version,
                deviceId: s.commands.context.deviceId,
                operatorId: s.commands.context.operatorId,
                occurredAt: i.issuedAt,
                baseVersion: 0,
                payload: payload,
              ),
              refs: [LocalEventRef.affects('coupon_issuance', i.id)],
            );
          }
          final tables = [
            'local_installations',
            'events',
            'distributors',
            'benefits',
            'campaigns',
            'coupon_batches',
            'coupon_batch_promotions',
            'coupons',
            'business_profile',
          ];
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
              "UPDATE coupon_batch_promotions SET batch_id='missing-' || batch_id",
            );
          }
          final before = {
            for (final t in tables)
              t: raw
                  .select('SELECT * FROM $t')
                  .map((r) => Map<String, Object?>.from(r))
                  .toList(),
          };
          // Exercise migration even when the caller had FK enforcement enabled.
          raw.execute('PRAGMA foreign_keys=ON');
          await source.close();
          sourceClosed = true;
          final db = AppDatabase(old.newConnection());
          try {
            if (invalid) {
              await expectLater(AppServices.open(db), throwsStateError);
              expect(raw.userVersion, 5);
              expect(
                raw
                    .select('PRAGMA table_info(coupon_batches)')
                    .map((r) => r['name']),
                isNot(contains('business_name_snapshot')),
              );
            } else {
              await SchemaVerifier(GeneratedHelper()).migrateAndValidate(
                db,
                db.schemaVersion,
                options: const ValidationOptions(validateDropped: true),
              );
              final current = await AppServices.open(db);
              expect(
                (await current.businessProfile.watch().first)!.fields,
                draft.business!.fields,
              );
              expect(
                (await db.select(db.couponBatches).get()).map(
                  (b) => b.businessEventId,
                ),
                everyElement(isNull),
              );
              for (final item in history.entries) {
                final loaded = await current.coupons!.load(item.key);
                expect(
                  canonicalJson(loaded.toJson()),
                  canonicalJson(item.value),
                );
                final event = (await db.select(db.events).get()).firstWhere(
                  (e) => e.eventId == item.key,
                );
                await CouponEventHandler(
                  DriftCouponProjectionStore(db),
                ).apply(eventFromRow(event));
                await DefaultCouponPdfExporter(
                  readFont: (path) async =>
                      ByteData.sublistView(await File(path).readAsBytes()),
                ).generate(loaded);
              }
              expect(
                await db.customSelect('PRAGMA foreign_key_check').get(),
                isEmpty,
              );
            }
            for (final item in before.entries) {
              final columns = item.value.first.keys.join(',');
              expect(
                raw
                    .select('SELECT $columns FROM ${item.key}')
                    .map((r) => Map<String, Object?>.from(r))
                    .toList(),
                item.value,
                reason: 'Preservar ${item.key}',
              );
            }
            expect(
              raw.select(
                "SELECT name FROM sqlite_master WHERE name LIKE 'tmp_for_copy_%'",
              ),
              isEmpty,
            );
          } finally {
            await db.close();
          }
        } finally {
          if (!sourceClosed) await source.close();
          old.close();
        }
      },
    );
  }
}
