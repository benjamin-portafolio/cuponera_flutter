import 'package:flutter/material.dart';
import '../../domain/coupons/coupon_browser.dart';
import 'coupon_widgets.dart';

class CouponDetailPage extends StatefulWidget {
  const CouponDetailPage({
    required this.repository,
    required this.couponId,
    super.key,
  });
  final CouponBrowserRepository repository;
  final String couponId;
  @override
  State<CouponDetailPage> createState() => _CouponDetailPageState();
}

class _CouponDetailPageState extends State<CouponDetailPage>
    with WidgetsBindingObserver {
  late Stream<CouponDetailResult> _stream = widget.repository.watchCoupon(
    widget.couponId,
  );
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this);
  }

  void _reload() =>
      setState(() => _stream = widget.repository.watchCoupon(widget.couponId));
  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    if (state == AppLifecycleState.resumed) _reload();
  }

  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => Scaffold(
    appBar: AppBar(title: const Text('Detalle del cupón')),
    body: StreamBuilder<CouponDetailResult>(
      stream: _stream,
      builder: (context, snapshot) {
        if (snapshot.hasError) {
          return Center(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                const Text('No se pudo consultar el cupón.'),
                TextButton(onPressed: _reload, child: const Text('Reintentar')),
              ],
            ),
          );
        }
        if (!snapshot.hasData ||
            snapshot.connectionState == ConnectionState.waiting) {
          return const Center(child: CircularProgressIndicator());
        }
        final data = snapshot.data!;
        final c = data.coupon;
        if (c == null) {
          return const Center(child: Text('Cupón no registrado en esta base.'));
        }
        final status = c.statusAt(data.cutoff);
        final colors = Theme.of(context).colorScheme;
        Widget field(String label, String value) => Padding(
          padding: const EdgeInsets.only(bottom: 16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                label,
                style: Theme.of(context).textTheme.labelMedium?.copyWith(
                  color: colors.onSurfaceVariant,
                ),
              ),
              const SizedBox(height: 4),
              SelectableText(value),
            ],
          ),
        );
        return Align(
          alignment: Alignment.topCenter,
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 800),
            child: ListView(
              key: const Key('coupon_detail'),
              padding: const EdgeInsets.all(20),
              children: [
                Wrap(
                  spacing: 16,
                  runSpacing: 12,
                  crossAxisAlignment: WrapCrossAlignment.center,
                  children: [
                    SelectableText(
                      c.folio,
                      style: Theme.of(context).textTheme.titleLarge,
                    ),
                    CouponStatusBadge(status),
                  ],
                ),
                const SizedBox(height: 20),
                Card.filled(
                  color: colors.primaryContainer,
                  margin: EdgeInsets.zero,
                  child: Padding(
                    padding: const EdgeInsets.all(20),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          c.promotion,
                          style: TextStyle(color: colors.onPrimaryContainer),
                        ),
                        const SizedBox(height: 8),
                        Text(
                          c.benefit,
                          style: Theme.of(context).textTheme.headlineSmall
                              ?.copyWith(color: colors.onPrimaryContainer),
                        ),
                        if (c.description.isNotEmpty) ...[
                          const SizedBox(height: 8),
                          Text(
                            c.description,
                            style: TextStyle(color: colors.onPrimaryContainer),
                          ),
                        ],
                      ],
                    ),
                  ),
                ),
                const SizedBox(height: 24),
                field('Distribuidor al emitir', c.distributor),
                field('Emisión', c.issuanceName),
                field('Lote', c.batchId),
                field('Válido desde', c.validity.start.toString()),
                field('Válido hasta, inclusive', c.validity.end.toString()),
                const Divider(),
                const SizedBox(height: 12),
                field(
                  'Condiciones del cupón',
                  c.terms.isEmpty ? 'Sin condiciones adicionales.' : c.terms,
                ),
                const Divider(),
                const SizedBox(height: 12),
                Text(
                  'Historial',
                  style: Theme.of(context).textTheme.titleMedium,
                ),
                const SizedBox(height: 12),
                ListTile(
                  contentPadding: EdgeInsets.zero,
                  leading: const Icon(Icons.confirmation_number_outlined),
                  title: const Text('Emitido'),
                  subtitle: Text(couponDateTime(c.issuedAt)),
                ),
                if (c.redeemedAt != null)
                  ListTile(
                    contentPadding: EdgeInsets.zero,
                    leading: const Icon(Icons.task_alt),
                    title: const Text('Canje confirmado'),
                    subtitle: Text(couponDateTime(c.redeemedAt!)),
                  )
                else
                  const Padding(
                    padding: EdgeInsets.symmetric(vertical: 12),
                    child: Text('Sin canje registrado'),
                  ),
                const SizedBox(height: 16),
                Text(switch (status) {
                  CouponViewStatus.available =>
                    'Disponible para canje dentro de su vigencia. Consultar no consume el cupón.',
                  CouponViewStatus.redeemed =>
                    'Este cupón ya fue canjeado y conserva su uso registrado.',
                  CouponViewStatus.expired =>
                    'Venció sin canjear. Ya no está disponible para uso.',
                  CouponViewStatus.upcoming =>
                    'Podrá canjearse desde el ${c.validity.start}.',
                }),
                const SizedBox(height: 16),
                Text(
                  'Beneficio, condiciones y procedencia conservados desde la emisión.\nInformación de esta base local · Horario del negocio\nConsulta: ${couponDateTime(data.cutoff)}',
                  style: Theme.of(context).textTheme.bodySmall,
                ),
              ],
            ),
          ),
        );
      },
    ),
  );
}
