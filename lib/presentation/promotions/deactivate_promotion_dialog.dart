import 'package:flutter/material.dart';
import 'package:uuid/uuid.dart';
import '../../application/commands/promotions/promotion_command_service.dart';
import '../../application/commands/promotions/promotion_commands.dart';
import '../../domain/promotions/promotion.dart';

class DeactivatePromotionDialog extends StatefulWidget {
  const DeactivatePromotionDialog({
    required this.promotion,
    required this.commands,
    super.key,
  });
  final Promotion promotion;
  final PromotionCommandService commands;
  @override
  State<DeactivatePromotionDialog> createState() =>
      _DeactivatePromotionDialogState();
}

class _DeactivatePromotionDialogState extends State<DeactivatePromotionDialog> {
  late final _command = DeactivatePromotionCommand(
    operationId: const Uuid().v4(),
    occurredAt: DateTime.now().toUtc(),
    base: widget.promotion,
  );
  bool _deleting = false;
  String? _error;
  Future<void> _delete() async {
    if (_deleting) return;
    setState(() {
      _deleting = true;
      _error = null;
    });
    try {
      await widget.commands.execute(_command);
      if (!mounted) return;
      setState(() => _deleting = false);
      Navigator.of(context).pop(true);
    } catch (error) {
      if (!mounted) return;
      setState(() {
        _deleting = false;
        _error = error is PromotionConflict
            ? error.toString()
            : 'No se pudo eliminar. Vuelve a intentarlo.';
      });
    }
  }

  @override
  Widget build(BuildContext context) => PopScope(
    canPop: !_deleting,
    child: AlertDialog(
      scrollable: true,
      title: const Text('Eliminar promoción'),
      content: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text('¿Quieres eliminar “${widget.promotion.fields.name}”?'),
          const SizedBox(height: 12),
          const Text(
            'Se retirará de la lista de promociones activas y se conservará su historial. Los cupones emitidos conservarán su validez.',
          ),
          if (_error != null)
            Padding(
              padding: const EdgeInsets.only(top: 12),
              child: Text(_error!, key: const Key('delete_error')),
            ),
        ],
      ),
      actions: [
        TextButton(
          key: const Key('cancel_delete'),
          onPressed: _deleting ? null : () => Navigator.of(context).pop(),
          child: const Text('Cancelar'),
        ),
        FilledButton(
          key: const Key('confirm_delete'),
          onPressed: _deleting ? null : _delete,
          child: _deleting
              ? const SizedBox(
                  width: 18,
                  height: 18,
                  child: CircularProgressIndicator(strokeWidth: 2),
                )
              : const Text('Eliminar'),
        ),
      ],
    ),
  );
}
