import '../../../domain/distributors/distributor.dart';
import 'distributor_payload.dart' as codec;

class DistributorDeactivatedPayload {
  const DistributorDeactivatedPayload({
    required this.baseEventId,
    required this.before,
  });
  static const eventType = 'distributor_deactivated';
  static const version = 1;
  final String baseEventId;
  final DistributorFields before;
  factory DistributorDeactivatedPayload.fromJson(Map<String, Object?> json) {
    codec.expectKeys(json, {'base_event_id', 'before'});
    return DistributorDeactivatedPayload(
      baseEventId: codec.baseEventId(json),
      before: codec.fieldsFromJson(json['before']),
    );
  }
  Map<String, Object?> toJson() => {
    'base_event_id': baseEventId,
    'before': codec.fieldsToJson(before),
  };
}
