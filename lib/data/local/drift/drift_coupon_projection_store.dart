import '../../../application/events/business_event.dart';
import '../../../application/events/projections/coupon_projection_store.dart';
import '../../../domain/coupons/issuance.dart';
import 'app_database.dart';
import 'drift_event_history.dart';
import 'drift_distributor_projection_store.dart';
import 'drift_promotion_projection_store.dart';

class DriftCouponProjectionStore implements CouponProjectionStore {
  DriftCouponProjectionStore(this.db);
  final AppDatabase db;
  @override
  Future<bool> alreadyApplied(BusinessEvent e) =>
      DriftEventHistory(db).alreadyApplied(e);
  @override
  Future<void> validateCatalogs(CouponIssuance i) async {
    for (final b in i.batches) {
      final d = await DriftDistributorProjectionStore(
        db,
      ).findById(b.distributorId);
      if (d == null ||
          !d.active ||
          d.lastEventId != b.catalogEventId ||
          d.fields.name != b.distributorName) {
        throw CouponCatalogConflict();
      }
      for (final p in b.promotions) {
        final current = await DriftPromotionProjectionStore(
          db,
        ).findById(p.campaignId);
        if (current == null ||
            !current.active ||
            current.lastEventId != p.catalogEventId ||
            current.benefitId != p.benefitId ||
            current.fields.name != p.name ||
            current.fields.benefitName != p.benefit ||
            current.fields.benefitDescription != p.description ||
            current.fields.terms != p.terms) {
          throw CouponCatalogConflict();
        }
      }
    }
  }

  @override
  Future<void> insert(CouponIssuance i) async {
    for (var bi = 0; bi < i.batches.length; bi++) {
      final b = i.batches[bi];
      await db
          .into(db.couponBatches)
          .insert(
            CouponBatchesCompanion.insert(
              batchId: b.id,
              issuanceId: i.id,
              position: bi,
              name: i.name,
              distributorId: b.distributorId,
              distributorNameSnapshot: b.distributorName,
              catalogEventId: b.catalogEventId,
              issuedCount: b.total,
              issuedAt: i.issuedAt.millisecondsSinceEpoch,
              validFrom: i.validity.validFrom.millisecondsSinceEpoch,
              expiresAt: i.validity.expiresAt.millisecondsSinceEpoch,
              startDate: i.validity.start.toString(),
              endDate: i.validity.end.toString(),
              timezoneSnapshot: 'America/Mexico_City',
              validityLabelSnapshot: i.validity.label,
              paper: i.paper.name,
              templateVersion: 'coupon-v1',
              status: 'prepared',
            ),
          );
      for (var pi = 0; pi < b.promotions.length; pi++) {
        final p = b.promotions[pi];
        await db
            .into(db.couponBatchPromotions)
            .insert(
              CouponBatchPromotionsCompanion.insert(
                batchPromotionId: p.id,
                batchId: b.id,
                position: pi,
                campaignId: p.campaignId,
                benefitIdSnapshot: p.benefitId,
                catalogEventId: p.catalogEventId,
                campaignNameSnapshot: p.name,
                benefitNameSnapshot: p.benefit,
                benefitDescriptionSnapshot: p.description,
                termsSnapshot: p.terms,
                issuedCount: p.coupons.length,
              ),
            );
        await db.batch((batch) {
          batch.insertAll(db.coupons, [
            for (var ci = 0; ci < p.coupons.length; ci++)
              CouponsCompanion.insert(
                couponId: p.coupons[ci].id,
                batchPromotionId: p.id,
                position: ci,
                folio: p.coupons[ci].folio,
                token: p.coupons[ci].code,
                status: 'available',
              ),
          ]);
        });
      }
    }
  }
}
