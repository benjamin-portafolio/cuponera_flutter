// Drift CHECK expressions refer to the generated column getter.
// ignore_for_file: recursive_getters

import 'package:drift/drift.dart';
import 'package:drift_flutter/drift_flutter.dart';

part 'app_database.g.dart';

/// One installation identity and its local operator attribution (not a login).
class LocalInstallations extends Table {
  TextColumn get id => text().check(id.equals('local'))();
  TextColumn get deviceId => text().unique()();
  TextColumn get operatorId => text()();
  IntColumn get createdAt => integer()(); // UTC milliseconds
  @override
  Set<Column> get primaryKey => {id};
}

/// Immutable business history; transport is permanently standalone.
class Events extends Table {
  TextColumn get eventId => text()();
  TextColumn get aggregateType => text()();
  TextColumn get aggregateId => text()();
  TextColumn get eventType => text()();
  IntColumn get payloadVersion =>
      integer().check(payloadVersion.isBiggerThanValue(0))();
  TextColumn get payloadJson => text()();
  TextColumn get deviceId => text().references(LocalInstallations, #deviceId)();
  TextColumn get operatorId => text()();
  IntColumn get localSequence =>
      integer().check(localSequence.isBiggerThanValue(0))();
  IntColumn get createdAtLocal => integer()(); // UTC milliseconds
  IntColumn get baseVersion =>
      integer().check(baseVersion.isBiggerOrEqualValue(0))();
  TextColumn get applicationStatus =>
      text().check(applicationStatus.isIn(['applying', 'applied']))();
  TextColumn get deliveryStatus =>
      text().check(deliveryStatus.equals('not_required'))();
  @override
  Set<Column> get primaryKey => {eventId};
  @override
  List<Set<Column>> get uniqueKeys => [
    {deviceId, localSequence},
  ];
}

/// Distributor projection. Names/phones are deliberately not unique.
/// No short code: the UUID is the stable identity for future batch relations.
class Distributors extends Table {
  TextColumn get id => text()();
  TextColumn get name =>
      text().check(name.trim().length.isBiggerThanValue(0))();
  TextColumn get address => text().nullable()();
  TextColumn get phone => text().nullable()();
  TextColumn get contactName => text().nullable()();
  TextColumn get notes => text().nullable()();
  BoolColumn get active => boolean()();
  IntColumn get version => integer().check(version.isBiggerThanValue(0))();
  IntColumn get createdAt => integer()(); // UTC milliseconds
  IntColumn get updatedAt => integer()(); // UTC milliseconds
  @ReferenceName('createdDistributors')
  TextColumn get createdEventId => text().references(Events, #eventId)();
  @ReferenceName('lastChangedDistributors')
  TextColumn get lastEventId => text().references(Events, #eventId)();
  @override
  Set<Column> get primaryKey => {id};
}

/// One local business profile, created only after the first explicit save.
class BusinessProfiles extends Table {
  @override
  String get tableName => 'business_profile';
  TextColumn get id => text().check(id.equals('main'))();
  TextColumn get name =>
      text().check(name.trim().length.isBiggerThanValue(0))();
  TextColumn get description => text().nullable()();
  TextColumn get address => text().nullable()();
  TextColumn get openingHours => text().nullable()();
  TextColumn get phone => text().nullable()();
  TextColumn get googleMapsUrl => text().nullable()();
  IntColumn get version => integer().check(version.isBiggerThanValue(0))();
  IntColumn get createdAt => integer()();
  IntColumn get updatedAt => integer()();
  @ReferenceName('createdBusinessProfiles')
  TextColumn get createdEventId => text().references(Events, #eventId)();
  @ReferenceName('lastChangedBusinessProfiles')
  TextColumn get lastEventId => text().references(Events, #eventId)();
  @override
  Set<Column> get primaryKey => {id};
}

/// Owned benefit: the catalog never shares it across promotions.
class Benefits extends Table {
  TextColumn get benefitId => text()();
  TextColumn get name =>
      text().check(name.trim().length.isBiggerThanValue(0))();
  TextColumn get description => text()();
  BoolColumn get active => boolean()();
  IntColumn get version => integer().check(version.isBiggerThanValue(0))();
  IntColumn get createdAt => integer()();
  IntColumn get updatedAt => integer()();
  @ReferenceName('createdBenefits')
  TextColumn get createdEventId => text().references(Events, #eventId)();
  @ReferenceName('lastChangedBenefits')
  TextColumn get lastEventId => text().references(Events, #eventId)();
  @override
  Set<Column> get primaryKey => {benefitId};
}

class Campaigns extends Table {
  TextColumn get campaignId => text()();
  TextColumn get benefitId =>
      text().unique().references(Benefits, #benefitId)();
  TextColumn get name =>
      text().check(name.trim().length.isBiggerThanValue(0))();
  TextColumn get terms => text()();
  BoolColumn get active => boolean()();
  IntColumn get version => integer().check(version.isBiggerThanValue(0))();
  IntColumn get createdAt => integer()();
  IntColumn get updatedAt => integer()();
  @ReferenceName('createdCampaigns')
  TextColumn get createdEventId => text().references(Events, #eventId)();
  @ReferenceName('lastChangedCampaigns')
  TextColumn get lastEventId => text().references(Events, #eventId)();
  @override
  Set<Column> get primaryKey => {campaignId};
}

/// One immutable batch per distributor; emission groups share the event ID.
class CouponBatches extends Table {
  TextColumn get batchId => text()();
  @ReferenceName('issuedCouponBatches')
  TextColumn get issuanceId => text().references(Events, #eventId)();
  IntColumn get position => integer().check(position.isBiggerOrEqualValue(0))();
  TextColumn get name => text()();
  TextColumn get distributorId => text().references(Distributors, #id)();
  TextColumn get distributorNameSnapshot => text()();
  TextColumn get catalogEventId => text().references(Events, #eventId)();
  IntColumn get issuedCount =>
      integer().check(issuedCount.isBiggerThanValue(0))();
  IntColumn get issuedAt => integer()();
  IntColumn get validFrom => integer()();
  IntColumn get expiresAt =>
      integer().check(expiresAt.isBiggerThan(validFrom))();
  TextColumn get startDate => text()();
  TextColumn get endDate => text()();
  TextColumn get timezoneSnapshot => text()();
  TextColumn get validityLabelSnapshot => text()();
  TextColumn get paper => text().check(paper.isIn(['letter', 'a4']))();
  TextColumn get templateVersion => text().check(
    templateVersion.isIn([
      'coupon-v1',
      'coupon-commercial-v1',
      'coupon-taqueria-folded-v1',
      'coupon-taqueria-folded-v2',
      'coupon-classic-folded-v1',
      'coupon-contemporary-folded-v1',
    ]),
  )();
  @ReferenceName('businessSnapshotBatches')
  TextColumn get businessEventId =>
      text().nullable().references(Events, #eventId)();
  TextColumn get businessNameSnapshot => text().nullable()();
  TextColumn get businessDescriptionSnapshot => text().nullable()();
  TextColumn get businessAddressSnapshot => text().nullable()();
  TextColumn get businessOpeningHoursSnapshot => text().nullable()();
  TextColumn get businessPhoneSnapshot => text().nullable()();
  TextColumn get businessGoogleMapsUrlSnapshot => text().nullable()();
  TextColumn get status => text().check(status.equals('prepared'))();
  @override
  List<String> get customConstraints => [
    "CHECK ((template_version = 'coupon-v1' AND business_event_id IS NULL AND business_name_snapshot IS NULL AND business_description_snapshot IS NULL AND business_address_snapshot IS NULL AND business_opening_hours_snapshot IS NULL AND business_phone_snapshot IS NULL AND business_google_maps_url_snapshot IS NULL) OR (template_version IN ('coupon-commercial-v1', 'coupon-taqueria-folded-v1', 'coupon-taqueria-folded-v2', 'coupon-classic-folded-v1', 'coupon-contemporary-folded-v1') AND business_event_id IS NOT NULL AND business_name_snapshot IS NOT NULL AND length(trim(business_name_snapshot)) > 0))",
  ];
  @override
  Set<Column> get primaryKey => {batchId};
  @override
  List<Set<Column>> get uniqueKeys => [
    {issuanceId, distributorId},
    {issuanceId, position},
  ];
}

class CouponBatchPromotions extends Table {
  TextColumn get batchPromotionId => text()();
  TextColumn get batchId => text().references(CouponBatches, #batchId)();
  IntColumn get position => integer().check(position.isBiggerOrEqualValue(0))();
  TextColumn get campaignId => text().references(Campaigns, #campaignId)();
  TextColumn get benefitIdSnapshot => text().references(Benefits, #benefitId)();
  TextColumn get catalogEventId => text().references(Events, #eventId)();
  TextColumn get campaignNameSnapshot => text()();
  TextColumn get benefitNameSnapshot => text()();
  TextColumn get benefitDescriptionSnapshot => text()();
  TextColumn get termsSnapshot => text()();
  IntColumn get issuedCount =>
      integer().check(issuedCount.isBiggerThanValue(0))();
  @override
  Set<Column> get primaryKey => {batchPromotionId};
  @override
  List<Set<Column>> get uniqueKeys => [
    {batchId, campaignId},
    {batchId, position},
  ];
}

class Coupons extends Table {
  TextColumn get couponId => text()();
  TextColumn get batchPromotionId =>
      text().references(CouponBatchPromotions, #batchPromotionId)();
  IntColumn get position => integer().check(position.isBiggerOrEqualValue(0))();
  TextColumn get folio => text().unique()();
  TextColumn get token => text().unique()();
  TextColumn get status =>
      text().check(status.isIn(['available', 'redeemed']))();
  @override
  Set<Column> get primaryKey => {couponId};
  @override
  List<Set<Column>> get uniqueKeys => [
    {batchPromotionId, position},
  ];
}

/// A coupon can be redeemed exactly once in this operative database.
class Redemptions extends Table {
  TextColumn get couponId => text().references(Coupons, #couponId)();
  TextColumn get eventId => text().unique().references(Events, #eventId)();
  IntColumn get redeemedAt => integer()();
  @override
  Set<Column> get primaryKey => {couponId};
}

@DriftDatabase(
  tables: [
    LocalInstallations,
    Events,
    Distributors,
    Benefits,
    Campaigns,
    CouponBatches,
    CouponBatchPromotions,
    Coupons,
    BusinessProfiles,
    Redemptions,
  ],
)
class AppDatabase extends _$AppDatabase {
  AppDatabase(super.executor);
  factory AppDatabase.persistent() => AppDatabase(
    driftDatabase(
      name: 'cuponera',
      web: DriftWebOptions(
        sqlite3Wasm: Uri.parse('sqlite3.wasm'),
        driftWorker: Uri.parse('drift_worker.dart.js'),
        onResult: (result) {
          // Never silently accept volatile storage for business data.
          if (result.chosenImplementation ==
              WasmStorageImplementation.inMemory) {
            throw StateError(
              'El navegador no ofrece almacenamiento persistente. Usa la aplicación nativa o habilita almacenamiento local.',
            );
          }
        },
      ),
    ),
  );
  @override
  int get schemaVersion => 10;
  @override
  MigrationStrategy get migration => MigrationStrategy(
    onCreate: (m) async {
      final existing = await customSelect(
        "SELECT name FROM sqlite_master WHERE type='table' AND name NOT LIKE 'sqlite_%'",
      ).get();
      if (existing.isNotEmpty) {
        throw StateError('Base no reconocida. Se conserva sin reiniciarla.');
      }
      await m.createAll();
    },
    onUpgrade: (m, from, to) async {
      if (from < 1 || from > 9 || to != 10) {
        throw StateError(
          'Migración $from → $to no soportada. Se conserva la base.',
        );
      }
      final existing = (await customSelect(
        "SELECT name FROM sqlite_master WHERE type='table' AND name NOT LIKE 'sqlite_%' ORDER BY name",
      ).get()).map((row) => row.read<String>('name')).toList();
      final expected = from == 1
          ? 'distributors,events,local_installations'
          : from >= 7
          ? 'benefits,business_profile,campaigns,coupon_batch_promotions,coupon_batches,coupons,distributors,events,local_installations,redemptions'
          : from >= 5
          ? 'benefits,business_profile,campaigns,coupon_batch_promotions,coupon_batches,coupons,distributors,events,local_installations'
          : from == 4
          ? 'benefits,campaigns,coupon_batch_promotions,coupon_batches,coupons,distributors,events,local_installations'
          : 'benefits,campaigns,distributors,events,local_installations';
      if (existing.join(',') != expected) {
        throw StateError(
          'Esquema v$from no reconocido. Se conserva sin modificarlo.',
        );
      }
      // Table rebuild preserves children; SQLite requires disabling FK before
      // the transaction, then checking them before committing the complete upgrade.
      await customStatement('PRAGMA foreign_keys = OFF');
      try {
        await transaction(() async {
          if (from == 1) {
            await m.createTable(benefits);
            await m.createTable(campaigns);
          } else if (from == 2) {
            final columns = (await customSelect(
              'PRAGMA table_info(campaigns)',
            ).get()).map((row) => row.read<String>('name')).toSet();
            final expectedColumns = {
              ...campaigns.$columns.map((column) => column.$name),
              'default_valid_from',
              'default_expires_at',
            };
            if (columns.length != expectedColumns.length ||
                !columns.containsAll(expectedColumns)) {
              throw StateError(
                'Columnas v2 no reconocidas. Se conserva la base.',
              );
            }
            // No v2 table references campaigns. Rebuild only this projection,
            // retaining identities, revisions and audit links; never rewrite events.
            await m.alterTable(TableMigration(campaigns));
          }
          if (from < 4) {
            await m.createTable(couponBatches);
            await m.createTable(couponBatchPromotions);
            await m.createTable(coupons);
          }
          if (from < 5) {
            await m.createTable(businessProfiles);
          } else {
            await m.addColumn(businessProfiles, businessProfiles.googleMapsUrl);
          }
          if (from >= 4 && from < 6) {
            await m.alterTable(
              TableMigration(
                couponBatches,
                newColumns: [
                  couponBatches.businessEventId,
                  couponBatches.businessNameSnapshot,
                  couponBatches.businessDescriptionSnapshot,
                  couponBatches.businessAddressSnapshot,
                  couponBatches.businessOpeningHoursSnapshot,
                  couponBatches.businessPhoneSnapshot,
                  couponBatches.businessGoogleMapsUrlSnapshot,
                ],
              ),
            );
          }
          if (from >= 6) {
            await m.alterTable(
              TableMigration(
                couponBatches,
                newColumns: [couponBatches.businessGoogleMapsUrlSnapshot],
              ),
            );
          }
          if (from >= 4 && from < 7) {
            await m.alterTable(TableMigration(coupons));
          }
          if (from < 7) await m.createTable(redemptions);
          if ((await customSelect(
            'PRAGMA foreign_key_check',
          ).get()).isNotEmpty) {
            throw StateError('La migración contiene referencias inválidas.');
          }
        });
      } finally {
        await customStatement('PRAGMA foreign_keys = ON');
      }
    },
    beforeOpen: (details) async {
      await customStatement('PRAGMA foreign_keys = ON');
      if ((await customSelect(
            'PRAGMA foreign_keys',
          ).getSingle()).read<int>('foreign_keys') !=
          1) {
        throw StateError('No se pudo habilitar integridad referencial.');
      }
      if ((await customSelect('PRAGMA foreign_key_check').get()).isNotEmpty) {
        throw StateError('La base contiene referencias inválidas.');
      }
    },
  );
}
