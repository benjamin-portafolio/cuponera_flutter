import 'dart:async';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:mobile_scanner/mobile_scanner.dart';
import 'manual_code_dialog.dart';

class CouponScannerPage extends StatefulWidget {
  const CouponScannerPage({super.key});
  @override
  State<CouponScannerPage> createState() => _CouponScannerPageState();
}

class _CouponScannerPageState extends State<CouponScannerPage>
    with WidgetsBindingObserver {
  late final MobileScannerController _controller = MobileScannerController(
    formats: const [BarcodeFormat.code128],
    detectionSpeed: DetectionSpeed.noDuplicates,
  );
  bool _finished = false;
  bool _manual = false;
  bool get _supported =>
      kIsWeb ||
      [
        TargetPlatform.android,
        TargetPlatform.iOS,
        TargetPlatform.macOS,
      ].contains(defaultTargetPlatform);
  @override
  void initState() {
    super.initState();
    if (kIsWeb) {
      MobileScannerPlatform.instance.setWebBarcodeReader(
        WebBarcodeReader.zxingJs,
      );
      MobileScannerPlatform.instance.setBarcodeLibraryScriptUrl(
        Uri.base.resolve('vendor/zxing/zxing.min.js').toString(),
      );
    }
    WidgetsBinding.instance.addObserver(this);
  }

  Future<void> _stop() async {
    try {
      await _controller.stop();
    } catch (_) {
      /* No active camera. */
    }
  }

  Future<void> _start() async {
    try {
      await _controller.start();
    } catch (_) {
      /* Rendered by errorBuilder. */
    }
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    if (!_supported ||
        !_controller.value.hasCameraPermission ||
        _finished ||
        _manual) {
      return;
    }
    if (state == AppLifecycleState.resumed) {
      unawaited(_start());
    } else {
      unawaited(_stop());
    }
  }

  Future<void> _complete(String code) async {
    if (_finished || _manual) return;
    _finished = true;
    await _stop();
    if (mounted) Navigator.pop(context, code);
  }

  Future<void> _enterManually() async {
    if (_manual || _finished) return;
    _manual = true;
    await _stop();
    if (!mounted) return;
    final code = await enterCouponCode(context);
    _manual = false;
    if (!mounted) return;
    if (code != null) {
      await _complete(code);
    } else if (_supported) {
      await _start();
    }
  }

  @override
  void dispose() {
    _finished = true;
    WidgetsBinding.instance.removeObserver(this);
    unawaited(_controller.dispose());
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => Scaffold(
    appBar: AppBar(
      title: const Text('Escanear cupón'),
      actions: [
        if (_supported)
          ValueListenableBuilder<MobileScannerState>(
            valueListenable: _controller,
            builder: (context, state, _) => IconButton(
              tooltip: 'Linterna',
              onPressed: state.torchState == TorchState.unavailable
                  ? null
                  : () async {
                      try {
                        await _controller.toggleTorch();
                      } catch (_) {
                        /* Hardware unavailable. */
                      }
                    },
              icon: Icon(
                state.torchState == TorchState.on
                    ? Icons.flash_on
                    : Icons.flash_off,
              ),
            ),
          ),
      ],
    ),
    body: SafeArea(
      child: Column(
        children: [
          const Padding(
            padding: EdgeInsets.all(16),
            child: Text(
              'Coloca las barras dentro del recuadro. Escanear no canjea el cupón.',
            ),
          ),
          Expanded(
            child: _supported
                ? MobileScanner(
                    controller: _controller,
                    onDetect: (capture) {
                      if (_finished || _manual) return;
                      for (final barcode in capture.barcodes) {
                        final code = barcode.rawValue;
                        if (code != null && code.isNotEmpty) {
                          unawaited(_complete(code));
                          break;
                        }
                      }
                    },
                    errorBuilder: (context, error) => Center(
                      child: Padding(
                        padding: const EdgeInsets.all(24),
                        child: Column(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            const Icon(Icons.no_photography_outlined, size: 48),
                            const SizedBox(height: 16),
                            Text(
                              error.errorCode ==
                                      MobileScannerErrorCode.permissionDenied
                                  ? 'Permiso de cámara denegado. Habilita Cámara para Cuponera en los ajustes del dispositivo. En navegador, revisa también el permiso del sitio.'
                                  : 'No se pudo abrir la cámara. Puedes ingresar el código manualmente.',
                            ),
                            TextButton(
                              onPressed: _start,
                              child: const Text('Reintentar cámara'),
                            ),
                          ],
                        ),
                      ),
                    ),
                    overlayBuilder: (context, constraints) => IgnorePointer(
                      child: Center(
                        child: Container(
                          width: constraints.maxWidth * .85,
                          height: 140,
                          decoration: BoxDecoration(
                            border: Border.all(color: Colors.white, width: 3),
                            borderRadius: BorderRadius.circular(16),
                          ),
                        ),
                      ),
                    ),
                  )
                : const Center(
                    child: Text(
                      'La cámara no está disponible en esta plataforma. Ingresa el código manualmente.',
                    ),
                  ),
          ),
          Padding(
            padding: const EdgeInsets.all(16),
            child: Wrap(
              spacing: 12,
              children: [
                OutlinedButton.icon(
                  onPressed: _enterManually,
                  icon: const Icon(Icons.keyboard_outlined),
                  label: const Text('Ingresar código'),
                ),
                TextButton(
                  onPressed: () => Navigator.pop(context),
                  child: const Text('Cancelar'),
                ),
              ],
            ),
          ),
        ],
      ),
    ),
  );
}
