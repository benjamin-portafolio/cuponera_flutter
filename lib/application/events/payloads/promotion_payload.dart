import '../../../domain/promotions/promotion.dart';

Map<String, Object?> fieldsToJson(PromotionFields value) => {
  'name': value.name,
  'benefit_name': value.benefitName,
  'benefit_description': value.benefitDescription,
  'terms': value.terms,
};
PromotionFields fieldsFromJson(Object? json, {int version = 2}) {
  final map = jsonMap(json);
  expectKeys(map, {
    'name',
    'benefit_name',
    'benefit_description',
    'terms',
    if (version == 1) 'default_valid_from',
    if (version == 1) 'default_expires_at',
  });
  String text(String key) {
    final value = map[key];
    if (value is! String) throw FormatException('Campo $key inválido.');
    return value;
  }

  // Decode historical v1 without making its defaults part of the catalog.
  if (version != 1 && version != 2) {
    throw const FormatException('Versión no soportada.');
  }
  if (version == 1) {
    final from = map['default_valid_from'];
    final end = map['default_expires_at'];
    if (from is! int || end is! int || end <= from) {
      throw const FormatException('Fechas históricas inválidas.');
    }
  }

  return PromotionFields(
    name: text('name'),
    benefitName: text('benefit_name'),
    benefitDescription: text('benefit_description'),
    terms: text('terms'),
  );
}

String benefitId(Map<String, Object?> json) {
  final id = json['benefit_id'];
  if (id is! String || id.trim().isEmpty) {
    throw const FormatException('Beneficio inválido.');
  }
  return id;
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
