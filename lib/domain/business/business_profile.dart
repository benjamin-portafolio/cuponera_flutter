/// The local business profile; independent of Flutter and persistence.
class BusinessFields {
  BusinessFields({
    required String name,
    String? description,
    String? address,
    String? openingHours,
    String? phone,
  }) : name = name.trim(),
       description = _optional(description),
       address = _optional(address),
       openingHours = _optional(openingHours),
       phone = _optional(phone) {
    if (this.name.isEmpty) throw ArgumentError('El nombre es obligatorio.');
  }

  final String name;
  final String? description, address, openingHours, phone;
  static String? _optional(String? value) =>
      value == null || value.trim().isEmpty ? null : value.trim();

  @override
  bool operator ==(Object other) =>
      other is BusinessFields &&
      name == other.name &&
      description == other.description &&
      address == other.address &&
      openingHours == other.openingHours &&
      phone == other.phone;
  @override
  int get hashCode =>
      Object.hash(name, description, address, openingHours, phone);
}

class BusinessProfile {
  const BusinessProfile({
    required this.fields,
    required this.version,
    required this.createdAt,
    required this.updatedAt,
    required this.createdEventId,
    required this.lastEventId,
  });
  static const id = 'main';
  final BusinessFields fields;
  final int version;
  final DateTime createdAt, updatedAt;
  final String createdEventId, lastEventId;

  bool sameRevision(BusinessProfile other) =>
      version == other.version &&
      lastEventId == other.lastEventId &&
      createdEventId == other.createdEventId &&
      fields == other.fields &&
      createdAt == other.createdAt &&
      updatedAt == other.updatedAt;
}

class BusinessProfileConflict implements Exception {
  const BusinessProfileConflict();
  @override
  String toString() =>
      'Los datos del negocio cambiaron. Recarga los datos guardados antes de editar.';
}
