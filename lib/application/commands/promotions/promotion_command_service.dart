import '../../../domain/promotions/promotion.dart';
import '../../events/business_event.dart';
import '../../events/local_event_store.dart';
import '../../events/payloads/promotion_created_payload.dart';
import '../../events/payloads/promotion_updated_payload.dart';
import '../../events/payloads/promotion_deactivated_payload.dart';
import '../../events/projections/promotion_projection_store.dart';
import '../local_command_context.dart';
import 'promotion_commands.dart';

class PromotionCommandService {
  PromotionCommandService({
    required this.events,
    required this.projection,
    required this.context,
  });
  final LocalEventStore events;
  final PromotionProjectionStore projection;
  final LocalCommandContext context;

  /// Returns false for a validated edit with no changes.
  Future<bool> execute(PromotionCommand command) => events.atomic(() async {
    late final String id, type;
    late final int version;
    late final Map<String, Object?> payload;
    switch (command) {
      case CreatePromotionCommand():
        id = command.promotionId;
        type = PromotionCreatedPayload.eventType;
        version = 0;
        payload = PromotionCreatedPayload(
          benefitId: command.benefitId,
          fields: command.fields,
        ).toJson();
      case UpdatePromotionCommand():
        id = command.base.id;
        type = PromotionUpdatedPayload.eventType;
        version = command.base.version;
        payload = PromotionUpdatedPayload(
          baseEventId: command.base.lastEventId,
          benefitId: command.base.benefitId,
          before: command.base.fields,
          after: command.fields,
        ).toJson();
      case DeactivatePromotionCommand():
        id = command.base.id;
        type = PromotionDeactivatedPayload.eventType;
        version = command.base.version;
        payload = PromotionDeactivatedPayload(
          baseEventId: command.base.lastEventId,
          benefitId: command.base.benefitId,
          before: command.base.fields,
        ).toJson();
    }
    final event = BusinessEvent(
      eventId: command.operationId,
      aggregateType: PromotionCreatedPayload.aggregateType,
      aggregateId: id,
      eventType: type,
      deviceId: context.deviceId,
      operatorId: context.operatorId,
      occurredAt: command.occurredAt,
      baseVersion: version,
      payload: payload,
      payloadVersion: PromotionCreatedPayload.version,
    );
    // Recover a committed retry before checking a now-obsolete base.
    if (await projection.alreadyApplied(event)) return true;
    if (command is UpdatePromotionCommand ||
        command is DeactivatePromotionCommand) {
      final base = command is UpdatePromotionCommand
          ? command.base
          : (command as DeactivatePromotionCommand).base;
      final current = await projection.findById(id);
      if (current == null || !current.active || !current.sameRevision(base)) {
        throw const PromotionConflict();
      }
      if (command is UpdatePromotionCommand && command.fields == base.fields) {
        return false;
      }
    }
    await events.appendAndApply(
      event,
      refs: [LocalEventRef.affects(event.aggregateType, id)],
    );
    return true;
  });
}
