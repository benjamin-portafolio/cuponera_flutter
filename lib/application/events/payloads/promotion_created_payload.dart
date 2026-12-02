import '../../../domain/promotions/promotion.dart';
import 'promotion_payload.dart' as codec;

class PromotionCreatedPayload {
  const PromotionCreatedPayload({
    required this.benefitId,
    required this.fields,
  });
  static const eventType = 'campaign_created';
  static const aggregateType = 'campaign';
  static const version = 2;
  final String benefitId;
  final PromotionFields fields;
  factory PromotionCreatedPayload.fromJson(
    Map<String, Object?> json, {
    int version = 2,
  }) {
    codec.expectKeys(json, {'benefit_id', 'fields'});
    return PromotionCreatedPayload(
      benefitId: codec.benefitId(json),
      fields: codec.fieldsFromJson(json['fields'], version: version),
    );
  }
  Map<String, Object?> toJson() => {
    'benefit_id': benefitId,
    'fields': codec.fieldsToJson(fields),
  };
}
