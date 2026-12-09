import 'package:drift/drift.dart';
import '../../domain/coupons/coupon_repository.dart';
import '../../domain/coupons/issuance.dart';
import '../../domain/business/business_profile.dart' as domain;
import '../../domain/coupons/coupon_business_snapshot.dart';
import '../../domain/coupons/coupon_validity.dart';
import '../local/drift/app_database.dart';

class DriftCouponRepository implements CouponRepository {
  DriftCouponRepository(this.db);
  final AppDatabase db;
  @override
  Stream<List<CouponIssuance>> watchIssuances() =>
      (db.select(
        db.couponBatches,
      )..orderBy([(t) => OrderingTerm.desc(t.issuedAt)])).watch().asyncMap(
        (rows) async => [
          for (final id in rows.map((r) => r.issuanceId).toSet())
            await load(id),
        ],
      );
  @override
  Future<CouponIssuance> load(String id) => db.transaction(() async {
    final rows =
        await (db.select(db.couponBatches)
              ..where((t) => t.issuanceId.equals(id))
              ..orderBy([(t) => OrderingTerm.asc(t.position)]))
            .get();
    if (rows.isEmpty) throw StateError('La emisión no existe.');
    final first = rows.first;
    final batches = <IssuedBatch>[];
    for (final b in rows) {
      final ps =
          await (db.select(db.couponBatchPromotions)
                ..where((t) => t.batchId.equals(b.batchId))
                ..orderBy([(t) => OrderingTerm.asc(t.position)]))
              .get();
      final promotions = <IssuedPromotion>[];
      for (final p in ps) {
        final cs =
            await (db.select(db.coupons)
                  ..where((t) => t.batchPromotionId.equals(p.batchPromotionId))
                  ..orderBy([(t) => OrderingTerm.asc(t.position)]))
                .get();
        if (cs.length != p.issuedCount) {
          throw StateError('Cantidad de cupones inconsistente.');
        }
        promotions.add(
          IssuedPromotion(
            id: p.batchPromotionId,
            campaignId: p.campaignId,
            benefitId: p.benefitIdSnapshot,
            catalogEventId: p.catalogEventId,
            name: p.campaignNameSnapshot,
            benefit: p.benefitNameSnapshot,
            description: p.benefitDescriptionSnapshot,
            terms: p.termsSnapshot,
            coupons: cs
                .map(
                  (c) => IssuedCoupon(
                    id: c.couponId,
                    folio: c.folio,
                    code: c.token,
                  ),
                )
                .toList(),
          ),
        );
      }
      final batch = IssuedBatch(
        id: b.batchId,
        distributorId: b.distributorId,
        distributorName: b.distributorNameSnapshot,
        catalogEventId: b.catalogEventId,
        business: b.templateVersion == CouponIssuance.legacyTemplate
            ? null
            : CouponBusinessSnapshot(
                eventId: b.businessEventId!,
                fields: domain.BusinessFields(
                  name: b.businessNameSnapshot!,
                  description: b.businessDescriptionSnapshot,
                  address: b.businessAddressSnapshot,
                  openingHours: b.businessOpeningHoursSnapshot,
                  phone: b.businessPhoneSnapshot,
                  googleMapsUrl: b.businessGoogleMapsUrlSnapshot,
                ),
              ),
        promotions: promotions,
      );
      if (batch.total != b.issuedCount ||
          b.validFrom != first.validFrom ||
          b.expiresAt != first.expiresAt ||
          b.name != first.name ||
          b.paper != first.paper ||
          b.templateVersion != first.templateVersion) {
        throw StateError('Cabecera de emisión inconsistente.');
      }
      batches.add(batch);
    }
    return CouponIssuance(
      id: id,
      name: first.name,
      issuedAt: DateTime.fromMillisecondsSinceEpoch(
        first.issuedAt,
        isUtc: true,
      ),
      validity: CouponValidity.snapshot(
        CouponDate.parse(first.startDate),
        CouponDate.parse(first.endDate),
        validFrom: DateTime.fromMillisecondsSinceEpoch(
          first.validFrom,
          isUtc: true,
        ),
        expiresAt: DateTime.fromMillisecondsSinceEpoch(
          first.expiresAt,
          isUtc: true,
        ),
        label: first.validityLabelSnapshot,
      ),
      paper: CouponPaper.values.byName(first.paper),
      template: first.templateVersion,
      batches: batches,
    );
  });
}
