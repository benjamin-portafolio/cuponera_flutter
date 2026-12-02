import 'issuance.dart';

abstract interface class CouponRepository {
  Stream<List<CouponIssuance>> watchIssuances();
  Future<CouponIssuance> load(String issuanceId);
}
