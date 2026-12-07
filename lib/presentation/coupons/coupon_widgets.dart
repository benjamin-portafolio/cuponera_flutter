import 'package:flutter/material.dart';
import 'package:timezone/timezone.dart' as tz;
import '../../domain/coupons/coupon_browser.dart';
import '../../domain/coupons/coupon_validity.dart';

String couponDateTime(DateTime value) {
  final d = tz.TZDateTime.from(value, CouponValidity.location);
  String two(int n) => n.toString().padLeft(2, '0');
  return '${two(d.day)}/${two(d.month)}/${d.year} · ${two(d.hour)}:${two(d.minute)}';
}

class CouponStatusBadge extends StatelessWidget {
  const CouponStatusBadge(this.status, {super.key});
  final CouponViewStatus status;
  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    final (background, foreground, icon) = switch (status) {
      CouponViewStatus.available => (
        colors.tertiaryContainer,
        colors.onTertiaryContainer,
        Icons.check_circle_outline,
      ),
      CouponViewStatus.redeemed => (
        colors.primaryContainer,
        colors.onPrimaryContainer,
        Icons.task_alt,
      ),
      CouponViewStatus.expired => (
        colors.errorContainer,
        colors.onErrorContainer,
        Icons.event_busy_outlined,
      ),
      CouponViewStatus.upcoming => (
        colors.surfaceContainerHighest,
        colors.onSurfaceVariant,
        Icons.schedule,
      ),
    };
    return Semantics(
      label: 'Estado: ${status.label}',
      child: DecoratedBox(
        decoration: BoxDecoration(
          color: background,
          borderRadius: BorderRadius.circular(8),
        ),
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 5),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(icon, size: 16, color: foreground),
              const SizedBox(width: 5),
              Flexible(
                child: Text(
                  status.label,
                  style: TextStyle(color: foreground, fontSize: 12),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
