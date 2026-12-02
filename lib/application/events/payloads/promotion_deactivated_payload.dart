import '../../../domain/promotions/promotion.dart';
import 'promotion_payload.dart' as codec;

class PromotionDeactivatedPayload {
  const PromotionDeactivatedPayload({
    required this.baseEventId,
    required this.benefitId,
    required this.before,
  });
  static const eventType = 'campaign_deactivated';
  static const version = 2;
  final String baseEventId, benefitId;
  final PromotionFields before;
  factory PromotionDeactivatedPayload.fromJson(
    Map<String, Object?> json, {
    int version = 2,
  }) {
    codec.expectKeys(json, {'benefit_id', 'base_event_id', 'before'});
    return PromotionDeactivatedPayload(
      baseEventId: codec.baseEventId(json),
      benefitId: codec.benefitId(json),
      before: codec.fieldsFromJson(json['before'], version: version),
    );
  }
  Map<String, Object?> toJson() => {
    'base_event_id': baseEventId,
    'benefit_id': benefitId,
    'before': codec.fieldsToJson(before),
  };
}
