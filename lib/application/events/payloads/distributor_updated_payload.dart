import '../../../domain/distributors/distributor.dart';
import 'distributor_payload.dart' as codec;

class DistributorUpdatedPayload {
  const DistributorUpdatedPayload({
    required this.baseEventId,
    required this.before,
    required this.after,
  });
  static const eventType = 'distributor_updated';
  static const version = 1;
  final String baseEventId;
  final DistributorFields before, after;
  factory DistributorUpdatedPayload.fromJson(Map<String, Object?> json) {
    codec.expectKeys(json, {'base_event_id', 'before', 'after'});
    return DistributorUpdatedPayload(
      baseEventId: codec.baseEventId(json),
      before: codec.fieldsFromJson(json['before']),
      after: codec.fieldsFromJson(json['after']),
    );
  }
  Map<String, Object?> toJson() => {
    'base_event_id': baseEventId,
    'before': codec.fieldsToJson(before),
    'after': codec.fieldsToJson(after),
  };
}
