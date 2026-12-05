import 'package:flutter/material.dart';
import 'package:timezone/timezone.dart' as tz;
import 'package:uuid/uuid.dart';
import '../../application/commands/redemption/redemption_commands.dart';
import '../../application/commands/redemption/redemption_command_service.dart';
import '../../domain/coupons/coupon_validity.dart';
import '../../domain/redemption/coupon_redemption.dart';

enum CouponReviewResult { redeemed, scanAgain }

class CouponReviewPage extends StatefulWidget {
  const CouponReviewPage({
    required this.code,
    required this.repository,
    required this.commands,
    this.clock = DateTime.now,
    super.key,
  });
  final String code;
  final RedemptionRepository repository;
  final RedemptionCommandService commands;
  final DateTime Function() clock;
  @override
  State<CouponReviewPage> createState() => _CouponReviewPageState();
}

class _CouponReviewPageState extends State<CouponReviewPage> {
  RedeemableCoupon? _coupon;
  CouponRejected? _rejected;
  bool _loading = true, _busy = false;
  String? _error;
  RedeemCouponCommand? _attempt;
  @override
  void initState() {
    super.initState();
    _lookup();
  }

  Future<void> _lookup() async {
    setState(() {
      _loading = true;
      _error = null;
      _rejected = null;
    });
    try {
      final code = parseCouponCode(widget.code);
      final coupon = await widget.repository.findByCode(code);
      if (coupon == null) throw const CouponRejected(CouponRejection.unknown);
      coupon.validate(widget.clock().toUtc());
      if (mounted) setState(() => _coupon = coupon);
    } on CouponRejected catch (e) {
      if (mounted) setState(() => _rejected = e);
    } catch (_) {
      if (mounted) {
        setState(
          () =>
              _error = 'No se pudo consultar el cupón. Reintenta la consulta.',
        );
      }
    } finally {
      if (mounted) setState(() => _loading = false);
    }
  }

  Future<void> _confirm() async {
    if (_busy || _coupon == null) return;
    setState(() {
      _busy = true;
      _error = null;
    });
    _attempt ??= RedeemCouponCommand(
      operationId: const Uuid().v4(),
      couponId: _coupon!.id,
      occurredAt: widget.clock().toUtc(),
    );
    try {
      await widget.commands.redeem(_attempt!);
      if (mounted) Navigator.pop(context, CouponReviewResult.redeemed);
    } on CouponRejected catch (e) {
      if (mounted) setState(() => _rejected = e);
    } catch (_) {
      if (mounted) {
        setState(
          () => _error =
              'No se pudo confirmar el resultado del canje. Reintenta para comprobar y completar la misma operación.',
        );
      }
    } finally {
      if (mounted) setState(() => _busy = false);
    }
  }

  String _redemptionDate(DateTime at) {
    // Initialize bundled timezone data before reading the snapshot zone.
    CouponValidity.location;
    final d = tz.TZDateTime.from(
      at,
      tz.getLocation(_coupon?.zone ?? CouponValidity.zone),
    );
    String two(int n) => n.toString().padLeft(2, '0');
    return '${two(d.day)}/${two(d.month)}/${d.year} ${two(d.hour)}:${two(d.minute)} · ${d.location.name}';
  }

  @override
  Widget build(BuildContext context) => PopScope(
    canPop: !_busy,
    child: Scaffold(
      appBar: AppBar(title: const Text('Revisar cupón')),
      body: _loading
          ? const Center(child: CircularProgressIndicator())
          : Align(
              alignment: Alignment.topCenter,
              child: ConstrainedBox(
                constraints: const BoxConstraints(maxWidth: 600),
                child: ListView(
                  padding: const EdgeInsets.all(24),
                  children: [
                    if (_rejected case final rejection?) ...[
                      Icon(
                        rejection.reason == CouponRejection.redeemed
                            ? Icons.check_circle_outline
                            : Icons.error_outline,
                        size: 56,
                        color: Theme.of(context).colorScheme.error,
                      ),
                      const SizedBox(height: 16),
                      Text(
                        rejection.message,
                        style: Theme.of(context).textTheme.headlineSmall,
                      ),
                      if (rejection.redeemedAt case final at?)
                        Text('Canje registrado: ${_redemptionDate(at)}'),
                      const SizedBox(height: 24),
                      FilledButton(
                        onPressed: () => Navigator.pop(
                          context,
                          CouponReviewResult.scanAgain,
                        ),
                        child: const Text('Escanear otro'),
                      ),
                      TextButton(
                        onPressed: () => Navigator.pop(context),
                        child: const Text('Volver'),
                      ),
                    ] else if (_coupon case final coupon?) ...[
                      const Icon(Icons.local_offer_outlined, size: 48),
                      const SizedBox(height: 16),
                      Text(
                        coupon.benefit,
                        style: Theme.of(context).textTheme.headlineMedium,
                      ),
                      const SizedBox(height: 8),
                      Text(
                        coupon.promotion,
                        style: Theme.of(context).textTheme.titleMedium,
                      ),
                      if (coupon.description.isNotEmpty)
                        Padding(
                          padding: const EdgeInsets.only(top: 12),
                          child: Text(coupon.description),
                        ),
                      const SizedBox(height: 20),
                      Text(coupon.validityLabel),
                      Text('Distribuidor: ${coupon.distributor}'),
                      if (coupon.terms.isNotEmpty) ...[
                        const SizedBox(height: 20),
                        Text(
                          'Condiciones',
                          style: Theme.of(context).textTheme.titleSmall,
                        ),
                        Text(coupon.terms),
                      ],
                      const SizedBox(height: 24),
                      const Text(
                        'Al confirmar, este cupón quedará canjeado y no podrá volver a utilizarse.',
                      ),
                      const SizedBox(height: 16),
                      FilledButton.icon(
                        key: const Key('confirm_redemption'),
                        onPressed: _busy ? null : _confirm,
                        icon: const Icon(Icons.check),
                        label: Text(
                          _busy
                              ? 'Registrando canje…'
                              : _error == null
                              ? 'Confirmar canje'
                              : 'Reintentar canje',
                        ),
                      ),
                      TextButton(
                        onPressed: _busy ? null : () => Navigator.pop(context),
                        child: const Text('Cancelar'),
                      ),
                      if (_busy) const LinearProgressIndicator(),
                    ],
                    if (_error case final error?) ...[
                      Text(
                        error,
                        style: TextStyle(
                          color: Theme.of(context).colorScheme.error,
                        ),
                      ),
                      if (_coupon == null) ...[
                        FilledButton(
                          onPressed: _lookup,
                          child: const Text('Reintentar consulta'),
                        ),
                        TextButton(
                          onPressed: () => Navigator.pop(context),
                          child: const Text('Volver'),
                        ),
                      ],
                    ],
                  ],
                ),
              ),
            ),
    ),
  );
}
