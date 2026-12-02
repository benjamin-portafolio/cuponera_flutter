import '../../../domain/coupons/issuance.dart';
import '../business_event.dart';

class CouponsIssuedPayload {
  const CouponsIssuedPayload(this.issuance);
  static const aggregateType = 'coupon_issuance',
      eventType = 'coupons_issued',
      version = 1;
  final CouponIssuance issuance;
  Map<String, Object?> toJson() => issuance.toJson();
  factory CouponsIssuedPayload.fromEvent(BusinessEvent e) {
    if (e.aggregateType != aggregateType ||
        e.eventType != eventType ||
        e.payloadVersion != version ||
        e.baseVersion != 0 ||
        e.aggregateId != e.eventId) {
      throw const FormatException('Contrato de emisión inválido.');
    }
    final issuance = CouponIssuance.fromJson(e.aggregateId, e.payload);
    if (issuance.issuedAt.millisecondsSinceEpoch !=
        e.occurredAt.millisecondsSinceEpoch) {
      throw const FormatException('Fecha de emisión inconsistente.');
    }
    return CouponsIssuedPayload(issuance);
  }
}
