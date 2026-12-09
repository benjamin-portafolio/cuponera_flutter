import '../../events/business_event.dart';
import '../../events/local_event_store.dart';
import '../../events/payloads/coupons_issued_payload.dart';
import '../local_command_context.dart';
import 'issue_coupons_command.dart';

class CouponCommandService {
  CouponCommandService({required this.events, required this.context});
  final LocalEventStore events;
  final LocalCommandContext context;
  Future<void> execute(IssueCouponsCommand command) async {
    final i = command.issuance;
    if (i.preview) throw ArgumentError('Una muestra no se puede emitir.');
    await events.appendAndApply(
      BusinessEvent(
        eventId: i.id,
        aggregateId: i.id,
        aggregateType: CouponsIssuedPayload.aggregateType,
        eventType: CouponsIssuedPayload.eventType,
        payloadVersion: CouponsIssuedPayload.versionFor(
          i.template,
          withGoogleMaps:
              i.batches.first.business?.fields.googleMapsUrl != null,
        ),
        deviceId: context.deviceId,
        operatorId: context.operatorId,
        occurredAt: i.issuedAt,
        baseVersion: 0,
        payload: CouponsIssuedPayload(i).toJson(),
      ),
      refs: [LocalEventRef.affects(CouponsIssuedPayload.aggregateType, i.id)],
    );
  }
}
