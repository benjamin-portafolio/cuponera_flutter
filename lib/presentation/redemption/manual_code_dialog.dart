import 'package:flutter/material.dart';

Future<String?> enterCouponCode(BuildContext context) => showDialog<String>(
  context: context,
  builder: (_) => const _ManualCodeDialog(),
);

class _ManualCodeDialog extends StatefulWidget {
  const _ManualCodeDialog();
  @override
  State<_ManualCodeDialog> createState() => _ManualCodeDialogState();
}

class _ManualCodeDialogState extends State<_ManualCodeDialog> {
  final _text = TextEditingController();
  @override
  void dispose() {
    _text.dispose();
    super.dispose();
  }

  void _submit() {
    if (_text.text.trim().isNotEmpty) Navigator.pop(context, _text.text);
  }

  @override
  Widget build(BuildContext context) => AlertDialog(
    title: const Text('Ingresar código'),
    content: SizedBox(
      width: 380,
      child: TextField(
        key: const Key('manual_coupon_code'),
        controller: _text,
        autofocus: true,
        maxLength: 64,
        autocorrect: false,
        enableSuggestions: false,
        textInputAction: TextInputAction.done,
        onSubmitted: (_) => _submit(),
        decoration: const InputDecoration(
          labelText: 'Código del cupón',
          helperText:
              'Escribe los 12 dígitos impresos bajo las barras.\nEn cupones anteriores, usa el código completo de barras.',
          helperMaxLines: 3,
        ),
      ),
    ),
    actions: [
      TextButton(
        onPressed: () => Navigator.pop(context),
        child: const Text('Cancelar'),
      ),
      FilledButton(
        key: const Key('lookup_manual_coupon'),
        onPressed: _submit,
        child: const Text('Consultar'),
      ),
    ],
  );
}
