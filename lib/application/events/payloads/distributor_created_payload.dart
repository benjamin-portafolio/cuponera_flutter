import '../../../domain/distributors/distributor.dart';
import 'distributor_payload.dart';

class DistributorCreatedPayload {
  const DistributorCreatedPayload(this.fields);
  static const eventType = 'distributor_created';
  static const aggregateType = 'distributor';
  static const version = 1;
  final DistributorFields fields;
  factory DistributorCreatedPayload.fromJson(Map<String, Object?> json) =>
      DistributorCreatedPayload(fieldsFromJson(json));
  Map<String, Object?> toJson() => fieldsToJson(fields);
}
