import 'package:drift/drift.dart';
import '../../../application/events/business_event.dart';
import '../../../application/events/projections/distributor_projection_store.dart';
import '../../../domain/distributors/distributor.dart' as domain;
import 'app_database.dart';
import 'drift_event_history.dart';
export 'drift_event_history.dart' show eventFromRow;

class DriftDistributorProjectionStore implements DistributorProjectionStore {
  DriftDistributorProjectionStore(this.db);
  final AppDatabase db;
  @override
  Future<domain.Distributor?> findById(String id) async {
    final row = await (db.select(
      db.distributors,
    )..where((t) => t.id.equals(id))).getSingleOrNull();
    return row == null ? null : distributorFromRow(row);
  }

  @override
  Future<bool> alreadyApplied(BusinessEvent event) =>
      DriftEventHistory(db).alreadyApplied(event);

  @override
  Future<void> insert(domain.Distributor value) =>
      db.into(db.distributors).insert(_row(value));
  @override
  Future<void> update(domain.Distributor value) async {
    final count =
        await (db.update(db.distributors)..where(
              (t) =>
                  t.id.equals(value.id) & t.version.equals(value.version - 1),
            ))
            .write(_row(value));
    if (count != 1) throw const domain.DistributorConflict();
  }

  DistributorsCompanion _row(domain.Distributor d) =>
      DistributorsCompanion.insert(
        id: d.id,
        name: d.fields.name,
        address: Value(d.fields.address),
        phone: Value(d.fields.phone),
        contactName: Value(d.fields.contactName),
        notes: Value(d.fields.notes),
        active: d.active,
        version: d.version,
        createdAt: d.createdAt.millisecondsSinceEpoch,
        updatedAt: d.updatedAt.millisecondsSinceEpoch,
        createdEventId: d.createdEventId,
        lastEventId: d.lastEventId,
      );
}

domain.Distributor distributorFromRow(Distributor row) => domain.Distributor(
  id: row.id,
  fields: domain.DistributorFields(
    name: row.name,
    address: row.address,
    phone: row.phone,
    contactName: row.contactName,
    notes: row.notes,
  ),
  active: row.active,
  version: row.version,
  createdAt: DateTime.fromMillisecondsSinceEpoch(row.createdAt, isUtc: true),
  updatedAt: DateTime.fromMillisecondsSinceEpoch(row.updatedAt, isUtc: true),
  createdEventId: row.createdEventId,
  lastEventId: row.lastEventId,
);
