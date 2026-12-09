import 'package:flutter/material.dart';
import 'package:uuid/uuid.dart';
import '../../app_services.dart';
import '../../application/commands/business/save_business_profile_command.dart';
import '../../application/events/business_event.dart';
import '../../domain/business/business_profile.dart';

class BusinessProfilePage extends StatefulWidget {
  const BusinessProfilePage({required this.services, super.key});
  final AppServices services;
  @override
  State<BusinessProfilePage> createState() => _BusinessProfilePageState();
}

class _BusinessProfilePageState extends State<BusinessProfilePage> {
  late Future<BusinessProfile?> _profile = widget.services.businessProfile
      .watch()
      .first;
  int _generation = 0;
  void _reload() => setState(() {
    _generation++;
    _profile = widget.services.businessProfile.watch().first;
  });

  @override
  Widget build(BuildContext context) => FutureBuilder<BusinessProfile?>(
    future: _profile,
    builder: (context, snapshot) {
      if (snapshot.connectionState != ConnectionState.done) {
        return const Center(child: CircularProgressIndicator());
      }
      if (snapshot.hasError) {
        return Center(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              const Text('No se pudieron cargar los datos del negocio.'),
              TextButton(
                key: const Key('business_retry_load'),
                onPressed: _reload,
                child: const Text('Reintentar'),
              ),
            ],
          ),
        );
      }
      return _BusinessProfileForm(
        key: ValueKey(_generation),
        services: widget.services,
        initial: snapshot.data,
        onReload: _reload,
      );
    },
  );
}

class _BusinessProfileForm extends StatefulWidget {
  const _BusinessProfileForm({
    required this.services,
    required this.initial,
    required this.onReload,
    super.key,
  });
  final AppServices services;
  final BusinessProfile? initial;
  final VoidCallback onReload;
  @override
  State<_BusinessProfileForm> createState() => _BusinessProfileFormState();
}

class _BusinessProfileFormState extends State<_BusinessProfileForm> {
  final _form = GlobalKey<FormState>();
  late BusinessProfile? _base = widget.initial;
  late final _name = TextEditingController(text: _base?.fields.name);
  late final _description = TextEditingController(
    text: _base?.fields.description,
  );
  late final _address = TextEditingController(text: _base?.fields.address);
  late final _hours = TextEditingController(text: _base?.fields.openingHours);
  late final _phone = TextEditingController(text: _base?.fields.phone);
  late final _maps = TextEditingController(text: _base?.fields.googleMapsUrl);
  SaveBusinessProfileCommand? _pending;
  bool _saving = false;
  bool _conflict = false;
  String? _error, _notice;
  bool get _editable => !_saving && _pending == null && !_conflict;

  @override
  void dispose() {
    for (final c in [_name, _description, _address, _hours, _phone, _maps]) {
      c.dispose();
    }
    super.dispose();
  }

  void _fill(BusinessProfile profile) {
    _name.text = profile.fields.name;
    _description.text = profile.fields.description ?? '';
    _address.text = profile.fields.address ?? '';
    _hours.text = profile.fields.openingHours ?? '';
    _phone.text = profile.fields.phone ?? '';
    _maps.text = profile.fields.googleMapsUrl ?? '';
  }

  Future<void> _save() async {
    if (_saving || _conflict || !_form.currentState!.validate()) return;
    FocusScope.of(context).unfocus();
    _pending ??= SaveBusinessProfileCommand(
      operationId: const Uuid().v4(),
      occurredAt: DateTime.fromMillisecondsSinceEpoch(
        DateTime.now().toUtc().millisecondsSinceEpoch,
        isUtc: true,
      ),
      base: _base,
      fields: BusinessFields(
        name: _name.text,
        description: _description.text,
        address: _address.text,
        openingHours: _hours.text,
        phone: _phone.text,
        googleMapsUrl: _maps.text,
      ),
    );
    setState(() {
      _saving = true;
      _error = null;
      _notice = null;
    });
    try {
      final changed = await widget.services.businessCommands.execute(_pending!);
      final saved = await widget.services.businessProfile.watch().first;
      if (saved == null) throw StateError('No se encontró el perfil guardado.');
      if (!mounted) return;
      setState(() {
        _base = saved;
        _fill(saved);
        _pending = null;
        _saving = false;
        _notice = changed ? 'Datos del negocio guardados.' : 'Sin cambios.';
      });
    } catch (error) {
      if (!mounted) return;
      setState(() {
        _saving = false;
        _conflict =
            error is BusinessProfileConflict ||
            error is OperationIdentityConflict;
        _error = _conflict
            ? 'Los datos del negocio cambiaron. Recarga los datos guardados para revisarlos.'
            : 'No se pudo completar el guardado. Conservamos tus datos; reintenta guardar o recarga los datos guardados.';
      });
    }
  }

  Future<void> _reload() async {
    if (_saving) return;
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('¿Recargar datos guardados?'),
        content: const Text(
          'Se descartarán los cambios que no hayas guardado en esta pantalla.',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context, false),
            child: const Text('Cancelar'),
          ),
          FilledButton(
            key: const Key('business_confirm_reload'),
            onPressed: () => Navigator.pop(context, true),
            child: const Text('Recargar'),
          ),
        ],
      ),
    );
    if (confirmed == true && mounted) widget.onReload();
  }

  @override
  Widget build(BuildContext context) => SafeArea(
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
                  'Información del negocio',
                  style: Theme.of(context).textTheme.headlineSmall,
                ),
                const SizedBox(height: 8),
                const Text(
                  'Solo el nombre es obligatorio. Puedes editar estos datos cuando lo necesites.',
                ),
                const SizedBox(height: 24),
                TextFormField(
                  key: const Key('business_name'),
                  controller: _name,
                  enabled: _editable,
                  textCapitalization: TextCapitalization.words,
                  textInputAction: TextInputAction.next,
                  decoration: const InputDecoration(
                    labelText: 'Nombre del negocio *',
                    border: OutlineInputBorder(),
                  ),
                  validator: (value) => value == null || value.trim().isEmpty
                      ? 'El nombre es obligatorio.'
                      : null,
                  onChanged: (_) => setState(() => _notice = null),
                ),
                _field(
                  'business_description',
                  'Descripción',
                  _description,
                  lines: 3,
                ),
                _field('business_address', 'Dirección', _address, lines: 3),
                _field(
                  'business_hours',
                  'Horario de atención',
                  _hours,
                  lines: 2,
                  hint: 'Ej. Lun–sáb 9:00–18:00; domingo cerrado',
                ),
                _field(
                  'business_phone',
                  'Teléfono',
                  _phone,
                  keyboard: TextInputType.phone,
                ),
                _field(
                  'business_google_maps_url',
                  'Enlace de Google Maps',
                  _maps,
                  keyboard: TextInputType.url,
                  hint: 'Pega la liga de Compartir en Google Maps',
                  validator: googleMapsUrlError,
                ),
                if (_error != null)
                  Padding(
                    padding: const EdgeInsets.only(top: 16),
                    child: Text(
                      _error!,
                      key: const Key('business_save_error'),
                      style: TextStyle(
                        color: Theme.of(context).colorScheme.error,
                      ),
                    ),
                  ),
                if (_notice != null)
                  Padding(
                    padding: const EdgeInsets.only(top: 16),
                    child: Semantics(
                      liveRegion: true,
                      child: Text(_notice!, key: const Key('business_success')),
                    ),
                  ),
                const SizedBox(height: 24),
                Wrap(
                  spacing: 12,
                  runSpacing: 12,
                  alignment: WrapAlignment.end,
                  children: [
                    TextButton(
                      key: const Key('business_reload'),
                      onPressed: _saving ? null : _reload,
                      child: const Text('Recargar datos guardados'),
                    ),
                    FilledButton.icon(
                      key: const Key('business_save'),
                      onPressed: _saving || _conflict ? null : _save,
                      icon: _saving
                          ? const SizedBox(
                              width: 18,
                              height: 18,
                              child: CircularProgressIndicator(strokeWidth: 2),
                            )
                          : const Icon(Icons.save_outlined),
                      label: Text(
                        _saving
                            ? 'Guardando…'
                            : _pending != null && !_conflict
                            ? 'Reintentar guardar'
                            : 'Guardar',
                      ),
                    ),
                  ],
                ),
              ],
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
    int lines = 1,
    TextInputType? keyboard,
    String? hint,
    String? Function(String?)? validator,
  }) => Padding(
    padding: const EdgeInsets.only(top: 20),
    child: TextFormField(
      key: Key(key),
      controller: controller,
      enabled: _editable,
      maxLines: lines,
      keyboardType: keyboard,
      validator: validator,
      autocorrect: keyboard != TextInputType.url,
      enableSuggestions: keyboard != TextInputType.url,
      textCapitalization:
          keyboard == TextInputType.phone || keyboard == TextInputType.url
          ? TextCapitalization.none
          : TextCapitalization.sentences,
      onChanged: (_) => setState(() => _notice = null),
      decoration: InputDecoration(
        labelText: label,
        hintText: hint,
        border: const OutlineInputBorder(),
      ),
    ),
  );
}
