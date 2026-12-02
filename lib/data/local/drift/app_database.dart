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

@DriftDatabase(
  tables: [LocalInstallations, Events, Distributors, Benefits, Campaigns],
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
  int get schemaVersion => 3;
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
      if ((from != 1 && from != 2) || to != 3) {
        throw StateError(
          'Migración $from → $to no soportada. Se conserva la base.',
        );
      }
      final existing = (await customSelect(
        "SELECT name FROM sqlite_master WHERE type='table' AND name NOT LIKE 'sqlite_%' ORDER BY name",
      ).get()).map((row) => row.read<String>('name')).toList();
      final expected = from == 1
          ? 'distributors,events,local_installations'
          : 'benefits,campaigns,distributors,events,local_installations';
      if (existing.join(',') != expected) {
        throw StateError(
          'Esquema v$from no reconocido. Se conserva sin modificarlo.',
        );
      }
      await transaction(() async {
        if (from == 1) {
          await m.createTable(benefits);
          await m.createTable(campaigns);
        } else {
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
          // No installed table references campaigns. Rebuild only this projection,
          // retaining identities, revisions and audit links; never rewrite events.
          await m.alterTable(TableMigration(campaigns));
        }
        if ((await customSelect('PRAGMA foreign_key_check').get()).isNotEmpty) {
          throw StateError('La migración contiene referencias inválidas.');
        }
      });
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
