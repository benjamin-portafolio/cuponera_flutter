/// Catalog values; no persistence or Flutter dependencies.
class PromotionFields {
  PromotionFields({
    required String name,
    required String benefitName,
    String? benefitDescription,
    String? terms,
  }) : name = name.trim(),
       benefitName = benefitName.trim(),
       benefitDescription = benefitDescription?.trim() ?? '',
       terms = terms?.trim() ?? '' {
    if (this.name.isEmpty) throw ArgumentError('El nombre es obligatorio.');
    if (this.benefitName.isEmpty) {
      throw ArgumentError('El beneficio es obligatorio.');
    }
  }
  final String name, benefitName, benefitDescription, terms;
  @override
  bool operator ==(Object other) =>
      other is PromotionFields &&
      name == other.name &&
      benefitName == other.benefitName &&
      benefitDescription == other.benefitDescription &&
      terms == other.terms;
  @override
  int get hashCode => Object.hash(name, benefitName, benefitDescription, terms);
}

class Promotion {
  const Promotion({
    required this.id,
    required this.benefitId,
    required this.fields,
    required this.active,
    required this.version,
    required this.createdAt,
    required this.updatedAt,
    required this.createdEventId,
    required this.lastEventId,
  });
  final String id, benefitId, createdEventId, lastEventId;
  final PromotionFields fields;
  final bool active;
  final int version;
  final DateTime createdAt, updatedAt;
  bool sameRevision(Promotion other) =>
      id == other.id &&
      benefitId == other.benefitId &&
      version == other.version &&
      lastEventId == other.lastEventId &&
      createdEventId == other.createdEventId &&
      active == other.active &&
      fields == other.fields &&
      createdAt == other.createdAt &&
      updatedAt == other.updatedAt;
}

class PromotionConflict implements Exception {
  const PromotionConflict();
  @override
  String toString() =>
      'La promoción cambió o fue eliminada. Cierra y vuelve a abrir el registro para revisar la versión actual.';
}
