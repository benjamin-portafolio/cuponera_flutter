import 'coupon_validity.dart';

enum CouponViewStatus {
  available('Disponible', 'Disponibles'),
  redeemed('Canjeado', 'Canjeados'),
  expired('Vencido', 'Vencidos'),
  upcoming('Aún no vigente', 'Aún no vigentes');

  const CouponViewStatus(this.label, this.plural);
  final String label, plural;
}

class CouponBrowseQuery {
  const CouponBrowseQuery({
    this.search = '',
    this.distributorId,
    this.promotionId,
    this.issuedFrom,
    this.issuedThrough,
    this.status,
    this.page = 0,
    this.pageSize = 20,
  });
  final String search;
  final String? distributorId, promotionId;
  final CouponDate? issuedFrom, issuedThrough;
  final CouponViewStatus? status;
  final int page, pageSize;

  void validate() {
    if (page < 0 || pageSize < 1 || pageSize > 100) {
      throw ArgumentError('Paginación inválida.');
    }
    if (issuedFrom != null &&
        issuedThrough != null &&
        issuedFrom!.compareTo(issuedThrough!) > 0) {
      throw ArgumentError(
        'La fecha final debe ser igual o posterior a la inicial.',
      );
    }
  }
}

class CouponFilterOption {
  const CouponFilterOption(this.id, this.name);
  final String id, name;
}

class CouponBrowseSummary {
  const CouponBrowseSummary({
    required this.available,
    required this.redeemed,
    required this.expired,
    required this.upcoming,
  });
  final int available, redeemed, expired, upcoming;
  int get total => available + redeemed + expired + upcoming;
  int count(CouponViewStatus? status) => switch (status) {
    null => total,
    CouponViewStatus.available => available,
    CouponViewStatus.redeemed => redeemed,
    CouponViewStatus.expired => expired,
    CouponViewStatus.upcoming => upcoming,
  };
}

class CouponInfo {
  const CouponInfo({
    required this.id,
    required this.folio,
    required this.batchId,
    required this.issuanceName,
    required this.distributor,
    required this.promotion,
    required this.benefit,
    required this.description,
    required this.terms,
    required this.issuedAt,
    required this.validity,
    this.redeemedAt,
  });
  final String id,
      folio,
      batchId,
      issuanceName,
      distributor,
      promotion,
      benefit,
      description,
      terms;
  final DateTime issuedAt;
  final CouponValidity validity;
  final DateTime? redeemedAt;

  CouponViewStatus statusAt(DateTime cutoff) {
    if (redeemedAt != null) return CouponViewStatus.redeemed;
    if (cutoff.isBefore(validity.validFrom)) return CouponViewStatus.upcoming;
    if (!cutoff.isBefore(validity.expiresAt)) return CouponViewStatus.expired;
    return CouponViewStatus.available;
  }
}

abstract interface class CouponReadSnapshot {
  DateTime get cutoff;
  DateTime? get nextChangeAt;
}

class CouponBrowsePage implements CouponReadSnapshot {
  CouponBrowsePage({
    required this.summary,
    required List<CouponInfo> items,
    required List<CouponFilterOption> distributors,
    required List<CouponFilterOption> promotions,
    required this.page,
    required this.pageSize,
    required this.matching,
    required this.cutoff,
    this.nextChangeAt,
  }) : items = List.unmodifiable(items),
       distributors = List.unmodifiable(distributors),
       promotions = List.unmodifiable(promotions);
  final CouponBrowseSummary summary;
  final List<CouponInfo> items;
  final List<CouponFilterOption> distributors, promotions;
  final int page, pageSize, matching;
  @override
  final DateTime cutoff;
  @override
  final DateTime? nextChangeAt;
}

class CouponDetailResult implements CouponReadSnapshot {
  const CouponDetailResult({
    required this.coupon,
    required this.cutoff,
    this.nextChangeAt,
  });
  final CouponInfo? coupon;
  @override
  final DateTime cutoff;
  @override
  final DateTime? nextChangeAt;
}

abstract interface class CouponBrowserRepository {
  Stream<CouponBrowsePage> watch(CouponBrowseQuery query);
  Stream<CouponDetailResult> watchCoupon(String couponId);
}
