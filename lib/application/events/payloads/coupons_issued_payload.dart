import '../../../domain/coupons/issuance.dart';
import '../business_event.dart';

class CouponsIssuedPayload {
  const CouponsIssuedPayload(this.issuance);
  static const aggregateType = 'coupon_issuance',
      eventType = 'coupons_issued',
      version = 4;
  static int versionFor(String template) =>
      template == CouponIssuance.commercialTemplate ? 3 : version;
  final CouponIssuance issuance;
  Map<String, Object?> toJson() => issuance.toJson();
  factory CouponsIssuedPayload.fromEvent(BusinessEvent e) {
    if (e.aggregateType != aggregateType ||
        e.eventType != eventType ||
        (e.payloadVersion < 1 || e.payloadVersion > version) ||
        e.baseVersion != 0 ||
        e.aggregateId != e.eventId) {
      throw const FormatException('Contrato de emisión inválido.');
    }
    final issuance = CouponIssuance.fromJson(e.aggregateId, e.payload);
    final compatible = switch (e.payloadVersion) {
      1 || 2 => issuance.template == CouponIssuance.legacyTemplate,
      3 => issuance.template == CouponIssuance.commercialTemplate,
      4 => CouponIssuance.foldedTemplates.contains(issuance.template),
      _ => false,
    };
    if (!compatible) {
      throw const FormatException(
        'Plantilla incompatible con la versión de emisión.',
      );
    }
    for (final c
        in issuance.batches
            .expand((b) => b.promotions)
            .expand((p) => p.coupons)) {
      final valid = e.payloadVersion == 1
          ? IssuedCoupon.isLegacyCode(c.code)
          : IssuedCoupon.isCurrentCode(c.code) && c.folio == c.code;
      if (!valid) {
        throw const FormatException(
          'Código o folio incompatible con la versión de emisión.',
        );
      }
    }
    if (issuance.issuedAt.millisecondsSinceEpoch !=
        e.occurredAt.millisecondsSinceEpoch) {
      throw const FormatException('Fecha de emisión inconsistente.');
    }
    return CouponsIssuedPayload(issuance);
  }
}
