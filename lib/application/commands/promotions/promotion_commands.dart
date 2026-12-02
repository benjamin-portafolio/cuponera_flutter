import '../../../domain/promotions/promotion.dart';

/// Keep one operation identity and timestamp while retrying the same intention.
sealed class PromotionCommand {
  const PromotionCommand({required this.operationId, required this.occurredAt});
  final String operationId;
  final DateTime occurredAt;
}

class CreatePromotionCommand extends PromotionCommand {
  const CreatePromotionCommand({
    required super.operationId,
    required super.occurredAt,
    required this.promotionId,
    required this.benefitId,
    required this.fields,
  });
  final String promotionId, benefitId;
  final PromotionFields fields;
}

class UpdatePromotionCommand extends PromotionCommand {
  const UpdatePromotionCommand({
    required super.operationId,
    required super.occurredAt,
    required this.base,
    required this.fields,
  });
  final Promotion base;
  final PromotionFields fields;
}

class DeactivatePromotionCommand extends PromotionCommand {
  const DeactivatePromotionCommand({
    required super.operationId,
    required super.occurredAt,
    required this.base,
  });
  final Promotion base;
}
