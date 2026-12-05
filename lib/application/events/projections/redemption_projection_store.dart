import '../../../domain/redemption/coupon_redemption.dart';
import '../business_event.dart';

abstract interface class RedemptionProjectionStore {
  Future<bool> alreadyApplied(BusinessEvent event);
  Future<RedeemableCoupon?> loadCoupon(String couponId);
  Future<void> insertRedemption(BusinessEvent event);
}
