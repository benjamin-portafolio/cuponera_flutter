/// The local business profile; independent of Flutter and persistence.
class BusinessFields {
  BusinessFields({
    required String name,
    String? description,
    String? address,
    String? openingHours,
    String? phone,
    String? googleMapsUrl,
  }) : name = name.trim(),
       description = _optional(description),
       address = _optional(address),
       openingHours = _optional(openingHours),
       phone = _optional(phone),
       googleMapsUrl = _optional(googleMapsUrl) {
    if (googleMapsUrlError(this.googleMapsUrl) case final error?) {
      throw ArgumentError(error);
    }
    if (this.name.isEmpty) throw ArgumentError('El nombre es obligatorio.');
  }

  final String name;
  final String? description, address, openingHours, phone, googleMapsUrl;
  static String? _optional(String? value) =>
      value == null || value.trim().isEmpty ? null : value.trim();

  @override
  bool operator ==(Object other) =>
      other is BusinessFields &&
      name == other.name &&
      description == other.description &&
      address == other.address &&
      openingHours == other.openingHours &&
      phone == other.phone &&
      googleMapsUrl == other.googleMapsUrl;
  @override
  int get hashCode => Object.hash(
    name,
    description,
    address,
    openingHours,
    phone,
    googleMapsUrl,
  );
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

/// Validate locally without resolving, rewriting, or contacting the shared URL.
String? googleMapsUrlError(String? value) {
  final link = value?.trim();
  if (link == null || link.isEmpty) return null;
  const error = 'Pega un enlace válido de Google Maps desde Compartir.';
  if (RegExp(r'[\s\x00-\x1f\x7f\\]').hasMatch(link)) return error;
  final uri = Uri.tryParse(link);
  if (uri == null ||
      !{'https', 'http'}.contains(uri.scheme) ||
      uri.userInfo.isNotEmpty ||
      uri.hasPort) {
    return error;
  }
  final host = uri.host.toLowerCase();
  final path = uri.path;
  if (host == 'maps.app.goo.gl') {
    return RegExp(r'^/[A-Za-z0-9_-]+/?$').hasMatch(path) ? null : error;
  }
  if (host == 'goo.gl') {
    return RegExp(r'^/maps/[A-Za-z0-9_-]+/?$').hasMatch(path) ? null : error;
  }
  // Google Maps also shares full URLs on regional Google domains.
  final google = RegExp(
    r'^(www\.|maps\.)?google\.(com|[a-z]{2}|com\.[a-z]{2}|co\.[a-z]{2}|cat)$',
  );
  if (!google.hasMatch(host)) return error;
  if (host.startsWith('maps.') ||
      path == '/maps' ||
      path.startsWith('/maps/')) {
    return null;
  }
  return error;
}
