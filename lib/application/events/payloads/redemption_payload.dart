import '../../../domain/coupons/issuance.dart';
import '../business_event.dart';

class RedemptionPayload {
  const RedemptionPayload(this.couponId);
  final String couponId;
  static const aggregate = 'coupon';
  static const eventType = 'coupon_redeemed';
  Map<String, Object?> toJson() => {'coupon_id': couponId};
  factory RedemptionPayload.fromEvent(BusinessEvent e) {
    validateOperation(e, aggregate, eventType, 'coupon_id');
    return RedemptionPayload(e.aggregateId);
  }
}

void validateOperation(
  BusinessEvent e,
  String aggregate,
  String type,
  String key,
) {
  exactKeys(e.payload, [key]);
  if (e.aggregateType != aggregate ||
      e.eventType != type ||
      e.payloadVersion != 1 ||
      e.baseVersion != 0 ||
      string(e.payload, key) != e.aggregateId ||
      e.eventId.trim().isEmpty ||
      e.aggregateId.trim().isEmpty) {
    throw const FormatException('Contrato de operación de cupón inválido.');
  }
}
