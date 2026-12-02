import 'package:flutter/material.dart';
import 'package:uuid/uuid.dart';
import '../../app_services.dart';
import '../../application/events/business_event.dart';
import '../../application/commands/promotions/promotion_commands.dart';
import '../../domain/promotions/promotion.dart';

class PromotionFormPage extends StatefulWidget {
  const PromotionFormPage({required this.services, this.promotion, super.key});
  final AppServices services;
  final Promotion? promotion;
  @override
  State<PromotionFormPage> createState() => _PromotionFormPageState();
}

class _PromotionFormPageState extends State<PromotionFormPage> {
  final _form = GlobalKey<FormState>();
  final _operationId = const Uuid().v4();
  final _newId = const Uuid().v4();
  DateTime? _occurredAt;
  late final _name = TextEditingController(text: widget.promotion?.fields.name);
  final _newBenefitId = const Uuid().v4();
  late final _benefit = TextEditingController(
    text: widget.promotion?.fields.benefitName,
  );
  late final _description = TextEditingController(
    text: widget.promotion?.fields.benefitDescription,
  );
  late final _terms = TextEditingController(
    text: widget.promotion?.fields.terms,
  );
  bool _saving = false;
  String? _error;
  @override
  void dispose() {
    for (final controller in [_name, _benefit, _description, _terms]) {
      controller.dispose();
    }
    super.dispose();
  }

  Future<void> _save() async {
    if (_saving || !_form.currentState!.validate()) return;
    FocusScope.of(context).unfocus();
    setState(() {
      _saving = true;
      _error = null;
    });
    _occurredAt ??= DateTime.now().toUtc();
    try {
      final fields = PromotionFields(
        name: _name.text,
        benefitName: _benefit.text,
        benefitDescription: _description.text,
        terms: _terms.text,
      );
      final base = widget.promotion;
      final command = base == null
          ? CreatePromotionCommand(
              operationId: _operationId,
              occurredAt: _occurredAt!,
              promotionId: _newId,
              benefitId: _newBenefitId,
              fields: fields,
            )
          : UpdatePromotionCommand(
              operationId: _operationId,
              occurredAt: _occurredAt!,
              base: base,
              fields: fields,
            );
      final changed = await widget.services.promotionCommands.execute(command);
      if (!mounted) return;
      setState(() => _saving = false);
      Navigator.of(
        context,
      ).pop(changed ? 'Promoción guardada.' : 'Sin cambios.');
    } catch (error) {
      if (!mounted) return;
      setState(() {
        _saving = false;
        _error =
            error is PromotionConflict || error is OperationIdentityConflict
            ? error.toString()
            : 'No se pudo guardar. Conservamos los datos; vuelve a intentarlo.';
      });
    }
  }

  @override
  Widget build(BuildContext context) => PopScope(
    canPop: !_saving,
    child: Scaffold(
      appBar: AppBar(
        title: Text(
          widget.promotion == null ? 'Añadir promoción' : 'Editar promoción',
        ),
        leading: IconButton(
          key: const Key('cancel_form'),
          tooltip: 'Cancelar',
          onPressed: _saving ? null : () => Navigator.of(context).pop(),
          icon: const Icon(Icons.close),
        ),
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(20),
          child: Center(
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 680),
              child: Form(
                key: _form,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    Text(
                      'Datos de la promoción',
                      style: Theme.of(context).textTheme.headlineSmall,
                    ),
                    const SizedBox(height: 8),
                    const Text(
                      'Nombre y beneficio son obligatorios. La descripción y las condiciones son opcionales.',
                    ),
                    const SizedBox(height: 24),
                    TextFormField(
                      key: const Key('name'),
                      controller: _name,
                      enabled: !_saving,
                      textCapitalization: TextCapitalization.words,
                      textInputAction: TextInputAction.next,
                      decoration: const InputDecoration(
                        labelText: 'Nombre *',
                        border: OutlineInputBorder(),
                      ),
                      validator: (value) =>
                          value == null || value.trim().isEmpty
                          ? 'El nombre es obligatorio.'
                          : null,
                      onChanged: (_) => setState(() {}),
                    ),
                    _field(
                      'benefit',
                      'Beneficio o producto ofrecido *',
                      _benefit,
                      required: true,
                    ),
                    _field(
                      'description',
                      'Descripción del beneficio: qué incluye',
                      _description,
                      lines: 3,
                    ),
                    _field(
                      'terms',
                      'Condiciones visibles para el cupón',
                      _terms,
                      lines: 3,
                    ),
                    if (_error != null)
                      Padding(
                        padding: const EdgeInsets.only(top: 16),
                        child: Text(
                          _error!,
                          key: const Key('save_error'),
                          style: TextStyle(
                            color: Theme.of(context).colorScheme.error,
                          ),
                        ),
                      ),
                    const SizedBox(height: 24),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.end,
                      children: [
                        TextButton(
                          onPressed: _saving
                              ? null
                              : () => Navigator.of(context).pop(),
                          child: const Text('Cancelar'),
                        ),
                        const SizedBox(width: 12),
                        FilledButton.icon(
                          key: const Key('save'),
                          onPressed: _saving ? null : _save,
                          icon: _saving
                              ? const SizedBox(
                                  width: 18,
                                  height: 18,
                                  child: CircularProgressIndicator(
                                    strokeWidth: 2,
                                  ),
                                )
                              : const Icon(Icons.check),
                          label: Text(_saving ? 'Guardando…' : 'Guardar'),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    ),
  );
  Widget _field(
    String key,
    String label,
    TextEditingController controller, {
    TextInputType? keyboard,
    int lines = 1,
    bool required = false,
  }) => Padding(
    padding: const EdgeInsets.only(top: 20),
    child: TextFormField(
      key: Key(key),
      controller: controller,
      enabled: !_saving,
      keyboardType: keyboard,
      maxLines: lines,
      validator: required
          ? (value) => value == null || value.trim().isEmpty
                ? 'El beneficio es obligatorio.'
                : null
          : null,
      decoration: InputDecoration(
        labelText: label,
        border: const OutlineInputBorder(),
      ),
    ),
  );
}
