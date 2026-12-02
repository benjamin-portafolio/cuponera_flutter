import '../../../domain/promotions/promotion.dart';
import 'promotion_payload.dart' as codec;

class PromotionUpdatedPayload {
  const PromotionUpdatedPayload({
    required this.baseEventId,
    required this.benefitId,
    required this.before,
    required this.after,
  });
  static const eventType = 'campaign_updated';
  static const version = 2;
  final String baseEventId, benefitId;
  final PromotionFields before, after;
  factory PromotionUpdatedPayload.fromJson(
    Map<String, Object?> json, {
    int version = 2,
  }) {
    codec.expectKeys(json, {'benefit_id', 'base_event_id', 'before', 'after'});
    return PromotionUpdatedPayload(
      baseEventId: codec.baseEventId(json),
      benefitId: codec.benefitId(json),
      before: codec.fieldsFromJson(json['before'], version: version),
      after: codec.fieldsFromJson(json['after'], version: version),
    );
  }
  Map<String, Object?> toJson() => {
    'base_event_id': baseEventId,
    'benefit_id': benefitId,
    'before': codec.fieldsToJson(before),
    'after': codec.fieldsToJson(after),
  };
}
