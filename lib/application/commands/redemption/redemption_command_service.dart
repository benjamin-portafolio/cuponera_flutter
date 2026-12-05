import '../../../domain/redemption/coupon_redemption.dart';
import '../../events/business_event.dart';
import '../../events/local_event_store.dart';
import '../../events/payloads/redemption_payload.dart';
import '../../events/projections/redemption_projection_store.dart';
import '../local_command_context.dart';
import 'redemption_commands.dart';

class RedemptionCommandService {
  RedemptionCommandService({
    required this.events,
    required this.projection,
    required this.context,
    DateTime Function()? clock,
  }) : clock = clock ?? DateTime.now;
  final LocalEventStore events;
  final RedemptionProjectionStore projection;
  final LocalCommandContext context;
  final DateTime Function() clock;

  Future<void> redeem(RedeemCouponCommand command) => events.atomic(() async {
    final event = _event(
      command.operationId,
      command.couponId,
      command.occurredAt,
      RedemptionPayload.aggregate,
      RedemptionPayload.eventType,
      RedemptionPayload(command.couponId).toJson(),
    );
    // Check the immutable operation before time/state: a lost success response
    // must remain successful even after expiration or later presentations.
    if (await projection.alreadyApplied(event)) return;
    final coupon = await projection.loadCoupon(command.couponId);
    if (coupon == null) throw const CouponRejected(CouponRejection.unknown);
    final now = clock().toUtc();
    coupon.validate(now);
    if (command.occurredAt.isAfter(now)) {
      throw const FormatException(
        'La fecha de confirmación está en el futuro.',
      );
    }
    await events.appendAndApply(
      event,
      refs: [LocalEventRef.affects(event.aggregateType, event.aggregateId)],
    );
  });

  BusinessEvent _event(
    String operation,
    String id,
    DateTime at,
    String aggregate,
    String type,
    Map<String, Object?> payload,
  ) => BusinessEvent(
    eventId: operation,
    aggregateId: id,
    aggregateType: aggregate,
    eventType: type,
    deviceId: context.deviceId,
    operatorId: context.operatorId,
    occurredAt: at.toUtc(),
    baseVersion: 0,
    payload: payload,
  );
}
