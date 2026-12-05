import 'package:drift/drift.dart';
import '../../../application/events/business_event.dart';
import '../../../application/events/projections/redemption_projection_store.dart';
import '../../../domain/redemption/coupon_redemption.dart';
import 'app_database.dart';
import 'drift_event_history.dart';

class DriftRedemptionProjectionStore
    implements RedemptionProjectionStore, RedemptionRepository {
  DriftRedemptionProjectionStore(this.db);
  final AppDatabase db;
  @override
  Future<bool> alreadyApplied(BusinessEvent event) =>
      DriftEventHistory(db).alreadyApplied(event);

  JoinedSelectStatement<HasResultSet, dynamic> _query() =>
      db.select(db.coupons).join([
        innerJoin(
          db.couponBatchPromotions,
          db.couponBatchPromotions.batchPromotionId.equalsExp(
            db.coupons.batchPromotionId,
          ),
        ),
        innerJoin(
          db.couponBatches,
          db.couponBatches.batchId.equalsExp(db.couponBatchPromotions.batchId),
        ),
        leftOuterJoin(
          db.redemptions,
          db.redemptions.couponId.equalsExp(db.coupons.couponId),
        ),
      ]);

  RedeemableCoupon _read(TypedResult row) {
    final c = row.readTable(db.coupons);
    final p = row.readTable(db.couponBatchPromotions);
    final b = row.readTable(db.couponBatches);
    final r = row.readTableOrNull(db.redemptions);
    if ((c.status == 'redeemed') != (r != null)) {
      throw StateError('El estado del canje es inconsistente.');
    }
    return RedeemableCoupon(
      id: c.couponId,
      batchId: b.batchId,
      promotion: p.campaignNameSnapshot,
      benefit: p.benefitNameSnapshot,
      description: p.benefitDescriptionSnapshot,
      terms: p.termsSnapshot,
      distributor: b.distributorNameSnapshot,
      validityLabel: b.validityLabelSnapshot,
      zone: b.timezoneSnapshot,
      validFrom: DateTime.fromMillisecondsSinceEpoch(b.validFrom, isUtc: true),
      expiresAt: DateTime.fromMillisecondsSinceEpoch(b.expiresAt, isUtc: true),
      redeemedAt: r == null
          ? null
          : DateTime.fromMillisecondsSinceEpoch(r.redeemedAt, isUtc: true),
    );
  }

  @override
  Future<RedeemableCoupon?> findByCode(String code) async {
    final query = _query()
      ..where(db.coupons.token.equals(parseCouponCode(code)));
    final row = await query.getSingleOrNull();
    return row == null ? null : _read(row);
  }

  @override
  Future<RedeemableCoupon?> loadCoupon(String couponId) async {
    final query = _query()..where(db.coupons.couponId.equals(couponId));
    final row = await query.getSingleOrNull();
    return row == null ? null : _read(row);
  }

  @override
  Future<void> insertRedemption(BusinessEvent event) async {
    await db
        .into(db.redemptions)
        .insert(
          RedemptionsCompanion.insert(
            couponId: event.aggregateId,
            eventId: event.eventId,
            redeemedAt: event.occurredAt.millisecondsSinceEpoch,
          ),
        );
    final count =
        await (db.update(db.coupons)..where(
              (c) =>
                  c.couponId.equals(event.aggregateId) &
                  c.status.equals('available'),
            ))
            .write(const CouponsCompanion(status: Value('redeemed')));
    if (count != 1) throw StateError('El cupón cambió durante el canje.');
  }
}
