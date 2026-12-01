import '../../../domain/distributors/distributor.dart';
import '../business_event.dart';
import '../payloads/distributor_created_payload.dart';
import '../payloads/distributor_updated_payload.dart';
import '../payloads/distributor_deactivated_payload.dart';
import '../projections/distributor_projection_store.dart';

class DistributorEventHandler {
  DistributorEventHandler(this.store);
  final DistributorProjectionStore store;
  Future<void> apply(BusinessEvent event) async {
    if (event.aggregateType != DistributorCreatedPayload.aggregateType ||
        event.payloadVersion != 1) {
      throw const FormatException('Contrato no soportado.');
    }
    if (await store.alreadyApplied(event)) return;
    final current = await store.findById(event.aggregateId);
    switch (event.eventType) {
      case DistributorCreatedPayload.eventType:
        final payload = DistributorCreatedPayload.fromJson(event.payload);
        if (current != null || event.baseVersion != 0) {
          throw const DistributorConflict();
        }
        await store.insert(
          Distributor(
            id: event.aggregateId,
            fields: payload.fields,
            active: true,
            version: 1,
            createdAt: event.occurredAt,
            updatedAt: event.occurredAt,
            createdEventId: event.eventId,
            lastEventId: event.eventId,
          ),
        );
      case DistributorUpdatedPayload.eventType:
        final payload = DistributorUpdatedPayload.fromJson(event.payload);
        _validate(current, event, payload.baseEventId, payload.before);
        if (payload.before == payload.after) {
          throw const FormatException('Edición sin cambios.');
        }
        await store.update(_next(current!, event, payload.after, true));
      case DistributorDeactivatedPayload.eventType:
        final payload = DistributorDeactivatedPayload.fromJson(event.payload);
        _validate(current, event, payload.baseEventId, payload.before);
        await store.update(_next(current!, event, current.fields, false));
      default:
        throw const FormatException('Evento no soportado.');
    }
  }

  void _validate(
    Distributor? current,
    BusinessEvent event,
    String baseId,
    DistributorFields before,
  ) {
    if (current == null ||
        !current.active ||
        current.version != event.baseVersion ||
        current.lastEventId != baseId ||
        current.fields != before) {
      throw const DistributorConflict();
    }
  }

  Distributor _next(
    Distributor current,
    BusinessEvent event,
    DistributorFields fields,
    bool active,
  ) => Distributor(
    id: current.id,
    fields: fields,
    active: active,
    version: current.version + 1,
    createdAt: current.createdAt,
    updatedAt: event.occurredAt,
    createdEventId: current.createdEventId,
    lastEventId: event.eventId,
  );
}
