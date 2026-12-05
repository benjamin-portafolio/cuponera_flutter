import '../coupons/issuance.dart';

enum CouponRejection {
  malformed,
  sample,
  unknown,
  redeemed,
  notStarted,
  expired,
}

class CouponRejected implements Exception {
  const CouponRejected(this.reason, {this.redeemedAt});
  final CouponRejection reason;
  final DateTime? redeemedAt;
  String get message => switch (reason) {
    CouponRejection.malformed => 'Código no reconocido.',
    CouponRejection.sample => 'Este cupón es una muestra sin valor.',
    CouponRejection.unknown => 'Cupón no registrado en esta base.',
    CouponRejection.redeemed => 'Cupón ya canjeado.',
    CouponRejection.notStarted => 'Cupón aún no vigente.',
    CouponRejection.expired => 'Cupón vencido.',
  };
  @override
  String toString() => message;
}

String parseCouponCode(String value) {
  final code = value.trim();
  if (RegExp(r'^000000[0-9]{6}$').hasMatch(code) ||
      RegExp(r'^DEMO:[0-9A-F]{32}$').hasMatch(code)) {
    throw const CouponRejected(CouponRejection.sample);
  }
  if (!IssuedCoupon.isCurrentCode(code) && !IssuedCoupon.isLegacyCode(code)) {
    throw const CouponRejected(CouponRejection.malformed);
  }
  return code;
}

class RedeemableCoupon {
  const RedeemableCoupon({
    required this.id,
    required this.batchId,
    required this.promotion,
    required this.benefit,
    required this.description,
    required this.terms,
    required this.distributor,
    required this.validityLabel,
    required this.zone,
    required this.validFrom,
    required this.expiresAt,
    this.redeemedAt,
  });
  final String id,
      batchId,
      promotion,
      benefit,
      description,
      terms,
      distributor,
      validityLabel,
      zone;
  final DateTime validFrom, expiresAt;
  final DateTime? redeemedAt;
  void validate(DateTime now) {
    if (redeemedAt != null) {
      throw CouponRejected(CouponRejection.redeemed, redeemedAt: redeemedAt);
    }
    if (now.isBefore(validFrom)) {
      throw const CouponRejected(CouponRejection.notStarted);
    }
    if (!now.isBefore(expiresAt)) {
      throw const CouponRejected(CouponRejection.expired);
    }
  }
}

abstract interface class RedemptionRepository {
  Future<RedeemableCoupon?> findByCode(String code);
}
