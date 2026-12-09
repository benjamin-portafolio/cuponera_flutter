import '../distributors/distributor.dart';
import '../promotions/promotion.dart';
import 'coupon_validity.dart';
import '../business/business_profile.dart';
import 'coupon_business_snapshot.dart';

enum CouponPaper { letter, a4 }

int couponQuantity(String text) {
  if (!RegExp(r'^\d+$').hasMatch(text.trim())) {
    throw ArgumentError('Las cantidades deben ser enteros de cero o más.');
  }
  final value = int.tryParse(text.trim());
  if (value == null || value > IssuanceDraft.maxCoupons) {
    throw ArgumentError(
      'Máximo ${IssuanceDraft.maxCoupons} cupones por emisión.',
    );
  }
  return value;
}

class DistributorAllocation {
  DistributorAllocation(this.distributor, Map<String, int> quantities)
    : quantities = Map.unmodifiable(quantities);
  final Distributor distributor;
  final Map<String, int> quantities;
  int get total => quantities.values.fold(0, (a, b) => a + b);
}

class IssuanceDraft {
  IssuanceDraft({
    required String name,
    required this.validity,
    required List<Promotion> promotions,
    required List<DistributorAllocation> allocations,
    required this.paper,
    this.business,
    this.template = CouponIssuance.taqueriaTemplate,
  }) : name = name.trim(),
       promotions = List.unmodifiable(promotions),
       allocations = List.unmodifiable(allocations) {
    if (this.name.isEmpty) {
      throw ArgumentError('Escribe un nombre o referencia de emisión.');
    }
    if (![
      CouponIssuance.commercialTemplate,
      ...CouponIssuance.foldedTemplates,
    ].contains(template)) {
      throw ArgumentError('Selecciona una plantilla de cupón válida.');
    }
    final ids = promotions.map((p) => p.id).toSet();
    if (promotions.isEmpty ||
        ids.length != promotions.length ||
        promotions.any((p) => !p.active)) {
      throw ArgumentError('Selecciona promociones activas sin repetir.');
    }
    if (allocations.isEmpty ||
        allocations.map((a) => a.distributor.id).toSet().length !=
            allocations.length ||
        allocations.any((a) => !a.distributor.active)) {
      throw ArgumentError('Añade distribuidores activos sin repetir.');
    }
    for (final a in allocations) {
      if (a.quantities.keys.any((id) => !ids.contains(id)) ||
          a.quantities.values.any((n) => n < 0)) {
        throw ArgumentError('Cantidades o promociones inválidas.');
      }
    }
    if (total <= 0 || total > maxCoupons) {
      throw ArgumentError('Emite entre 1 y $maxCoupons cupones.');
    }
  }
  static const maxCoupons = 1000;
  final BusinessProfile? business;
  final String name;
  final CouponValidity validity;
  final List<Promotion> promotions;
  final List<DistributorAllocation> allocations;
  final CouponPaper paper;
  final String template;
  int get total => allocations.fold(0, (n, a) => n + a.total);
  int promotionTotal(String id) =>
      allocations.fold(0, (n, a) => n + (a.quantities[id] ?? 0));
}

/// Immutable persisted snapshots. PDF generation never consults the catalog.
class IssuedCoupon {
  const IssuedCoupon({
    required this.id,
    required this.folio,
    required this.code,
  });
  final String id, folio, code;
  // Leading zero is reserved for non-redeemable preview codes.
  static bool isCurrentCode(String code) =>
      RegExp(r'^[1-9][0-9]{11}$').hasMatch(code);
  static bool isLegacyCode(String code) =>
      RegExp(r'^CPN1:[0-9A-F]{32}$').hasMatch(code);
  Map<String, Object?> toJson() => {'id': id, 'folio': folio, 'code': code};
  factory IssuedCoupon.fromJson(Map<String, Object?> j) {
    exactKeys(j, ['id', 'folio', 'code']);
    final c = IssuedCoupon(
      id: string(j, 'id'),
      folio: string(j, 'folio'),
      code: string(j, 'code'),
    );
    if (!isCurrentCode(c.code) && !isLegacyCode(c.code)) {
      throw const FormatException('Código inválido.');
    }
    return c;
  }
}

class IssuedPromotion {
  IssuedPromotion({
    required this.id,
    required this.campaignId,
    required this.benefitId,
    required this.catalogEventId,
    required this.name,
    required this.benefit,
    required this.description,
    required this.terms,
    required List<IssuedCoupon> coupons,
  }) : coupons = List.unmodifiable(coupons);
  final String id,
      campaignId,
      benefitId,
      catalogEventId,
      name,
      benefit,
      description,
      terms;
  final List<IssuedCoupon> coupons;
  Map<String, Object?> toJson() => {
    'id': id,
    'campaign_id': campaignId,
    'benefit_id': benefitId,
    'catalog_event_id': catalogEventId,
    'name': name,
    'benefit': benefit,
    'description': description,
    'terms': terms,
    'coupons': coupons.map((c) => c.toJson()).toList(),
  };
  factory IssuedPromotion.fromJson(Map<String, Object?> j) {
    exactKeys(j, [
      'id',
      'campaign_id',
      'benefit_id',
      'catalog_event_id',
      'name',
      'benefit',
      'description',
      'terms',
      'coupons',
    ]);
    return IssuedPromotion(
      id: string(j, 'id'),
      campaignId: string(j, 'campaign_id'),
      benefitId: string(j, 'benefit_id'),
      catalogEventId: string(j, 'catalog_event_id'),
      name: string(j, 'name'),
      benefit: string(j, 'benefit'),
      description: string(j, 'description', empty: true),
      terms: string(j, 'terms', empty: true),
      coupons: objects(j, 'coupons').map(IssuedCoupon.fromJson).toList(),
    );
  }
}

class IssuedBatch {
  IssuedBatch({
    required this.id,
    required this.distributorId,
    required this.distributorName,
    required this.catalogEventId,
    required List<IssuedPromotion> promotions,
    this.business,
  }) : promotions = List.unmodifiable(promotions);
  final String id, distributorId, distributorName, catalogEventId;
  final List<IssuedPromotion> promotions;
  final CouponBusinessSnapshot? business;
  int get total => promotions.fold(0, (n, p) => n + p.coupons.length);
  Map<String, Object?> toJson() => {
    'id': id,
    'distributor_id': distributorId,
    'distributor_name': distributorName,
    'catalog_event_id': catalogEventId,
    'promotions': promotions.map((p) => p.toJson()).toList(),
    if (business != null) 'business': business!.toJson(),
  };
  factory IssuedBatch.fromJson(
    Map<String, Object?> j, {
    bool withBusiness = false,
    bool allowGoogleMaps = true,
  }) {
    exactKeys(j, [
      'id',
      'distributor_id',
      'distributor_name',
      'catalog_event_id',
      'promotions',
      if (withBusiness) 'business',
    ]);
    return IssuedBatch(
      id: string(j, 'id'),
      distributorId: string(j, 'distributor_id'),
      distributorName: string(j, 'distributor_name'),
      catalogEventId: string(j, 'catalog_event_id'),
      business: withBusiness
          ? CouponBusinessSnapshot.fromJson(
              j['business'],
              allowGoogleMaps: allowGoogleMaps,
            )
          : null,
      promotions: objects(
        j,
        'promotions',
      ).map(IssuedPromotion.fromJson).toList(),
    );
  }
}

class CouponIssuance {
  CouponIssuance({
    required this.id,
    required this.name,
    required this.issuedAt,
    required this.validity,
    required this.paper,
    required List<IssuedBatch> batches,
    this.preview = false,
    this.template = legacyTemplate,
  }) : batches = List.unmodifiable(batches) {
    if (id.isEmpty ||
        name.trim().isEmpty ||
        batches.isEmpty ||
        total < 1 ||
        total > IssuanceDraft.maxCoupons) {
      throw const FormatException('Emisión vacía o demasiado grande.');
    }
    void unique(Iterable<String> ids) {
      final list = ids.toList();
      if (list.any((s) => s.isEmpty) || list.toSet().length != list.length) {
        throw const FormatException('Identidades repetidas.');
      }
    }

    unique(batches.map((b) => b.id));
    unique(batches.map((b) => b.distributorId));
    final details = batches.expand((b) => b.promotions).toList();
    unique(details.map((p) => p.id));
    final coupons = details.expand((p) => p.coupons).toList();
    unique(coupons.map((c) => c.id));
    unique(coupons.map((c) => c.code));
    unique(coupons.map((c) => c.folio));
    if (!supportedTemplates.contains(template) ||
        (template != legacyTemplate &&
            (batches.first.business == null ||
                batches.any((b) => b.business != batches.first.business))) ||
        (template == legacyTemplate &&
            batches.any((b) => b.business != null))) {
      throw const FormatException(
        'Plantilla o datos del negocio inconsistentes.',
      );
    }
    for (final b in batches) {
      if (b.promotions.isEmpty) throw const FormatException('Lote vacío.');
      unique(b.promotions.map((p) => p.campaignId));
      if (b.promotions.any((p) => p.coupons.isEmpty)) {
        throw const FormatException('Detalle vacío.');
      }
    }
  }
  final String id, name;
  static const legacyTemplate = 'coupon-v1';
  static const commercialTemplate = 'coupon-commercial-v1';
  static const taqueriaLegacyTemplate = 'coupon-taqueria-folded-v1';
  static const taqueriaTemplate = 'coupon-taqueria-folded-v2';
  static const classicTemplate = 'coupon-classic-folded-v1';
  static const contemporaryTemplate = 'coupon-contemporary-folded-v1';
  static const selectableTemplates = [
    taqueriaTemplate,
    classicTemplate,
    contemporaryTemplate,
  ];
  static const foldedTemplates = [
    taqueriaLegacyTemplate,
    ...selectableTemplates,
  ];
  static const supportedTemplates = [
    legacyTemplate,
    commercialTemplate,
    ...foldedTemplates,
  ];
  static String templateName(String template) => switch (template) {
    taqueriaTemplate => 'Taquería',
    taqueriaLegacyTemplate => 'Taquería (3 por hoja)',
    classicTemplate => 'Clásica',
    contemporaryTemplate => 'Contemporánea',
    commercialTemplate => 'Comercial',
    _ => 'Original',
  };
  final String template;
  final DateTime issuedAt;
  final CouponValidity validity;
  final CouponPaper paper;
  final List<IssuedBatch> batches;
  final bool preview;
  int get total => batches.fold(0, (n, b) => n + b.total);
  Map<String, Object?> toJson() => {
    'name': name,
    'issued_at': issuedAt.millisecondsSinceEpoch,
    'start': validity.start.toString(),
    'end': validity.end.toString(),
    'valid_from': validity.validFrom.millisecondsSinceEpoch,
    'expires_at': validity.expiresAt.millisecondsSinceEpoch,
    'zone': CouponValidity.zone,
    'validity_label': validity.label,
    'paper': paper.name,
    'template': template,
    'batches': batches.map((b) => b.toJson()).toList(),
  };
  factory CouponIssuance.fromJson(
    String id,
    Map<String, Object?> j, {
    bool allowGoogleMaps = true,
  }) {
    exactKeys(j, [
      'name',
      'issued_at',
      'start',
      'end',
      'valid_from',
      'expires_at',
      'zone',
      'validity_label',
      'paper',
      'template',
      'batches',
    ]);
    final validity = CouponValidity(
      CouponDate.parse(string(j, 'start')),
      CouponDate.parse(string(j, 'end')),
    );
    if (j['zone'] != CouponValidity.zone ||
        j['valid_from'] != validity.validFrom.millisecondsSinceEpoch ||
        j['expires_at'] != validity.expiresAt.millisecondsSinceEpoch ||
        j['validity_label'] != validity.label ||
        !supportedTemplates.contains(j['template']) ||
        j['issued_at'] is! int) {
      throw const FormatException('Vigencia o plantilla inválida.');
    }
    return CouponIssuance(
      id: id,
      name: string(j, 'name'),
      issuedAt: DateTime.fromMillisecondsSinceEpoch(
        j['issued_at'] as int,
        isUtc: true,
      ),
      validity: validity,
      paper: CouponPaper.values.byName(string(j, 'paper')),
      template: string(j, 'template'),
      batches: objects(j, 'batches')
          .map(
            (b) => IssuedBatch.fromJson(
              b,
              withBusiness: j['template'] != legacyTemplate,
              allowGoogleMaps: allowGoogleMaps,
            ),
          )
          .toList(),
    );
  }
}

void exactKeys(Map<String, Object?> j, List<String> keys) {
  if (j.length != keys.length || !j.keys.toSet().containsAll(keys)) {
    throw const FormatException('Campos no admitidos.');
  }
}

String string(Map<String, Object?> j, String key, {bool empty = false}) {
  final v = j[key];
  if (v is! String || (!empty && v.trim().isEmpty)) {
    throw FormatException('Campo inválido: $key');
  }
  return v;
}

List<Map<String, Object?>> objects(Map<String, Object?> j, String key) {
  final v = j[key];
  if (v is! List) throw FormatException('Lista inválida: $key');
  return v.map((e) {
    if (e is! Map<String, Object?>) {
      throw const FormatException('Objeto inválido.');
    }
    return e;
  }).toList();
}

/// A validation rejection before commit; the complete transaction is rolled back.
class CouponCatalogConflict extends StateError {
  CouponCatalogConflict()
    : super(
        'Un distribuidor o una promoción cambió. Vuelve a seleccionarlos y revisa la vista previa antes de emitir.',
      );
}
