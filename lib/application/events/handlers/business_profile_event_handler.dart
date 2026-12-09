import '../../../domain/business/business_profile.dart';
import '../business_event.dart';
import '../payloads/business_profile_payload.dart';
import '../projections/business_profile_projection_store.dart';

class BusinessProfileEventHandler {
  BusinessProfileEventHandler(this.store);
  final BusinessProfileProjectionStore store;
  Future<void> apply(BusinessEvent event) async {
    if (event.aggregateType != BusinessProfileCreatedPayload.aggregateType ||
        event.aggregateId != BusinessProfile.id ||
        !{1, 2}.contains(event.payloadVersion)) {
      throw const FormatException('Contrato de negocio no soportado.');
    }
    if (await store.alreadyApplied(event)) return;
    final current = await store.find();
    switch (event.eventType) {
      case BusinessProfileCreatedPayload.eventType:
        final payload = BusinessProfileCreatedPayload.fromJson(
          event.payload,
          version: event.payloadVersion,
        );
        if (current != null || event.baseVersion != 0) {
          throw const BusinessProfileConflict();
        }
        await store.insert(
          BusinessProfile(
            fields: payload.fields,
            version: 1,
            createdAt: event.occurredAt,
            updatedAt: event.occurredAt,
            createdEventId: event.eventId,
            lastEventId: event.eventId,
          ),
        );
      case BusinessProfileUpdatedPayload.eventType:
        final payload = BusinessProfileUpdatedPayload.fromJson(
          event.payload,
          version: event.payloadVersion,
        );
        if (current == null ||
            current.version != event.baseVersion ||
            current.lastEventId != payload.baseEventId ||
            current.fields != payload.before) {
          throw const BusinessProfileConflict();
        }
        if (payload.before == payload.after) {
          throw const FormatException('Edición sin cambios.');
        }
        await store.update(
          BusinessProfile(
            fields: payload.after,
            version: current.version + 1,
            createdAt: current.createdAt,
            updatedAt: event.occurredAt,
            createdEventId: current.createdEventId,
            lastEventId: event.eventId,
          ),
        );
      default:
        throw const FormatException('Evento de negocio no soportado.');
    }
  }
}
