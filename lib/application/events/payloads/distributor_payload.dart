import '../../../domain/distributors/distributor.dart';

Map<String, Object?> fieldsToJson(DistributorFields value) => {
  'name': value.name,
  'address': value.address,
  'phone': value.phone,
  'contact_name': value.contactName,
  'notes': value.notes,
};
DistributorFields fieldsFromJson(Object? json) {
  final map = jsonMap(json);
  expectKeys(map, {'name', 'address', 'phone', 'contact_name', 'notes'});
  String? field(String key, {bool required = false}) {
    final value = map[key];
    if (value == null && !required) return null;
    if (value is! String) throw FormatException('Campo $key inválido.');
    return value;
  }

  return DistributorFields(
    name: field('name', required: true)!,
    address: field('address'),
    phone: field('phone'),
    contactName: field('contact_name'),
    notes: field('notes'),
  );
}

Map<String, Object?> jsonMap(Object? value) {
  if (value is! Map<String, Object?>) {
    throw const FormatException('Objeto esperado.');
  }
  return value;
}

void expectKeys(Map<String, Object?> value, Set<String> keys) {
  if (value.length != keys.length || !keys.every(value.containsKey)) {
    throw const FormatException('Campos de contrato inválidos.');
  }
}

String baseEventId(Map<String, Object?> json) {
  final value = json['base_event_id'];
  if (value is! String || value.trim().isEmpty) {
    throw const FormatException('Base inválida.');
  }
  return value;
}
