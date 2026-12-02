import 'dart:convert';
import '../../../application/events/business_event.dart';
import 'app_database.dart';

class DriftEventHistory {
  DriftEventHistory(this.db);
  final AppDatabase db;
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
}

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
