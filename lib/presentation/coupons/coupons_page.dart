import 'dart:async';
import 'package:flutter/material.dart';
import '../../domain/coupons/coupon_browser.dart';
import '../../domain/coupons/coupon_validity.dart';
import 'coupon_detail_page.dart';
import 'coupon_widgets.dart';

class CouponsPage extends StatefulWidget {
  const CouponsPage({required this.repository, this.active = true, super.key});
  final CouponBrowserRepository repository;
  final bool active;
  @override
  State<CouponsPage> createState() => _CouponsPageState();
}

class _CouponsPageState extends State<CouponsPage> with WidgetsBindingObserver {
  final _search = TextEditingController(),
      _from = TextEditingController(),
      _through = TextEditingController();
  Stream<CouponBrowsePage>? _stream;
  CouponBrowsePage? _lastData;
  String? _distributor, _promotion, _dateError;
  CouponViewStatus? _status;
  var _page = 0, _filters = false;
  Timer? _debounce;
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this);
    if (widget.active) {
      _stream = widget.repository.watch(const CouponBrowseQuery());
    }
  }

  @override
  void didUpdateWidget(CouponsPage oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.repository != widget.repository ||
        oldWidget.active != widget.active) {
      _debounce?.cancel();
      if (widget.active) {
        _apply(resetPage: false);
      } else {
        _stream = null;
      }
    }
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    if (state == AppLifecycleState.resumed && widget.active) {
      _apply(resetPage: false);
    }
  }

  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);
    _debounce?.cancel();
    _search.dispose();
    _from.dispose();
    _through.dispose();
    super.dispose();
  }

  void _apply({bool resetPage = true}) {
    _debounce?.cancel();
    CouponDate? from, through;
    String? error;
    try {
      from = _from.text.trim().isEmpty ? null : CouponDate.parse(_from.text);
      through = _through.text.trim().isEmpty
          ? null
          : CouponDate.parse(_through.text);
      if (from != null && through != null && from.compareTo(through) > 0) {
        throw ArgumentError(
          'La fecha final debe ser igual o posterior a la inicial.',
        );
      }
    } on ArgumentError catch (e) {
      error = e.message?.toString() ?? 'Usa dd/mm/aaaa.';
    }
    setState(() {
      _dateError = error;
      if (resetPage) _page = 0;
      _stream = error != null || !widget.active
          ? null
          : widget.repository.watch(
              CouponBrowseQuery(
                search: _search.text,
                distributorId: _distributor,
                promotionId: _promotion,
                issuedFrom: from,
                issuedThrough: through,
                status: _status,
                page: _page,
              ),
            );
    });
  }

  void _clear() {
    _search.clear();
    _from.clear();
    _through.clear();
    _distributor = null;
    _promotion = null;
    _status = null;
    _apply();
  }

  void _selectStatus(CouponViewStatus? status) {
    _status = status;
    _apply();
  }

  Future<void> _pickDate(TextEditingController controller) async {
    CouponDate? parsed;
    try {
      parsed = CouponDate.parse(controller.text);
    } on ArgumentError {
      /* Empty/unfinished input uses today. */
    }
    final today = CouponValidity.today(DateTime.now());
    final initial = parsed ?? today;
    final picked = await showDatePicker(
      context: context,
      initialDate: DateTime(initial.year, initial.month, initial.day),
      firstDate: DateTime(1900),
      lastDate: DateTime(2100, 12, 31),
    );
    if (picked == null || !mounted) return;
    controller.text = CouponDate(
      picked.year,
      picked.month,
      picked.day,
    ).toString();
    _apply();
  }

  Future<void> _open(CouponInfo c) async {
    await Navigator.of(context).push<void>(
      MaterialPageRoute(
        builder: (_) =>
            CouponDetailPage(repository: widget.repository, couponId: c.id),
      ),
    );
    if (mounted && widget.active) _apply(resetPage: false);
  }

  Widget _stat(String label, int count, CouponViewStatus? status) => Expanded(
    child: Semantics(
      selected: _status == status,
      button: true,
      child: Card.filled(
        margin: EdgeInsets.zero,
        color: _status == status
            ? Theme.of(context).colorScheme.primaryContainer
            : null,
        child: InkWell(
          borderRadius: BorderRadius.circular(12),
          onTap: () => _selectStatus(status),
          child: Padding(
            padding: const EdgeInsets.all(12),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  '$count',
                  key: Key('coupon_count_${status?.name ?? 'all'}'),
                  style: Theme.of(context).textTheme.headlineMedium,
                ),
                Text(label, style: Theme.of(context).textTheme.bodySmall),
              ],
            ),
          ),
        ),
      ),
    ),
  );
  Widget _options(
    String label,
    String key,
    List<CouponFilterOption> options,
    String? value,
    ValueChanged<String?> onChanged,
  ) {
    final repeated = <String, int>{};
    for (final o in options) {
      repeated.update(o.name, (n) => n + 1, ifAbsent: () => 1);
    }
    final seen = <String, int>{};
    return DropdownButtonFormField<String>(
      key: ValueKey('$key:${value ?? 'all'}'),
      initialValue: value,
      isExpanded: true,
      decoration: InputDecoration(
        labelText: label,
        border: const OutlineInputBorder(),
      ),
      items: [
        DropdownMenuItem(
          value: null,
          child: Text('Todos', key: Key('${key}_all')),
        ),
        for (final o in options)
          DropdownMenuItem(
            value: o.id,
            child: Text(
              repeated[o.name]! > 1
                  ? '${o.name} · registro ${seen.update(o.name, (n) => n + 1, ifAbsent: () => 1)}'
                  : o.name,
              overflow: TextOverflow.ellipsis,
            ),
          ),
      ],
      onChanged: onChanged,
    );
  }

  Widget _filterPanel(CouponBrowsePage? data) => Column(
    key: const ValueKey('coupon_filter_panel'),
    crossAxisAlignment: CrossAxisAlignment.start,
    children: [
      const SizedBox(height: 16),
      _options(
        'Distribuidor',
        'coupon_distributor',
        data?.distributors ?? [],
        _distributor,
        (v) {
          _distributor = v;
          _apply();
        },
      ),
      const SizedBox(height: 14),
      _options(
        'Promoción',
        'coupon_promotion',
        data?.promotions ?? [],
        _promotion,
        (v) {
          _promotion = v;
          _apply();
        },
      ),
      const SizedBox(height: 14),
      for (final field in [
        (_from, 'Emisión desde', 'coupon_from'),
        (_through, 'Emisión hasta', 'coupon_through'),
      ]) ...[
        TextField(
          key: Key(field.$3),
          controller: field.$1,
          keyboardType: TextInputType.datetime,
          decoration: InputDecoration(
            labelText: field.$2,
            hintText: 'dd/mm/aaaa',
            border: const OutlineInputBorder(),
            suffixIcon: IconButton(
              tooltip: 'Elegir ${field.$2.toLowerCase()}',
              onPressed: () => _pickDate(field.$1),
              icon: const Icon(Icons.calendar_month_outlined),
            ),
          ),
          onChanged: (_) {
            _debounce?.cancel();
            _debounce = Timer(const Duration(milliseconds: 350), _apply);
          },
          onSubmitted: (_) => _apply(),
        ),
        const SizedBox(height: 14),
      ],
      const Text('Fechas de emisión, no de canje.'),
      TextButton(onPressed: _clear, child: const Text('Limpiar filtros')),
    ],
  );
  @override
  Widget build(BuildContext context) => !widget.active
      ? const SizedBox.shrink()
      : StreamBuilder<CouponBrowsePage>(
          stream: _stream,
          builder: (context, snapshot) {
            final ready =
                _stream != null &&
                snapshot.hasData &&
                !snapshot.hasError &&
                snapshot.connectionState != ConnectionState.waiting;
            final data = ready ? snapshot.data : null;
            if (data != null) {
              _lastData = data;
              _page = data.page;
            }
            final filtersCount = [
              _distributor,
              _promotion,
              _from.text.isEmpty ? null : _from.text,
              _through.text.isEmpty ? null : _through.text,
            ].where((v) => v != null).length;
            return SafeArea(
              top: false,
              child: Align(
                alignment: Alignment.topCenter,
                child: ConstrainedBox(
                  constraints: const BoxConstraints(maxWidth: 800),
                  child: ListView(
                    key: const PageStorageKey('coupon_browser_scroll'),
                    padding: const EdgeInsets.all(16),
                    children: [
                      Text(
                        'Resumen de emisiones seleccionadas',
                        style: Theme.of(context).textTheme.titleSmall,
                      ),
                      if (data != null) ...[
                        const SizedBox(height: 4),
                        Text(
                          '${couponDateTime(data.cutoff)} · Horario del negocio',
                          style: Theme.of(context).textTheme.bodySmall,
                        ),
                        const SizedBox(height: 12),
                        Row(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            _stat('Emitidos', data.summary.total, null),
                            const SizedBox(width: 8),
                            _stat(
                              'Disponibles',
                              data.summary.available,
                              CouponViewStatus.available,
                            ),
                            const SizedBox(width: 8),
                            _stat(
                              'Canjeados',
                              data.summary.redeemed,
                              CouponViewStatus.redeemed,
                            ),
                          ],
                        ),
                        const SizedBox(height: 8),
                        Text(
                          '${data.summary.expired} vencidos · ${data.summary.upcoming} aún no vigentes',
                          style: Theme.of(context).textTheme.bodySmall,
                        ),
                      ],
                      const SizedBox(height: 20),
                      Row(
                        key: const ValueKey('coupon_search_row'),
                        crossAxisAlignment: CrossAxisAlignment.center,
                        children: [
                          Expanded(
                            child: TextField(
                              key: const Key('coupon_search'),
                              controller: _search,
                              decoration: InputDecoration(
                                hintText: 'Buscar folio, promoción…',
                                labelText: 'Buscar cupones',
                                prefixIcon: const Icon(Icons.search),
                                border: const OutlineInputBorder(),
                                suffixIcon: _search.text.isEmpty
                                    ? null
                                    : IconButton(
                                        tooltip: 'Limpiar búsqueda',
                                        onPressed: () {
                                          _search.clear();
                                          _apply();
                                        },
                                        icon: const Icon(Icons.close),
                                      ),
                              ),
                              onChanged: (_) {
                                _debounce?.cancel();
                                _debounce = Timer(
                                  const Duration(milliseconds: 300),
                                  _apply,
                                );
                              },
                              onSubmitted: (_) => _apply(),
                            ),
                          ),
                          const SizedBox(width: 8),
                          OutlinedButton(
                            onPressed: () =>
                                setState(() => _filters = !_filters),
                            child: Text(
                              'Filtros${filtersCount == 0 ? '' : ' ($filtersCount)'}',
                            ),
                          ),
                        ],
                      ),
                      if (_filters) _filterPanel(data ?? _lastData),
                      const SizedBox(height: 12),
                      Wrap(
                        spacing: 8,
                        runSpacing: 4,
                        children: [
                          ChoiceChip(
                            key: const Key('coupon_status_all'),
                            label: const Text('Todos'),
                            selected: _status == null,
                            onSelected: (_) => _selectStatus(null),
                          ),
                          for (final s in CouponViewStatus.values)
                            ChoiceChip(
                              key: Key('coupon_status_${s.name}'),
                              label: Text(s.plural),
                              selected: _status == s,
                              onSelected: (_) => _selectStatus(s),
                            ),
                        ],
                      ),
                      const SizedBox(height: 16),
                      if (_dateError != null)
                        Semantics(
                          liveRegion: true,
                          child: Text(
                            _dateError!,
                            key: const Key('coupon_date_error'),
                            style: TextStyle(
                              color: Theme.of(context).colorScheme.error,
                            ),
                          ),
                        )
                      else if (snapshot.hasError) ...[
                        const Text(
                          'No se pudieron consultar los cupones.',
                          key: Key('coupon_list_error'),
                        ),
                        TextButton(
                          onPressed: () => _apply(resetPage: false),
                          child: const Text('Reintentar'),
                        ),
                      ] else if (data == null)
                        const Center(
                          child: Padding(
                            padding: EdgeInsets.all(24),
                            child: CircularProgressIndicator(
                              key: Key('coupon_list_loading'),
                            ),
                          ),
                        )
                      else ...[
                        Semantics(
                          liveRegion: true,
                          child: Text(
                            '${data.matching} ${data.matching == 1 ? 'cupón' : 'cupones'} · Orden: folio',
                            key: const Key('coupon_matches'),
                          ),
                        ),
                        const SizedBox(height: 8),
                        if (data.items.isEmpty)
                          Padding(
                            padding: const EdgeInsets.symmetric(vertical: 24),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  data.distributors.isEmpty
                                      ? 'Aún no hay cupones emitidos.'
                                      : 'Sin resultados.',
                                  key: const Key('coupon_list_empty'),
                                ),
                                if (data.distributors.isNotEmpty)
                                  TextButton(
                                    onPressed: _clear,
                                    child: const Text(
                                      'Limpiar búsqueda y filtros',
                                    ),
                                  ),
                              ],
                            ),
                          ),
                        for (final c in data.items) ...[
                          const Divider(height: 1),
                          _couponRow(c, data.cutoff),
                        ],
                        if (data.matching > 0) ...[
                          const Divider(height: 1),
                          const SizedBox(height: 12),
                          Wrap(
                            alignment: WrapAlignment.spaceBetween,
                            crossAxisAlignment: WrapCrossAlignment.center,
                            spacing: 16,
                            runSpacing: 8,
                            children: [
                              Text(
                                '${data.page * data.pageSize + 1}–${data.page * data.pageSize + data.items.length} de ${data.matching}',
                                key: const Key('coupon_page_label'),
                              ),
                              Row(
                                mainAxisSize: MainAxisSize.min,
                                children: [
                                  IconButton(
                                    key: const Key('coupon_previous'),
                                    tooltip: 'Página anterior',
                                    onPressed: data.page == 0
                                        ? null
                                        : () {
                                            _page = data.page - 1;
                                            _apply(resetPage: false);
                                          },
                                    icon: const Icon(Icons.chevron_left),
                                  ),
                                  IconButton(
                                    key: const Key('coupon_next'),
                                    tooltip: 'Página siguiente',
                                    onPressed:
                                        (data.page + 1) * data.pageSize >=
                                            data.matching
                                        ? null
                                        : () {
                                            _page = data.page + 1;
                                            _apply(resetPage: false);
                                          },
                                    icon: const Icon(Icons.chevron_right),
                                  ),
                                ],
                              ),
                            ],
                          ),
                        ],
                      ],
                      const SizedBox(height: 24),
                      const Text(
                        'Información de esta base local · Consultar no consume cupones.',
                        style: TextStyle(fontSize: 12),
                      ),
                    ],
                  ),
                ),
              ),
            );
          },
        );
  Widget _couponRow(CouponInfo c, DateTime cutoff) {
    final status = c.statusAt(cutoff);
    return InkWell(
      key: ValueKey('coupon_${c.id}'),
      onTap: () => _open(c),
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Wrap(
              alignment: WrapAlignment.spaceBetween,
              spacing: 12,
              runSpacing: 8,
              crossAxisAlignment: WrapCrossAlignment.center,
              children: [
                Text(c.folio, style: Theme.of(context).textTheme.bodySmall),
                CouponStatusBadge(status),
              ],
            ),
            const SizedBox(height: 6),
            Text(c.benefit, style: Theme.of(context).textTheme.titleMedium),
            const SizedBox(height: 4),
            Text('${c.promotion} · ${c.distributor}'),
            const SizedBox(height: 4),
            Row(
              children: [
                Expanded(
                  child: Text(
                    status == CouponViewStatus.upcoming
                        ? 'Desde ${c.validity.start}'
                        : 'Hasta ${c.validity.end}',
                    style: Theme.of(context).textTheme.bodySmall,
                  ),
                ),
                const Icon(Icons.chevron_right, size: 18),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
