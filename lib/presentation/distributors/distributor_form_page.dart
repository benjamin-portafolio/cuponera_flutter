import 'package:flutter/material.dart';
import 'package:uuid/uuid.dart';
import '../../app_services.dart';
import '../../application/events/business_event.dart';
import '../../application/commands/distributors/distributor_commands.dart';
import '../../domain/distributors/distributor.dart';

class DistributorFormPage extends StatefulWidget {
  const DistributorFormPage({
    required this.services,
    this.distributor,
    super.key,
  });
  final AppServices services;
  final Distributor? distributor;
  @override
  State<DistributorFormPage> createState() => _DistributorFormPageState();
}

class _DistributorFormPageState extends State<DistributorFormPage> {
  final _form = GlobalKey<FormState>();
  final _operationId = const Uuid().v4();
  final _newId = const Uuid().v4();
  DateTime? _occurredAt;
  late final _name = TextEditingController(
    text: widget.distributor?.fields.name,
  );
  late final _address = TextEditingController(
    text: widget.distributor?.fields.address,
  );
  late final _phone = TextEditingController(
    text: widget.distributor?.fields.phone,
  );
  late final _contact = TextEditingController(
    text: widget.distributor?.fields.contactName,
  );
  late final _notes = TextEditingController(
    text: widget.distributor?.fields.notes,
  );
  late final _duplicates = widget.services.distributors.watchActive();
  bool _saving = false;
  String? _error;
  @override
  void dispose() {
    for (final controller in [_name, _address, _phone, _contact, _notes]) {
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
      final fields = DistributorFields(
        name: _name.text,
        address: _address.text,
        phone: _phone.text,
        contactName: _contact.text,
        notes: _notes.text,
      );
      final base = widget.distributor;
      final command = base == null
          ? CreateDistributorCommand(
              operationId: _operationId,
              occurredAt: _occurredAt!,
              distributorId: _newId,
              fields: fields,
            )
          : UpdateDistributorCommand(
              operationId: _operationId,
              occurredAt: _occurredAt!,
              base: base,
              fields: fields,
            );
      final changed = await widget.services.commands.execute(command);
      if (!mounted) return;
      setState(() => _saving = false);
      Navigator.of(
        context,
      ).pop(changed ? 'Distribuidor guardado.' : 'Sin cambios.');
    } catch (error) {
      if (!mounted) return;
      setState(() {
        _saving = false;
        _error =
            error is DistributorConflict || error is OperationIdentityConflict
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
          widget.distributor == null
              ? 'Añadir distribuidor'
              : 'Editar distribuidor',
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
                      'Datos del distribuidor',
                      style: Theme.of(context).textTheme.headlineSmall,
                    ),
                    const SizedBox(height: 8),
                    const Text('Solo el nombre es obligatorio.'),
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
                    StreamBuilder<List<Distributor>>(
                      stream: _duplicates,
                      builder: (context, snapshot) {
                        final duplicate =
                            _name.text.trim().isNotEmpty &&
                            (snapshot.data ?? []).any(
                              (d) =>
                                  d.id != (widget.distributor?.id ?? _newId) &&
                                  d.fields.name.toLowerCase() ==
                                      _name.text.trim().toLowerCase(),
                            );
                        if (snapshot.hasError) {
                          return const Padding(
                            padding: EdgeInsets.only(top: 8),
                            child: Text(
                              'No se pudo comprobar si hay nombres similares. Puedes guardar.',
                            ),
                          );
                        }
                        return duplicate
                            ? const Padding(
                                padding: EdgeInsets.only(top: 8),
                                child: Text(
                                  'Ya hay un distribuidor con este nombre. Puedes guardarlo si corresponde a otro.',
                                  key: Key('duplicate_warning'),
                                ),
                              )
                            : const SizedBox.shrink();
                      },
                    ),
                    _field('address', 'Dirección', _address),
                    _field(
                      'phone',
                      'Teléfono',
                      _phone,
                      keyboard: TextInputType.phone,
                    ),
                    _field('contact', 'Persona de contacto', _contact),
                    _field('notes', 'Notas', _notes, lines: 3),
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
  }) => Padding(
    padding: const EdgeInsets.only(top: 20),
    child: TextFormField(
      key: Key(key),
      controller: controller,
      enabled: !_saving,
      keyboardType: keyboard,
      maxLines: lines,
      decoration: InputDecoration(
        labelText: label,
        border: const OutlineInputBorder(),
      ),
    ),
  );
}
