/// Business values, independent of UI and persistence.
class DistributorFields {
  DistributorFields({
    required String name,
    String? address,
    String? phone,
    String? contactName,
    String? notes,
  }) : name = name.trim(),
       address = _optional(address),
       phone = _optional(phone),
       contactName = _optional(contactName),
       notes = _optional(notes) {
    if (this.name.isEmpty) throw ArgumentError('El nombre es obligatorio.');
  }
  final String name;
  final String? address, phone, contactName, notes;
  static String? _optional(String? value) =>
      value == null || value.trim().isEmpty ? null : value.trim();
  @override
  bool operator ==(Object other) =>
      other is DistributorFields &&
      name == other.name &&
      address == other.address &&
      phone == other.phone &&
      contactName == other.contactName &&
      notes == other.notes;
  @override
  int get hashCode => Object.hash(name, address, phone, contactName, notes);
}

class Distributor {
  const Distributor({
    required this.id,
    required this.fields,
    required this.active,
    required this.version,
    required this.createdAt,
    required this.updatedAt,
    required this.createdEventId,
    required this.lastEventId,
  });
  final String id, createdEventId, lastEventId;
  final DistributorFields fields;
  final bool active;
  final int version;
  final DateTime createdAt, updatedAt;

  bool sameRevision(Distributor other) =>
      id == other.id &&
      version == other.version &&
      lastEventId == other.lastEventId &&
      createdEventId == other.createdEventId &&
      active == other.active &&
      fields == other.fields &&
      createdAt == other.createdAt &&
      updatedAt == other.updatedAt;
}

class DistributorConflict implements Exception {
  const DistributorConflict();
  @override
  String toString() =>
      'El distribuidor cambió o fue eliminado. Cierra y vuelve a abrir el registro para revisar la versión actual.';
}
