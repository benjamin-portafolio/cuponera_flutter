import 'dart:convert';

/// Immutable standalone envelope. Timestamps are UTC milliseconds on disk.
class BusinessEvent {
  BusinessEvent({
    required this.eventId,
    required this.aggregateId,
    required this.eventType,
    required this.deviceId,
    required this.operatorId,
    required this.occurredAt,
    required this.baseVersion,
    required Map<String, Object?> payload,
    this.payloadVersion = 1,
    this.aggregateType = 'distributor',
  }) : payload = _freeze(payload) as Map<String, Object?>;
  final String eventId,
      aggregateId,
      eventType,
      deviceId,
      operatorId,
      aggregateType;
  final DateTime occurredAt;
  final int baseVersion, payloadVersion;
  final Map<String, Object?> payload;
  String get canonicalContent => canonicalJson({
    'event_id': eventId,
    'aggregate_id': aggregateId,
    'aggregate_type': aggregateType,
    'event_type': eventType,
    'device_id': deviceId,
    'operator_id': operatorId,
    'created_at_local': occurredAt.millisecondsSinceEpoch,
    'base_version': baseVersion,
    'payload_version': payloadVersion,
    'payload': payload,
  });
}

String canonicalJson(Object? value) {
  Object? sorted(Object? item) {
    if (item is Map) {
      final keys = item.keys.cast<String>().toList()..sort();
      return {for (final key in keys) key: sorted(item[key])};
    }
    if (item is List) return item.map(sorted).toList();
    return item;
  }

  return jsonEncode(sorted(value));
}

class LocalEventRef {
  const LocalEventRef.affects(this.type, this.id);
  final String type, id;
}

Object? _freeze(Object? value) {
  if (value is Map<String, Object?>) {
    return Map<String, Object?>.unmodifiable(
      value.map((key, item) => MapEntry(key, _freeze(item))),
    );
  }
  if (value is List) return List<Object?>.unmodifiable(value.map(_freeze));
  return value;
}

class OperationIdentityConflict implements Exception {
  const OperationIdentityConflict();
  @override
  String toString() =>
      'Esta operación ya se confirmó con otros datos. Cierra el formulario y revisa el registro antes de editarlo.';
}
