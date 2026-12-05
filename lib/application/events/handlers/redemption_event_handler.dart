import '../../../domain/redemption/coupon_redemption.dart';
import '../business_event.dart';
import '../payloads/redemption_payload.dart';
import '../projections/redemption_projection_store.dart';

class RedemptionEventHandler {
  RedemptionEventHandler(this.store);
  final RedemptionProjectionStore store;
  Future<void> apply(BusinessEvent event) async {
    switch (event.aggregateType) {
      case RedemptionPayload.aggregate:
        final payload = RedemptionPayload.fromEvent(event);
        if (await store.alreadyApplied(event)) return;
        final coupon = await store.loadCoupon(payload.couponId);
        if (coupon == null) throw const CouponRejected(CouponRejection.unknown);
        coupon.validate(event.occurredAt);
        await store.insertRedemption(event);
      default:
        throw const FormatException('Evento de canje no soportado.');
    }
  }
}
