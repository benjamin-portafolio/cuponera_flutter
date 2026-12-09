import '../../../domain/business/business_profile.dart';
import '../../events/business_event.dart';
import '../../events/local_event_store.dart';
import '../../events/payloads/business_profile_payload.dart';
import '../../events/projections/business_profile_projection_store.dart';
import '../local_command_context.dart';
import 'save_business_profile_command.dart';

class BusinessProfileCommandService {
  BusinessProfileCommandService({
    required this.events,
    required this.projection,
    required this.context,
  });
  final LocalEventStore events;
  final BusinessProfileProjectionStore projection;
  final LocalCommandContext context;

  Future<bool> execute(SaveBusinessProfileCommand command) =>
      events.atomic(() async {
        final base = command.base;
        final event = BusinessEvent(
          eventId: command.operationId,
          aggregateType: BusinessProfileCreatedPayload.aggregateType,
          aggregateId: BusinessProfile.id,
          eventType: base == null
              ? BusinessProfileCreatedPayload.eventType
              : BusinessProfileUpdatedPayload.eventType,
          deviceId: context.deviceId,
          operatorId: context.operatorId,
          occurredAt: command.occurredAt,
          baseVersion: base?.version ?? 0,
          payloadVersion: BusinessProfileCreatedPayload.version,
          payload: base == null
              ? BusinessProfileCreatedPayload(command.fields).toJson()
              : BusinessProfileUpdatedPayload(
                  baseEventId: base.lastEventId,
                  before: base.fields,
                  after: command.fields,
                ).toJson(),
        );
        if (await projection.alreadyApplied(event)) return true;
        final current = await projection.find();
        if (base == null
            ? current != null
            : current == null || !current.sameRevision(base)) {
          throw const BusinessProfileConflict();
        }
        if (base != null && base.fields == command.fields) return false;
        await events.appendAndApply(
          event,
          refs: [LocalEventRef.affects(event.aggregateType, event.aggregateId)],
        );
        return true;
      });
}
