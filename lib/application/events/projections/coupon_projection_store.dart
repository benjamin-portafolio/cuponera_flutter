import '../../../domain/coupons/issuance.dart';
import '../business_event.dart';

abstract interface class CouponProjectionStore {
  Future<bool> alreadyApplied(BusinessEvent event);
  Future<void> validateCatalogs(CouponIssuance issuance);
  Future<void> insert(CouponIssuance issuance);
}
