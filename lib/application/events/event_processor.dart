import 'handlers/redemption_event_handler.dart';
import 'business_event.dart';
import 'handlers/business_profile_event_handler.dart';
import 'handlers/coupon_event_handler.dart';
import 'handlers/distributor_event_handler.dart';
import 'handlers/promotion_event_handler.dart';

class EventProcessor {
  EventProcessor(
    this.distributors, {
    this.promotions,
    this.coupons,
    this.business,
    this.redemption,
  });
  final RedemptionEventHandler? redemption;
  final DistributorEventHandler distributors;
  final PromotionEventHandler? promotions;
  final CouponEventHandler? coupons;
  final BusinessProfileEventHandler? business;
  Future<void> apply(BusinessEvent event) {
    switch (event.aggregateType) {
      case 'coupon':
        final handler = redemption;
        if (handler != null) return handler.apply(event);
      case 'business_profile':
        final handler = business;
        if (handler != null) return handler.apply(event);
      case 'distributor':
        return distributors.apply(event);
      case 'coupon_issuance':
        final couponHandler = coupons;
        if (couponHandler != null) return couponHandler.apply(event);
      case 'campaign':
        final handler = promotions;
        if (handler != null) return handler.apply(event);
    }
    throw const FormatException('Agregado no soportado.');
  }
}
