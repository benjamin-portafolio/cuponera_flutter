import '../business_event.dart';
import '../payloads/coupons_issued_payload.dart';
import '../projections/coupon_projection_store.dart';

class CouponEventHandler {
  CouponEventHandler(this.store);
  final CouponProjectionStore store;
  Future<void> apply(BusinessEvent event) async {
    final payload = CouponsIssuedPayload.fromEvent(event);
    if (await store.alreadyApplied(event)) return;
    await store.validateCatalogs(payload.issuance);
    await store.insert(payload.issuance);
  }
}
