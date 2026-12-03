import '../../../domain/coupons/issuance.dart';
import '../../../domain/coupons/coupon_business_snapshot.dart';
import '../../ports/coupon_identity_generator.dart';

class IssueCouponsCommand {
  const IssueCouponsCommand(this.issuance);
  final CouponIssuance issuance;

  /// Prepare ONCE, then retain the entire immutable command for retries.
  factory IssueCouponsCommand.prepare(
    IssuanceDraft draft,
    CouponIdentityGenerator generator,
    DateTime now,
  ) => IssueCouponsCommand(buildIssuance(draft, generator, now));
}

CouponIssuance buildIssuance(
  IssuanceDraft draft,
  CouponIdentityGenerator generator,
  DateTime now, {
  bool preview = false,
}) {
  if (draft.business == null) {
    throw ArgumentError(
      'Guarda los datos del negocio desde el menú antes de previsualizar o emitir cupones.',
    );
  }
  final business = CouponBusinessSnapshot.fromProfile(draft.business!);
  var index = 0;
  return CouponIssuance(
    id: generator.identity(),
    name: draft.name,
    issuedAt: DateTime.fromMillisecondsSinceEpoch(
      now.millisecondsSinceEpoch,
      isUtc: true,
    ),
    validity: draft.validity,
    paper: draft.paper,
    preview: preview,
    template: CouponIssuance.commercialTemplate,
    batches: [
      for (final a in draft.allocations)
        if (a.total > 0)
          IssuedBatch(
            id: generator.identity(),
            distributorId: a.distributor.id,
            distributorName: a.distributor.fields.name,
            catalogEventId: a.distributor.lastEventId,
            business: business,
            promotions: [
              for (final p in draft.promotions)
                if ((a.quantities[p.id] ?? 0) > 0)
                  IssuedPromotion(
                    id: generator.identity(),
                    campaignId: p.id,
                    benefitId: p.benefitId,
                    catalogEventId: p.lastEventId,
                    name: p.fields.name,
                    benefit: p.fields.benefitName,
                    description: p.fields.benefitDescription,
                    terms: p.fields.terms,
                    coupons: List.generate(a.quantities[p.id]!, (_) {
                      final id = generator.identity();
                      final code = generator.code();
                      index++;
                      return IssuedCoupon(
                        id: id,
                        folio: preview
                            ? 'MUESTRA-${index.toString().padLeft(4, '0')}'
                            : code,
                        code: code,
                      );
                    }),
                  ),
            ],
          ),
    ],
  );
}

class PreviewCouponIdentityGenerator implements CouponIdentityGenerator {
  int _i = 0;
  @override
  String identity() => 'sample-${++_i}';
  @override
  String code() => '000000${_i.toString().padLeft(6, '0')}';
}
