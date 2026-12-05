class RedeemCouponCommand {
  const RedeemCouponCommand({
    required this.operationId,
    required this.couponId,
    required this.occurredAt,
  });
  final String operationId, couponId;
  final DateTime occurredAt;
}
