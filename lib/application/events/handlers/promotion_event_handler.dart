import '../../../domain/promotions/promotion.dart';
import '../business_event.dart';
import '../payloads/promotion_created_payload.dart';
import '../payloads/promotion_updated_payload.dart';
import '../payloads/promotion_deactivated_payload.dart';
import '../projections/promotion_projection_store.dart';

class PromotionEventHandler {
  PromotionEventHandler(this.store);
  final PromotionProjectionStore store;
  Future<void> apply(BusinessEvent event) async {
    if (event.aggregateType != PromotionCreatedPayload.aggregateType ||
        (event.payloadVersion != 1 && event.payloadVersion != 2)) {
      throw const FormatException('Contrato no soportado.');
    }
    if (await store.alreadyApplied(event)) return;
    final current = await store.findById(event.aggregateId);
    switch (event.eventType) {
      case PromotionCreatedPayload.eventType:
        final payload = PromotionCreatedPayload.fromJson(
          event.payload,
          version: event.payloadVersion,
        );
        if (current != null || event.baseVersion != 0) {
          throw const PromotionConflict();
        }
        await store.insert(
          Promotion(
            id: event.aggregateId,
            benefitId: payload.benefitId,
            fields: payload.fields,
            active: true,
            version: 1,
            createdAt: event.occurredAt,
            updatedAt: event.occurredAt,
            createdEventId: event.eventId,
            lastEventId: event.eventId,
          ),
        );
      case PromotionUpdatedPayload.eventType:
        final payload = PromotionUpdatedPayload.fromJson(
          event.payload,
          version: event.payloadVersion,
        );
        _validate(
          current,
          event,
          payload.baseEventId,
          payload.benefitId,
          payload.before,
        );
        if (event.payloadVersion == 2 && payload.before == payload.after) {
          throw const FormatException('Edición sin cambios.');
        }
        await store.update(_next(current!, event, payload.after, true));
      case PromotionDeactivatedPayload.eventType:
        final payload = PromotionDeactivatedPayload.fromJson(
          event.payload,
          version: event.payloadVersion,
        );
        _validate(
          current,
          event,
          payload.baseEventId,
          payload.benefitId,
          payload.before,
        );
        await store.update(_next(current!, event, current.fields, false));
      default:
        throw const FormatException('Evento no soportado.');
    }
  }

  void _validate(
    Promotion? current,
    BusinessEvent event,
    String baseId,
    String benefitId,
    PromotionFields before,
  ) {
    if (current == null ||
        !current.active ||
        current.benefitId != benefitId ||
        current.version != event.baseVersion ||
        current.lastEventId != baseId ||
        current.fields != before) {
      throw const PromotionConflict();
    }
  }

  Promotion _next(
    Promotion current,
    BusinessEvent event,
    PromotionFields fields,
    bool active,
  ) => Promotion(
    id: current.id,
    benefitId: current.benefitId,
    fields: fields,
    active: active,
    version: current.version + 1,
    createdAt: current.createdAt,
    updatedAt: event.occurredAt,
    createdEventId: current.createdEventId,
    lastEventId: event.eventId,
  );
}
