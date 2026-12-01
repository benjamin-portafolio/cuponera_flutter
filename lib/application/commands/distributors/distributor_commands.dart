import '../../../domain/distributors/distributor.dart';

/// Keep one operation identity and timestamp while retrying the same intention.
sealed class DistributorCommand {
  const DistributorCommand({
    required this.operationId,
    required this.occurredAt,
  });
  final String operationId;
  final DateTime occurredAt;
}

class CreateDistributorCommand extends DistributorCommand {
  const CreateDistributorCommand({
    required super.operationId,
    required super.occurredAt,
    required this.distributorId,
    required this.fields,
  });
  final String distributorId;
  final DistributorFields fields;
}

class UpdateDistributorCommand extends DistributorCommand {
  const UpdateDistributorCommand({
    required super.operationId,
    required super.occurredAt,
    required this.base,
    required this.fields,
  });
  final Distributor base;
  final DistributorFields fields;
}

class DeactivateDistributorCommand extends DistributorCommand {
  const DeactivateDistributorCommand({
    required super.operationId,
    required super.occurredAt,
    required this.base,
  });
  final Distributor base;
}
