import '../../../domain/business/business_profile.dart';

Map<String, Object?> _fieldsToJson(BusinessFields fields) => {
  'name': fields.name,
  'description': fields.description,
  'address': fields.address,
  'opening_hours': fields.openingHours,
  'phone': fields.phone,
  'google_maps_url': fields.googleMapsUrl,
};

void _expectKeys(Map<String, Object?> json, Set<String> keys) {
  if (json.length != keys.length || !keys.every(json.containsKey)) {
    throw const FormatException('Campos de contrato inválidos.');
  }
}

BusinessFields _fieldsFromJson(Object? json, int version) {
  if (json is! Map<String, Object?>) {
    throw const FormatException('Datos del negocio inválidos.');
  }
  _expectKeys(json, {
    'name',
    'description',
    'address',
    'opening_hours',
    'phone',
    if (version == 2) 'google_maps_url',
  });
  String? field(String key, {bool required = false}) {
    final value = json[key];
    if (value == null && !required) return null;
    if (value is! String || (required && value.trim().isEmpty)) {
      throw FormatException('Campo $key inválido.');
    }
    return value;
  }

  return BusinessFields(
    name: field('name', required: true)!,
    description: field('description'),
    address: field('address'),
    openingHours: field('opening_hours'),
    phone: field('phone'),
    googleMapsUrl: field('google_maps_url'),
  );
}

class BusinessProfileCreatedPayload {
  const BusinessProfileCreatedPayload(this.fields);
  static const aggregateType = 'business_profile';
  static const eventType = 'business_profile_created';
  static const version = 2;
  final BusinessFields fields;
  factory BusinessProfileCreatedPayload.fromJson(
    Map<String, Object?> json, {
    int version = 2,
  }) => BusinessProfileCreatedPayload(_fieldsFromJson(json, version));
  Map<String, Object?> toJson() => _fieldsToJson(fields);
}

class BusinessProfileUpdatedPayload {
  const BusinessProfileUpdatedPayload({
    required this.baseEventId,
    required this.before,
    required this.after,
  });
  static const eventType = 'business_profile_updated';
  static const version = 2;
  final String baseEventId;
  final BusinessFields before, after;
  factory BusinessProfileUpdatedPayload.fromJson(
    Map<String, Object?> json, {
    int version = 2,
  }) {
    _expectKeys(json, {'base_event_id', 'before', 'after'});
    final base = json['base_event_id'];
    if (base is! String || base.trim().isEmpty) {
      throw const FormatException('Base inválida.');
    }
    return BusinessProfileUpdatedPayload(
      baseEventId: base,
      before: _fieldsFromJson(json['before'], version),
      after: _fieldsFromJson(json['after'], version),
    );
  }
  Map<String, Object?> toJson() => {
    'base_event_id': baseEventId,
    'before': _fieldsToJson(before),
    'after': _fieldsToJson(after),
  };
}
