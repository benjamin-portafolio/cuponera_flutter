import '../../../domain/business/business_profile.dart';

/// Retain the complete command, including identity, for a retry of this intent.
class SaveBusinessProfileCommand {
  const SaveBusinessProfileCommand({
    required this.operationId,
    required this.occurredAt,
    required this.base,
    required this.fields,
  });
  final String operationId;
  final DateTime occurredAt;
  final BusinessProfile? base;
  final BusinessFields fields;
}
