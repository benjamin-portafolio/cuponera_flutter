import 'dart:typed_data';
import 'package:pdf/pdf.dart';
import 'package:pdf/widgets.dart' as pw;
import '../../application/ports/coupon_pdf_exporter.dart';
import '../../domain/coupons/issuance.dart';

/// Vector Code 128, full-width coupons, and untruncated historical promises.
class DefaultCouponPdfExporter implements CouponPdfExporter {
  DefaultCouponPdfExporter({required this.readFont});
  final Future<ByteData> Function(String path) readFont;
  @override
  Future<Uint8List> generate(CouponIssuance i) async {
    try {
      return await _generate(i);
    } on CouponPdfLayoutException {
      rethrow;
    } catch (_) {
      throw StateError(
        'No se pudo generar el PDF. La emisión confirmada se conserva y se puede regenerar.',
      );
    }
  }

  Future<Uint8List> _generate(CouponIssuance i) async {
    final regular = pw.Font.ttf(
      await readFont('assets/fonts/NotoSans-Regular.ttf'),
    );
    final bold = pw.Font.ttf(await readFont('assets/fonts/NotoSans-Bold.ttf'));
    final pdf = pw.Document(
      theme: pw.ThemeData.withFont(base: regular, bold: bold),
      title: i.preview ? 'MUESTRA SIN VALOR' : i.name,
      author: 'Cuponera',
    );
    final fontContext = pw.Context(document: pdf.document);
    final normalFont = regular.getFont(fontContext);
    final boldFont = bold.getFont(fontContext);
    final texts = <String>[
      i.name,
      i.validity.label,
      for (final b in i.batches) b.distributorName,
      for (final b in i.batches)
        for (final p in b.promotions) ...[
          p.name,
          p.benefit,
          p.description,
          p.terms,
        ],
    ];
    for (final rune in texts.join().runes) {
      if (rune == 10 || rune == 13 || rune == 9) continue;
      if (!normalFont.isRuneSupported(rune) ||
          !boldFont.isRuneSupported(rune)) {
        throw const CouponPdfLayoutException(
          'Hay caracteres que la fuente del PDF no puede imprimir. Revisa los textos del catálogo y vuelve a previsualizar.',
        );
      }
    }
    final paper = i.paper == CouponPaper.letter
        ? PdfPageFormat.letter
        : PdfPageFormat.a4;
    final width = paper.width - 24 * PdfPageFormat.mm;
    // About three ordinary coupons per sheet. Longer conditions increase the
    // card height and move whole coupons to the next page, without truncation.
    pdf.addPage(
      pw.MultiPage(
        pageFormat: paper,
        margin: const pw.EdgeInsets.all(12 * PdfPageFormat.mm),
        maxPages: 1000,
        footer: (ctx) => pw.Padding(
          padding: const pw.EdgeInsets.only(top: 5),
          child: pw.Text(
            '${i.preview ? 'MUESTRA SIN VALOR · ' : ''}Cuponera · Imprimir al 100 % · ${ctx.pageNumber}/${ctx.pagesCount}',
            style: const pw.TextStyle(fontSize: 7),
          ),
        ),
        build: (_) => [
          for (final b in i.batches)
            for (final p in b.promotions)
              for (final c in p.coupons)
                _CouponCard(
                  maxHeight: paper.height - 24 * PdfPageFormat.mm - 24,
                  child: pw.Padding(
                    padding: const pw.EdgeInsets.only(bottom: 7),
                    child: pw.Container(
                      width: width,
                      constraints: const pw.BoxConstraints(
                        minHeight: 74 * PdfPageFormat.mm,
                      ),
                      decoration: pw.BoxDecoration(
                        border: pw.Border.all(
                          color: PdfColors.grey500,
                          width: .5,
                          style: pw.BorderStyle.dashed,
                        ),
                      ),
                      padding: const pw.EdgeInsets.symmetric(
                        horizontal: 12,
                        vertical: 9,
                      ),
                      child: pw.Column(
                        crossAxisAlignment: pw.CrossAxisAlignment.start,
                        mainAxisSize: pw.MainAxisSize.min,
                        children: [
                          pw.Row(
                            mainAxisAlignment:
                                pw.MainAxisAlignment.spaceBetween,
                            children: [
                              pw.Text(
                                'CUPONERA',
                                style: pw.TextStyle(
                                  fontSize: 9,
                                  fontWeight: pw.FontWeight.bold,
                                ),
                              ),
                              pw.Text(
                                i.preview ? 'MUESTRA SIN VALOR' : 'USO ÚNICO',
                                style: pw.TextStyle(
                                  fontSize: 9,
                                  fontWeight: pw.FontWeight.bold,
                                ),
                              ),
                            ],
                          ),
                          pw.SizedBox(height: 5),
                          pw.Text(
                            p.name,
                            style: pw.TextStyle(
                              fontSize: 14,
                              fontWeight: pw.FontWeight.bold,
                            ),
                          ),
                          pw.Text(
                            p.benefit,
                            style: pw.TextStyle(
                              fontSize: 11,
                              fontWeight: pw.FontWeight.bold,
                            ),
                          ),
                          if (p.description.isNotEmpty)
                            pw.Text(
                              p.description,
                              style: const pw.TextStyle(fontSize: 9),
                            ),
                          pw.SizedBox(height: 4),
                          pw.Text(
                            p.terms.isEmpty
                                ? 'Condiciones: sin condiciones adicionales.'
                                : 'Condiciones: ${p.terms}',
                            style: const pw.TextStyle(fontSize: 8.5),
                          ),
                          pw.SizedBox(height: 4),
                          pw.Text(
                            i.validity.label,
                            style: const pw.TextStyle(fontSize: 8),
                          ),
                          pw.Text(
                            'Distribuidor: ${b.distributorName}',
                            style: const pw.TextStyle(fontSize: 9),
                          ),
                          pw.Text(
                            'Folio: ${c.folio}',
                            style: const pw.TextStyle(fontSize: 8),
                          ),
                          pw.SizedBox(height: 7),
                          // Padding supplies quiet zones on BOTH sides; barcode remains vector.
                          pw.Padding(
                            padding: const pw.EdgeInsets.symmetric(
                              horizontal: 14,
                            ),
                            child: pw.BarcodeWidget(
                              barcode: pw.Barcode.code128(),
                              data: c.code,
                              width: width - 52,
                              height: 44,
                              drawText: false,
                            ),
                          ),
                          pw.SizedBox(height: 4),
                          pw.Center(
                            child: pw.Text(
                              i.preview
                                  ? 'EJEMPLO · NO CANJEABLE'
                                  : 'Válido para un solo uso. Las copias comparten el mismo cupón.',
                              style: const pw.TextStyle(fontSize: 8),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
        ],
      ),
    );
    return pdf.save();
  }
}

/// Bound the indivisible card INCLUDING its gap. Avoid an unbounded pagination
/// retry in release when a card would fit the paper but overlap the footer.
class _CouponCard extends pw.Inseparable {
  _CouponCard({required this.maxHeight, required super.child});
  final double maxHeight;
  @override
  void layout(
    pw.Context context,
    pw.BoxConstraints constraints, {
    bool parentUsesSize = false,
  }) {
    super.layout(context, constraints, parentUsesSize: parentUsesSize);
    if (box!.height > maxHeight) throw const CouponPdfLayoutException();
  }
}
