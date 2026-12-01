import 'dart:convert';
import 'package:drift/drift.dart';
import '../../../application/events/business_event.dart';
import '../../../application/events/projections/distributor_projection_store.dart';
import '../../../domain/distributors/distributor.dart' as domain;
import 'app_database.dart';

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
  Future<bool> alreadyApplied(BusinessEvent event) async {
    final row = await (db.select(
      db.events,
    )..where((t) => t.eventId.equals(event.eventId))).getSingleOrNull();
    if (row == null) return false;
    if (eventFromRow(row).canonicalContent != event.canonicalContent) {
      throw const OperationIdentityConflict();
    }
    return row.applicationStatus == 'applied';
  }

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
BusinessEvent eventFromRow(Event row) => BusinessEvent(
  eventId: row.eventId,
  aggregateType: row.aggregateType,
  aggregateId: row.aggregateId,
  eventType: row.eventType,
  deviceId: row.deviceId,
  operatorId: row.operatorId,
  payloadVersion: row.payloadVersion,
  payload: (jsonDecode(row.payloadJson) as Map<String, dynamic>)
      .cast<String, Object?>(),
  occurredAt: DateTime.fromMillisecondsSinceEpoch(
    row.createdAtLocal,
    isUtc: true,
  ),
  baseVersion: row.baseVersion,
);
