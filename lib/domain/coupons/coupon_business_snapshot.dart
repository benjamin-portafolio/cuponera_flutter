import '../business/business_profile.dart';

/// Frozen business identity and contact details, owned by an issued batch.
class CouponBusinessSnapshot {
  const CouponBusinessSnapshot({required this.eventId, required this.fields});
  factory CouponBusinessSnapshot.fromProfile(BusinessProfile profile) =>
      CouponBusinessSnapshot(
        eventId: profile.lastEventId,
        fields: profile.fields,
      );
  final String eventId;
  final BusinessFields fields;
  Map<String, Object?> toJson() => {
    'event_id': eventId,
    'name': fields.name,
    'description': fields.description,
    'address': fields.address,
    'opening_hours': fields.openingHours,
    'phone': fields.phone,
  };
  factory CouponBusinessSnapshot.fromJson(Object? value) {
    const keys = {
      'event_id',
      'name',
      'description',
      'address',
      'opening_hours',
      'phone',
    };
    if (value is! Map<String, Object?> ||
        value.length != keys.length ||
        !keys.every(value.containsKey)) {
      throw const FormatException('Snapshot del negocio inválido.');
    }
    String? field(String key, {bool required = false}) {
      final item = value[key];
      if (item == null && !required) return null;
      if (item is! String || item.trim().isEmpty || item != item.trim()) {
        throw FormatException('Campo del negocio inválido: $key');
      }
      return item;
    }

    return CouponBusinessSnapshot(
      eventId: field('event_id', required: true)!,
      fields: BusinessFields(
        name: field('name', required: true)!,
        description: field('description'),
        address: field('address'),
        openingHours: field('opening_hours'),
        phone: field('phone'),
      ),
    );
  }
  @override
  bool operator ==(Object other) =>
      other is CouponBusinessSnapshot &&
      eventId == other.eventId &&
      fields == other.fields;
  @override
  int get hashCode => Object.hash(eventId, fields);
}

class CouponBusinessConflict extends StateError {
  CouponBusinessConflict()
    : super(
        'Los datos del negocio cambiaron. Vuelve a abrir la vista previa antes de emitir.',
      );
}
