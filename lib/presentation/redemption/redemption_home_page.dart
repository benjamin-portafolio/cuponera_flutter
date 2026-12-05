import 'package:flutter/material.dart';
import '../../app_services.dart';
import 'coupon_review_page.dart';
import 'coupon_scanner_page.dart';
import 'manual_code_dialog.dart';

class RedemptionHomePage extends StatefulWidget {
  const RedemptionHomePage({
    required this.services,
    this.scannerBuilder,
    this.clock = DateTime.now,
    super.key,
  });
  final AppServices services;
  final WidgetBuilder? scannerBuilder;
  final DateTime Function() clock;
  @override
  State<RedemptionHomePage> createState() => _RedemptionHomePageState();
}

class _RedemptionHomePageState extends State<RedemptionHomePage> {
  bool _busy = false;
  Future<void> _open({bool manual = false}) async {
    if (_busy) return;
    setState(() => _busy = true);
    var scanAgain = false;
    try {
      String? code;
      if (manual) {
        code = await enterCouponCode(context);
      } else {
        code = await Navigator.push<String>(
          context,
          MaterialPageRoute(
            builder: widget.scannerBuilder ?? (_) => const CouponScannerPage(),
          ),
        );
      }
      final scannedCode = code;
      if (scannedCode == null || !mounted) return;
      final result = await Navigator.push<CouponReviewResult>(
        context,
        MaterialPageRoute(
          builder: (_) => CouponReviewPage(
            code: scannedCode,
            repository: widget.services.redemptions!,
            commands: widget.services.redemptionCommands!,
            clock: widget.clock,
          ),
        ),
      );
      if (!mounted) return;
      if (result == CouponReviewResult.redeemed) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text('Cupón canjeado correctamente'),
            behavior: SnackBarBehavior.floating,
          ),
        );
      }
      scanAgain = result == CouponReviewResult.scanAgain;
    } finally {
      if (mounted) setState(() => _busy = false);
    }
    if (scanAgain && mounted) await _open();
  }

  @override
  Widget build(BuildContext context) {
    final available =
        widget.services.redemptions != null &&
        widget.services.redemptionCommands != null;
    return Center(
      child: SingleChildScrollView(
        padding: const EdgeInsets.all(24),
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 420),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(
                Icons.confirmation_number_outlined,
                size: 72,
                color: Theme.of(context).colorScheme.primary,
              ),
              const SizedBox(height: 24),
              Text(
                'Canjear un cupón',
                style: Theme.of(context).textTheme.headlineMedium,
              ),
              const SizedBox(height: 12),
              const Text(
                'Escanea las barras, revisa el beneficio y confirma el canje.',
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 32),
              SizedBox(
                width: double.infinity,
                child: FilledButton.icon(
                  key: const Key('scan_coupon'),
                  onPressed: _busy || !available ? null : _open,
                  icon: const Icon(Icons.document_scanner_outlined),
                  label: const Padding(
                    padding: EdgeInsets.symmetric(vertical: 14),
                    child: Text('Escanear cupón'),
                  ),
                ),
              ),
              const SizedBox(height: 12),
              TextButton.icon(
                key: const Key('enter_coupon_code'),
                onPressed: _busy || !available
                    ? null
                    : () => _open(manual: true),
                icon: const Icon(Icons.keyboard_outlined),
                label: const Text('Ingresar código manualmente'),
              ),
              if (!available)
                const Text('El canje no está disponible en esta sesión.'),
            ],
          ),
        ),
      ),
    );
  }
}
