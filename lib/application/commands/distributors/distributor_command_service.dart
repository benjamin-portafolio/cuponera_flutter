import '../../../domain/distributors/distributor.dart';
import '../../events/business_event.dart';
import '../../events/local_event_store.dart';
import '../../events/payloads/distributor_created_payload.dart';
import '../../events/payloads/distributor_updated_payload.dart';
import '../../events/payloads/distributor_deactivated_payload.dart';
import '../../events/projections/distributor_projection_store.dart';
import '../local_command_context.dart';
import 'distributor_commands.dart';

class DistributorCommandService {
  DistributorCommandService({
    required this.events,
    required this.projection,
    required this.context,
  });
  final LocalEventStore events;
  final DistributorProjectionStore projection;
  final LocalCommandContext context;

  /// Returns false for a validated edit with no changes.
  Future<bool> execute(DistributorCommand command) => events.atomic(() async {
    late final String id, type;
    late final int version;
    late final Map<String, Object?> payload;
    switch (command) {
      case CreateDistributorCommand():
        id = command.distributorId;
        type = DistributorCreatedPayload.eventType;
        version = 0;
        payload = DistributorCreatedPayload(command.fields).toJson();
      case UpdateDistributorCommand():
        id = command.base.id;
        type = DistributorUpdatedPayload.eventType;
        version = command.base.version;
        payload = DistributorUpdatedPayload(
          baseEventId: command.base.lastEventId,
          before: command.base.fields,
          after: command.fields,
        ).toJson();
      case DeactivateDistributorCommand():
        id = command.base.id;
        type = DistributorDeactivatedPayload.eventType;
        version = command.base.version;
        payload = DistributorDeactivatedPayload(
          baseEventId: command.base.lastEventId,
          before: command.base.fields,
        ).toJson();
    }
    final event = BusinessEvent(
      eventId: command.operationId,
      aggregateId: id,
      eventType: type,
      deviceId: context.deviceId,
      operatorId: context.operatorId,
      occurredAt: command.occurredAt,
      baseVersion: version,
      payload: payload,
    );
    // Recover a committed retry before checking a now-obsolete base.
    if (await projection.alreadyApplied(event)) return true;
    if (command is UpdateDistributorCommand ||
        command is DeactivateDistributorCommand) {
      final base = command is UpdateDistributorCommand
          ? command.base
          : (command as DeactivateDistributorCommand).base;
      final current = await projection.findById(id);
      if (current == null || !current.active || !current.sameRevision(base)) {
        throw const DistributorConflict();
      }
      if (command is UpdateDistributorCommand &&
          command.fields == base.fields) {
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
