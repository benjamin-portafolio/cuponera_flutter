import 'dart:async';
import 'package:flutter/material.dart';
import '../../app_services.dart';
import '../../application/commands/coupons/issue_coupons_command.dart';
import '../../application/ports/coupon_pdf_exporter.dart';
import '../../application/events/business_event.dart';
import '../../domain/coupons/coupon_validity.dart';
import '../../domain/coupons/issuance.dart';
import '../../domain/distributors/distributor.dart';
import '../../domain/promotions/promotion.dart';
import '../../domain/business/business_profile.dart';
import '../../domain/coupons/coupon_business_snapshot.dart';
import '../business/business_profile_page.dart';
import 'coupon_pdf_page.dart';
import 'issued_coupons_page.dart';

class CouponConfigurationPage extends StatefulWidget {
  const CouponConfigurationPage({required this.services, super.key});
  final AppServices services;
  @override
  State<CouponConfigurationPage> createState() =>
      _CouponConfigurationPageState();
}

class _CouponConfigurationPageState extends State<CouponConfigurationPage> {
  final _form = GlobalKey<FormState>();
  final _name = TextEditingController();
  final _start = TextEditingController(
    text: CouponValidity.today(DateTime.now()).toString(),
  );
  final _end = TextEditingController();
  final _selected = <String, Promotion>{};
  final _distributors = <String, Distributor>{};
  final _cells = <String, Map<String, TextEditingController>>{};
  final _defaultQuantities = <String, TextEditingController>{};
  final _defaultErrors = <String, String>{};
  String? _defaultsMessage;
  late Stream<List<Promotion>> _promotions = widget.services.promotions
      .watchActive();
  late Stream<List<Distributor>> _catalog = widget.services.distributors
      .watchActive();
  CouponPaper _paper = CouponPaper.letter;
  String _template = CouponIssuance.taqueriaTemplate;
  bool _busy = false;
  bool _reviewing = false;
  String? _error;
  String? _previewSignature;
  IssueCouponsCommand? _attempt;
  String? _committed;
  BusinessProfile? _business;
  bool _businessLoading = true;
  bool _businessError = false;
  StreamSubscription<BusinessProfile?>? _businessSubscription;
  @override
  void initState() {
    super.initState();
    _listenBusiness();
  }

  void _listenBusiness() {
    _businessSubscription?.cancel();
    _businessSubscription = widget.services.businessProfile.watch().listen(
      (profile) {
        if (!mounted) return;
        setState(() {
          if (_business?.lastEventId != profile?.lastEventId) {
            _previewSignature = null;
          }
          _business = profile;
          _businessLoading = false;
          _businessError = false;
        });
      },
      onError: (Object _) {
        if (mounted) {
          setState(() {
            _businessError = true;
            _businessLoading = false;
            _previewSignature = null;
          });
        }
      },
    );
  }

  @override
  void dispose() {
    _businessSubscription?.cancel();
    _name.dispose();
    _start.dispose();
    _end.dispose();
    for (final c in _defaultQuantities.values) {
      c.dispose();
    }
    for (final row in _cells.values) {
      for (final c in row.values) {
        c.dispose();
      }
    }
    super.dispose();
  }

  TextEditingController _cell(String d, String p) =>
      (_cells[d] ??= <String, TextEditingController>{}).putIfAbsent(
        p,
        () => TextEditingController(text: '0'),
      );
  TextEditingController _defaultQuantity(String p) =>
      _defaultQuantities.putIfAbsent(p, () => TextEditingController(text: '0'));
  String? _quantityError(String? value) {
    try {
      couponQuantity(value ?? '');
      return null;
    } on ArgumentError {
      return 'Entero 0–1000';
    }
  }

  void _applyDefaults() {
    if (_selected.isEmpty || _distributors.isEmpty) return;
    final quantities = <String, int>{};
    final errors = <String, String>{};
    for (final p in _selected.keys) {
      final value = _defaultQuantity(p).text;
      final error = _quantityError(value);
      if (error != null) {
        errors[p] = error;
      } else {
        quantities[p] = couponQuantity(value);
      }
    }
    setState(() {
      _defaultErrors
        ..clear()
        ..addAll(errors);
      _defaultsMessage = null;
      if (errors.isNotEmpty) return;
      for (final d in _distributors.keys) {
        for (final p in quantities.entries) {
          _cell(d, p.key).text = '${p.value}';
        }
      }
      _previewSignature = null;
      _error = null;
      _defaultsMessage =
          'Cantidades aplicadas a ${_distributors.length} distribuidores.';
    });
  }

  void _changed() => setState(() {
    _previewSignature = null;
    _error = null;
    _defaultsMessage = null;
  });
  int _amount(String d, String p) => int.tryParse(_cell(d, p).text) ?? 0;
  int _rowTotal(String d) =>
      _selected.keys.fold(0, (n, p) => n + _amount(d, p));
  int _columnTotal(String p) =>
      _distributors.keys.fold(0, (n, d) => n + _amount(d, p));
  int get _total => _distributors.keys.fold(0, (n, d) => n + _rowTotal(d));
  String get _signature => [
    _name.text,
    _start.text,
    _end.text,
    _paper.name,
    _template,
    _business?.lastEventId ?? '',
    for (final p in _selected.values) '${p.id}:${p.lastEventId}',
    for (final d in _distributors.values)
      '${d.id}:${d.lastEventId}:${[for (final p in _selected.keys) _cell(d.id, p).text].join(',')}',
  ].join('|');
  IssuanceDraft _draft() => IssuanceDraft(
    business: _businessError || _businessLoading ? null : _business,
    name: _name.text,
    validity: CouponValidity(
      CouponDate.parse(_start.text),
      CouponDate.parse(_end.text),
    ),
    promotions: _selected.values.toList(),
    allocations: [
      for (final d in _distributors.values)
        DistributorAllocation(d, {
          for (final p in _selected.keys)
            p: couponQuantity(_cell(d.id, p).text),
        }),
    ],
    paper: _paper,
    template: _template,
  );
  Future<void> _date(TextEditingController controller) async {
    DateTime initial = CouponValidity.today(DateTime.now()).calendar;
    try {
      initial = CouponDate.parse(controller.text).calendar;
    } catch (_) {
      /* Empty/invalid input can be corrected with the calendar. */
    }
    final d = await showDatePicker(
      context: context,
      initialDate: initial,
      firstDate: DateTime(1900),
      lastDate: DateTime(2100, 12, 31),
    );
    if (d != null) {
      controller.text = CouponDate(d.year, d.month, d.day).toString();
      _changed();
    }
  }

  Future<void> _preview() async {
    if (!_form.currentState!.validate()) return;
    setState(() => _busy = true);
    try {
      final draft = _draft();
      final signature = _signature;
      final sample = buildIssuance(
        draft,
        PreviewCouponIdentityGenerator(),
        DateTime.now(),
        preview: true,
      );
      final bytes = await widget.services.couponPdf!.generate(sample);
      if (!mounted) return;
      await Navigator.of(context).push(
        MaterialPageRoute<void>(
          builder: (_) => CouponPdfPage(bytes: bytes, preview: true),
        ),
      );
      if (mounted) {
        setState(
          () => _previewSignature = signature == _signature && !_businessError
              ? signature
              : null,
        );
      }
    } catch (e) {
      if (mounted) setState(() => _error = _message(e));
    } finally {
      if (mounted) setState(() => _busy = false);
    }
  }

  String _message(Object e) {
    if (e is ArgumentError) return e.message.toString();
    if (e is CouponCatalogConflict) return e.message;
    if (e is CouponBusinessConflict) return e.message;
    if (e is CouponPdfLayoutException || e is OperationIdentityConflict) {
      return e.toString();
    }
    return 'No se pudo completar la operación. Conservamos los datos del intento para reintentar.';
  }

  Future<void> _emit() async {
    if (_busy || _reviewing || _committed != null) return;
    setState(() => _reviewing = true);
    try {
      if (_attempt == null) {
        if (!_form.currentState!.validate()) return;
        final draft = _draft();
        if (_previewSignature != _signature) {
          throw ArgumentError(
            'Abre la vista previa de esta configuración antes de emitir.',
          );
        }
        final yes = await showDialog<bool>(
          context: context,
          builder: (context) => AlertDialog(
            title: const Text('Revisar emisión'),
            content: SingleChildScrollView(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(draft.name),
                  Text('Negocio: ${draft.business?.fields.name ?? ''}'),
                  Text(
                    'Plantilla: ${CouponIssuance.templateName(draft.template)}',
                  ),
                  Text(draft.validity.label),
                  Text(
                    'Papel: ${draft.paper == CouponPaper.letter ? 'Carta' : 'A4'}',
                  ),
                  for (final a in draft.allocations)
                    if (a.total > 0)
                      Text('${a.distributor.fields.name}: ${a.total} cupones'),
                  for (final p in draft.promotions)
                    Text('${p.fields.name}: ${draft.promotionTotal(p.id)}'),
                  Text(
                    'Total: ${draft.total} cupones en ${draft.allocations.where((a) => a.total > 0).length} lotes.',
                  ),
                  const Text(
                    'Cada cupón concede una sola promoción y un solo uso. Los datos del negocio, condiciones y vigencias quedarán congelados. La entrega seguirá pendiente.',
                  ),
                ],
              ),
            ),
            actions: [
              TextButton(
                onPressed: () => Navigator.pop(context, false),
                child: const Text('Volver'),
              ),
              FilledButton(
                key: const Key('confirm_issue'),
                onPressed: () => Navigator.pop(context, true),
                child: const Text('Confirmar emisión'),
              ),
            ],
          ),
        );
        if (yes != true || !mounted) return;
        if (_previewSignature != _signature || _businessError) {
          throw CouponBusinessConflict();
        }
        _attempt = IssueCouponsCommand.prepare(
          draft,
          widget.services.couponIdentities!,
          DateTime.now(),
        );
      }
      setState(() {
        _reviewing = false;
        _busy = true;
        _error = null;
      });
      await widget.services.couponCommands!.execute(_attempt!);
      // execute returns only after commit. From here PDF failures never reissue.
      if (!mounted) return;
      setState(() => _committed = _attempt!.issuance.id);
      await _open(_committed!, generate: true);
    } catch (e) {
      if (mounted) {
        setState(() {
          _error = _message(e);
          if (e is CouponCatalogConflict) {
            _attempt = null;
            _previewSignature = null;
            _selected.clear();
            _distributors.clear();
          }
          if (e is CouponBusinessConflict) {
            _attempt = null;
            _previewSignature = null;
          }
        });
      }
    } finally {
      if (mounted) {
        setState(() {
          _busy = false;
          _reviewing = false;
        });
      }
    }
  }

  Future<void> _open(String id, {bool generate = false}) =>
      Navigator.of(context).push(
        MaterialPageRoute<void>(
          builder: (_) => IssuedCouponsPage(
            services: widget.services,
            issuanceId: id,
            generateOnOpen: generate,
          ),
        ),
      );
  void _new() => setState(() {
    _attempt = null;
    _committed = null;
    _previewSignature = null;
    _error = null;
    _name.clear();
    _end.clear();
    _start.text = CouponValidity.today(DateTime.now()).toString();
    _selected.clear();
    _distributors.clear();
    _defaultErrors.clear();
    _defaultsMessage = null;
    for (final c in _defaultQuantities.values) {
      c.dispose();
    }
    _defaultQuantities.clear();
    for (final row in _cells.values) {
      for (final c in row.values) {
        c.dispose();
      }
    }
    _cells.clear();
  });

  Widget _quantityDefaults() => Column(
    crossAxisAlignment: CrossAxisAlignment.start,
    children: [
      Text(
        'Cupones por distribuidor',
        style: Theme.of(context).textTheme.titleMedium,
      ),
      const Text('Cantidades base por promoción para esta emisión.'),
      const SizedBox(height: 12),
      Wrap(
        spacing: 16,
        runSpacing: 12,
        children: [
          for (final p in _selected.values)
            SizedBox(
              width: 240,
              child: TextField(
                key: Key('default_quantity_${p.id}'),
                controller: _defaultQuantity(p.id),
                keyboardType: TextInputType.number,
                decoration: InputDecoration(
                  labelText: p.fields.name,
                  helperText: 'Cupones por distribuidor',
                  errorText: _defaultErrors[p.id],
                ),
                // Staged defaults do not change the draft until applied.
                onChanged: (_) => setState(() {
                  _defaultErrors.remove(p.id);
                  _defaultsMessage = null;
                }),
              ),
            ),
        ],
      ),
      const SizedBox(height: 12),
      FilledButton.tonal(
        key: const Key('apply_default_quantities'),
        onPressed: _distributors.isEmpty ? null : _applyDefaults,
        child: const Text('Aplicar a seleccionados'),
      ),
      const Text('Reemplaza sus cantidades para esta emisión.'),
      if (_defaultsMessage != null)
        Semantics(
          liveRegion: true,
          child: Text(_defaultsMessage!, key: const Key('defaults_applied')),
        ),
      const SizedBox(height: 20),
    ],
  );

  Widget _distributionSection() => StreamBuilder<List<Distributor>>(
    stream: _catalog,
    builder: (context, s) {
      if (s.hasError) {
        return TextButton(
          onPressed: () => setState(
            () => _catalog = widget.services.distributors.watchActive(),
          ),
          child: const Text('Error de distribuidores. Reintentar'),
        );
      }
      if (!s.hasData) return const LinearProgressIndicator();
      final active = s.data!;
      final byId = {for (final d in active) d.id: d};
      final selectedCount = active
          .where((d) => _distributors.containsKey(d.id))
          .length;
      final allSelected = active.isNotEmpty && selectedCount == active.length;
      // Keep stale selections visible and removable. The command still checks
      // their original revisions atomically before it can emit any coupon.
      final visible = [
        ...active,
        for (final d in _distributors.values)
          if (!byId.containsKey(d.id)) d,
      ];
      return Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          if (_selected.isNotEmpty) _quantityDefaults(),
          Text(
            'Distribuidores activos',
            style: Theme.of(context).textTheme.titleMedium,
          ),
          if (active.isEmpty)
            const Text(
              'Añade distribuidores activos desde el menú → Distribuidores.',
            ),
          CheckboxListTile(
            key: const Key('select_all_distributors'),
            contentPadding: EdgeInsets.zero,
            controlAffinity: ListTileControlAffinity.leading,
            title: const Text('Seleccionar todos los activos'),
            tristate: true,
            value: allSelected ? true : (selectedCount == 0 ? false : null),
            onChanged: active.isEmpty
                ? null
                : (_) {
                    if (allSelected) {
                      _distributors.clear();
                    } else {
                      for (final d in active) {
                        _distributors.putIfAbsent(d.id, () => d);
                      }
                    }
                    _changed();
                  },
          ),
          Semantics(
            liveRegion: true,
            child: Text(
              '$selectedCount de ${active.length} activos seleccionados',
              key: const Key('selected_distributors_count'),
            ),
          ),
          const SizedBox(height: 12),
          Text(
            'Cantidades por distribuidor',
            style: Theme.of(context).textTheme.titleMedium,
          ),
          const Text(
            '0 no genera cupones. Usa enteros. Máximo 1.000 cupones por emisión.',
          ),
          if (visible.isNotEmpty)
            SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              child: DataTable(
                dataRowMinHeight: 56,
                dataRowMaxHeight: 100,
                columns: [
                  const DataColumn(label: Text('Distribuidor')),
                  for (final p in _selected.values)
                    DataColumn(
                      label: SizedBox(width: 140, child: Text(p.fields.name)),
                      numeric: true,
                    ),
                  const DataColumn(label: Text('Total'), numeric: true),
                ],
                rows: [
                  for (final d in visible)
                    DataRow(
                      key: ValueKey(d.id),
                      cells: [
                        DataCell(
                          SizedBox(
                            width: 220,
                            child: Row(
                              children: [
                                Checkbox(
                                  key: Key('select_distributor_${d.id}'),
                                  semanticLabel: d.fields.name,
                                  value: _distributors.containsKey(d.id),
                                  onChanged: (value) {
                                    if (value == true) {
                                      _distributors[d.id] = d;
                                    } else {
                                      _distributors.remove(d.id);
                                    }
                                    _changed();
                                  },
                                ),
                                Expanded(
                                  child: Text(
                                    _distributors.containsKey(d.id) &&
                                            (byId[d.id] == null ||
                                                !_distributors[d.id]!
                                                    .sameRevision(byId[d.id]!))
                                        ? '${d.fields.name}\nCambió en el catálogo; desmarca para revisar.'
                                        : d.fields.name,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                        for (final p in _selected.values)
                          DataCell(
                            SizedBox(
                              width: 130,
                              child: TextFormField(
                                key: Key('quantity_${d.id}_${p.id}'),
                                controller: _cell(d.id, p.id),
                                enabled: _distributors.containsKey(d.id),
                                keyboardType: TextInputType.number,
                                decoration: const InputDecoration(
                                  isDense: true,
                                ),
                                onChanged: (_) => _changed(),
                                validator: (value) =>
                                    _distributors.containsKey(d.id)
                                    ? _quantityError(value)
                                    : null,
                              ),
                            ),
                          ),
                        DataCell(
                          Text(
                            _distributors.containsKey(d.id)
                                ? '${_rowTotal(d.id)}'
                                : '—',
                          ),
                        ),
                      ],
                    ),
                  DataRow(
                    cells: [
                      const DataCell(Text('Totales')),
                      for (final p in _selected.keys)
                        DataCell(Text('${_columnTotal(p)}')),
                      DataCell(Text('$_total')),
                    ],
                  ),
                ],
              ),
            ),
          Text(
            'Total de esta emisión: $_total cupones',
            key: const Key('issuance_total'),
          ),
          if (_total > IssuanceDraft.maxCoupons)
            Text(
              'El total supera el máximo de 1.000 cupones por emisión.',
              style: TextStyle(color: Theme.of(context).colorScheme.error),
            ),
        ],
      );
    },
  );
  @override
  Widget build(BuildContext context) {
    if (widget.services.coupons == null) {
      return const Center(child: Text('Emisión no disponible.'));
    }
    return PopScope(
      canPop: !_busy,
      child: ListView(
        padding: const EdgeInsets.all(20),
        children: [
          Text(
            'Preparar emisión',
            style: Theme.of(context).textTheme.headlineSmall,
          ),
          const Text(
            'Vigencia común · America/Mexico_City. La caducidad incluye todo el día indicado.',
          ),
          const SizedBox(height: 16),
          if (_committed != null) ...[
            const Text(
              'Cupones emitidos correctamente. Entrega pendiente.',
              key: Key('issue_success'),
            ),
            FilledButton(
              onPressed: () => _open(_committed!),
              child: const Text('Consultar lotes y generar PDF'),
            ),
            TextButton(
              onPressed: _new,
              child: const Text('Preparar otra emisión'),
            ),
          ] else
            AbsorbPointer(
              absorbing: _busy || _reviewing || _attempt != null,
              child: Form(
                key: _form,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    if (_businessLoading)
                      const LinearProgressIndicator()
                    else if (_businessError)
                      TextButton(
                        onPressed: () {
                          setState(() => _businessLoading = true);
                          _listenBusiness();
                        },
                        child: const Text(
                          'No se pudieron cargar los datos del negocio. Reintentar',
                        ),
                      )
                    else ...[
                      Text(
                        _business == null
                            ? 'Guarda los datos del negocio antes de emitir cupones.'
                            : 'Negocio en el cupón: ${_business!.fields.name}',
                        key: const Key('coupon_business'),
                      ),
                      TextButton(
                        onPressed: () => Navigator.of(context).push(
                          MaterialPageRoute<void>(
                            builder: (_) =>
                                BusinessProfilePage(services: widget.services),
                          ),
                        ),
                        child: Text(
                          _business == null
                              ? 'Agregar datos del negocio'
                              : 'Editar datos del negocio',
                        ),
                      ),
                    ],
                    const SizedBox(height: 12),
                    TextFormField(
                      key: const Key('issuance_name'),
                      controller: _name,
                      onChanged: (_) => _changed(),
                      decoration: const InputDecoration(
                        labelText: 'Nombre o referencia de la emisión',
                      ),
                      validator: (v) => v == null || v.trim().isEmpty
                          ? 'Escribe una referencia.'
                          : null,
                    ),
                    const SizedBox(height: 12),
                    Wrap(
                      spacing: 16,
                      runSpacing: 12,
                      children: [
                        for (final entry in [
                          ('Inicio', _start, 'issuance_start'),
                          ('Caducidad', _end, 'issuance_end'),
                        ])
                          SizedBox(
                            width: 260,
                            child: TextFormField(
                              key: Key(entry.$3),
                              controller: entry.$2,
                              onChanged: (_) => _changed(),
                              decoration: InputDecoration(
                                labelText: entry.$1,
                                hintText: 'dd/mm/aaaa',
                                suffixIcon: IconButton(
                                  onPressed: () => _date(entry.$2),
                                  icon: const Icon(Icons.calendar_month),
                                ),
                              ),
                              validator: (v) {
                                try {
                                  CouponDate.parse(v ?? '');
                                  return null;
                                } catch (_) {
                                  return 'Fecha obligatoria: dd/mm/aaaa.';
                                }
                              },
                            ),
                          ),
                      ],
                    ),
                    const SizedBox(height: 20),
                    Text(
                      'Promociones comunes',
                      style: Theme.of(context).textTheme.titleMedium,
                    ),
                    const Text(
                      'Selecciona una o varias. Cada cupón corresponde a una sola promoción.',
                    ),
                    StreamBuilder<List<Promotion>>(
                      stream: _promotions,
                      builder: (context, s) {
                        if (s.hasError) {
                          return TextButton(
                            onPressed: () => setState(
                              () => _promotions = widget.services.promotions
                                  .watchActive(),
                            ),
                            child: const Text(
                              'Error de promociones. Reintentar',
                            ),
                          );
                        }
                        if (!s.hasData) return const LinearProgressIndicator();
                        if (s.data!.isEmpty) {
                          return const Text(
                            'Añade promociones activas desde el menú → Promociones.',
                          );
                        }
                        return Column(
                          children: [
                            for (final p in s.data!)
                              CheckboxListTile(
                                key: Key('select_promotion_${p.id}'),
                                contentPadding: EdgeInsets.zero,
                                title: Text(p.fields.name),
                                subtitle: Text(
                                  '${p.fields.benefitName}${p.fields.benefitDescription.isEmpty ? '' : '\n${p.fields.benefitDescription}'}\n${p.fields.terms.isEmpty ? 'Sin condiciones adicionales' : p.fields.terms}',
                                ),
                                value: _selected.containsKey(p.id),
                                onChanged: (v) {
                                  if (v == true) {
                                    _selected[p.id] = p;
                                  } else {
                                    _selected.remove(p.id);
                                  }
                                  _changed();
                                },
                              ),
                          ],
                        );
                      },
                    ),
                    const SizedBox(height: 20),
                    _distributionSection(),
                    const SizedBox(height: 16),
                    DropdownButtonFormField<String>(
                      key: const Key('coupon_template'),
                      initialValue: _template,
                      decoration: const InputDecoration(labelText: 'Plantilla'),
                      items: [
                        for (final template
                            in CouponIssuance.selectableTemplates)
                          DropdownMenuItem(
                            value: template,
                            child: Text(CouponIssuance.templateName(template)),
                          ),
                      ],
                      onChanged: (template) {
                        if (template != null) {
                          _template = template;
                          _changed();
                        }
                      },
                    ),
                    const SizedBox(height: 12),
                    DropdownButtonFormField<CouponPaper>(
                      initialValue: _paper,
                      decoration: const InputDecoration(labelText: 'Papel'),
                      items: const [
                        DropdownMenuItem(
                          value: CouponPaper.letter,
                          child: Text('Carta'),
                        ),
                        DropdownMenuItem(
                          value: CouponPaper.a4,
                          child: Text('A4'),
                        ),
                      ],
                      onChanged: (p) {
                        if (p != null) {
                          _paper = p;
                          _changed();
                        }
                      },
                    ),
                    Padding(
                      padding: const EdgeInsets.symmetric(vertical: 12),
                      child: Text(
                        '${_template == CouponIssuance.taqueriaTemplate ? 'Taquería: 4 cupones por hoja; pieza abierta de 190 × 60 mm, doblada de 95 × 60 mm.' : '${CouponIssuance.templateName(_template)}: 2 cupones por hoja; pieza abierta de 190 × 120 mm, doblada de 95 × 120 mm.'} '
                        'Imprime por un solo lado al 100 %. Recorta el contorno y dobla hacia atrás por el centro, dejando ambas caras impresas hacia fuera. '
                        'La vista previa valida que los textos quepan completos.',
                      ),
                    ),
                  ],
                ),
              ),
            ),
          if (_error != null)
            Padding(
              padding: const EdgeInsets.symmetric(vertical: 12),
              child: Text(
                _error!,
                key: const Key('issuance_error'),
                style: TextStyle(color: Theme.of(context).colorScheme.error),
              ),
            ),
          if (_busy) const LinearProgressIndicator(),
          if (_committed == null)
            Wrap(
              spacing: 12,
              runSpacing: 12,
              children: [
                OutlinedButton.icon(
                  key: const Key('preview_coupons'),
                  onPressed: _busy || _reviewing || _attempt != null
                      ? null
                      : _preview,
                  icon: const Icon(Icons.preview_outlined),
                  label: const Text('Vista previa'),
                ),
                FilledButton.icon(
                  key: const Key('issue_coupons'),
                  onPressed:
                      _busy ||
                          _reviewing ||
                          (_attempt == null && _previewSignature == null)
                      ? null
                      : _emit,
                  icon: const Icon(Icons.confirmation_number_outlined),
                  label: Text(
                    _attempt == null
                        ? 'Emitir cupones y generar PDF'
                        : 'Reintentar la misma emisión',
                  ),
                ),
              ],
            ),
          const Divider(height: 40),
          Text(
            'Emisiones guardadas',
            style: Theme.of(context).textTheme.titleLarge,
          ),
          StreamBuilder<List<CouponIssuance>>(
            stream: widget.services.coupons!.watchIssuances(),
            builder: (context, s) {
              if (s.hasError) {
                return TextButton(
                  onPressed: () => setState(() {}),
                  child: const Text('No se pudo consultar. Reintentar'),
                );
              }
              if (!s.hasData) return const LinearProgressIndicator();
              if (s.data!.isEmpty) {
                return const Text('Aún no hay lotes emitidos.');
              }
              return Column(
                children: [
                  for (final i in s.data!)
                    Card(
                      child: ListTile(
                        key: Key('issuance_${i.id}'),
                        title: Text(i.name),
                        subtitle: Text(
                          '${i.total} cupones · ${i.batches.length} lotes · ${i.validity.label}',
                        ),
                        trailing: const Icon(Icons.chevron_right),
                        onTap: () => _open(i.id),
                      ),
                    ),
                ],
              );
            },
          ),
        ],
      ),
    );
  }
}
