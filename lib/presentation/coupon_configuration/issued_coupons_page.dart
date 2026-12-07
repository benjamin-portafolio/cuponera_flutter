import 'dart:typed_data';
import 'package:flutter/material.dart';
import 'package:printing/printing.dart';
import 'package:pdf/pdf.dart';
import '../../app_services.dart';
import '../../domain/coupons/issuance.dart';
import 'coupon_pdf_page.dart';

class IssuedCouponsPage extends StatefulWidget {
  const IssuedCouponsPage({
    required this.services,
    required this.issuanceId,
    this.generateOnOpen = false,
    super.key,
  });
  final AppServices services;
  final String issuanceId;
  final bool generateOnOpen;
  @override
  State<IssuedCouponsPage> createState() => _IssuedCouponsPageState();
}

class _IssuedCouponsPageState extends State<IssuedCouponsPage> {
  late Future<CouponIssuance> _load = widget.services.coupons!.load(
    widget.issuanceId,
  );
  @override
  void initState() {
    super.initState();
    if (widget.generateOnOpen) {
      _load.then((i) {
        if (mounted) {
          WidgetsBinding.instance.addPostFrameCallback((_) {
            if (mounted) _pdf(i, 'view');
          });
        }
      }, onError: (Object _) {});
    }
  }

  Uint8List? _bytes;
  bool _busy = false;
  String? _error;
  Future<void> _pdf(CouponIssuance i, String action) async {
    setState(() {
      _busy = true;
      _error = null;
    });
    try {
      _bytes ??= await widget.services.couponPdf!.generate(
        await widget.services.coupons!.load(i.id),
      );
      if (!mounted) return;
      if (action == 'print') {
        await Printing.layoutPdf(
          onLayout: (_) async => _bytes!,
          name: 'Cupones',
          format: i.paper == CouponPaper.letter
              ? PdfPageFormat.letter
              : PdfPageFormat.a4,
          dynamicLayout: false,
        );
      } else if (action == 'share') {
        final box = context.findRenderObject() as RenderBox?;
        await Printing.sharePdf(
          bytes: _bytes!,
          filename: 'cupones.pdf',
          bounds: box == null
              ? null
              : box.localToGlobal(Offset.zero) & box.size,
        );
      } else {
        await Navigator.of(context).push(
          MaterialPageRoute<void>(
            builder: (_) => CouponPdfPage(bytes: _bytes!, preview: false),
          ),
        );
      }
    } catch (_) {
      if (mounted) {
        setState(
          () => _error =
              'No se pudo completar el PDF. La emisión está confirmada. Puedes regenerarlo sin emitir cupones adicionales.',
        );
      }
    } finally {
      if (mounted) setState(() => _busy = false);
    }
  }

  @override
  Widget build(BuildContext context) => Scaffold(
    appBar: AppBar(title: const Text('Lotes y cupones emitidos')),
    body: FutureBuilder<CouponIssuance>(
      future: _load,
      builder: (context, s) {
        if (s.hasError) {
          return Center(
            child: TextButton(
              onPressed: () => setState(
                () => _load = widget.services.coupons!.load(widget.issuanceId),
              ),
              child: const Text('No se pudo consultar. Reintentar'),
            ),
          );
        }
        if (!s.hasData) return const Center(child: CircularProgressIndicator());
        final i = s.data!;
        return ListView(
          padding: const EdgeInsets.all(20),
          children: [
            Text(i.name, style: Theme.of(context).textTheme.headlineSmall),
            Text(
              '${i.total} cupones · ${i.batches.length} lotes · ${i.paper == CouponPaper.letter ? 'Carta' : 'A4'}',
            ),
            Text(i.validity.label),
            Text(
              'Plantilla: ${CouponIssuance.templateName(i.template)} · ${i.paper == CouponPaper.letter ? 'Carta' : 'A4'}',
            ),
            const Text(
              'Emisión confirmada. Los cupones vigentes ya pueden canjearse.',
            ),
            const Text(
              'La reimpresión conserva folios, identidades y condiciones. El PDF no registra entrega.',
            ),
            const SizedBox(height: 12),
            Wrap(
              spacing: 8,
              runSpacing: 8,
              children: [
                FilledButton.icon(
                  key: const Key('regenerate_pdf'),
                  onPressed: _busy ? null : () => _pdf(i, 'view'),
                  icon: const Icon(Icons.picture_as_pdf),
                  label: const Text('Generar / ver PDF'),
                ),
                OutlinedButton.icon(
                  onPressed: _busy ? null : () => _pdf(i, 'share'),
                  icon: const Icon(Icons.ios_share),
                  label: const Text('Descargar / compartir PDF'),
                ),
                OutlinedButton.icon(
                  onPressed: _busy ? null : () => _pdf(i, 'print'),
                  icon: const Icon(Icons.print_outlined),
                  label: const Text('Imprimir'),
                ),
              ],
            ),
            if (_busy) const LinearProgressIndicator(),
            if (_error != null)
              Text(
                _error!,
                style: TextStyle(color: Theme.of(context).colorScheme.error),
              ),
            for (final b in i.batches)
              Card(
                child: ExpansionTile(
                  title: Text(b.distributorName),
                  subtitle: Text('${b.total} cupones · Lote ${b.id}'),
                  children: [
                    for (final p in b.promotions)
                      ExpansionTile(
                        title: Text('${p.name} · ${p.coupons.length}'),
                        subtitle: Text(
                          '${p.benefit}\n${p.description}\n${p.terms}',
                        ),
                        children: [
                          for (final c in p.coupons)
                            ListTile(
                              dense: true,
                              title: SelectableText(c.folio),
                              subtitle: const Text('Emitido · uso único'),
                            ),
                        ],
                      ),
                  ],
                ),
              ),
          ],
        );
      },
    ),
  );
}
