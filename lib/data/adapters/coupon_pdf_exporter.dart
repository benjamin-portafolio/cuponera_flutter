import 'dart:typed_data';
import 'package:pdf/pdf.dart';
import 'package:pdf/widgets.dart' as pw;
import '../../application/ports/coupon_pdf_exporter.dart';
import '../../domain/coupons/issuance.dart';
import 'folded_coupon_pdf.dart';
import 'location_qr_pdf.dart';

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
      author: i.batches.first.business?.fields.name ?? 'Cuponera',
    );
    final fontContext = pw.Context(document: pdf.document);
    final normalFont = regular.getFont(fontContext);
    final boldFont = bold.getFont(fontContext);
    final texts = <String>[
      i.name,
      _printedValidity(i),
      for (final b in i.batches) b.distributorName,
      for (final b in i.batches)
        if (b.business != null) ...[
          b.business!.fields.name,
          b.business!.fields.description ?? '',
          b.business!.fields.address ?? '',
          b.business!.fields.openingHours ?? '',
          b.business!.fields.phone ?? '',
        ],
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
          'Hay caracteres que la fuente del PDF no puede imprimir. Revisa los textos del negocio y de las promociones y vuelve a previsualizar.',
        );
      }
    }
    final paper = i.paper == CouponPaper.letter
        ? PdfPageFormat.letter
        : PdfPageFormat.a4;
    if (CouponIssuance.foldedTemplates.contains(i.template)) {
      addFoldedCouponPages(pdf, i, paper, _printedValidity(i), regular);
      return pdf.save();
    }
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
                  child: i.template == CouponIssuance.commercialTemplate
                      ? _commercialCard(i, b, p, c, width)
                      : pw.Padding(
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
                                      i.preview
                                          ? 'MUESTRA SIN VALOR'
                                          : 'USO ÚNICO',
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
                                  _printedValidity(i),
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

  // Hide only the known display suffix. Keep historical labels and the stored
  // validity boundaries intact, including when regenerating an issued coupon.
  String _printedValidity(CouponIssuance issuance) {
    final label = issuance.validity.label;
    const suffix = ' · America/Mexico_City';
    return label.endsWith(suffix)
        ? label.substring(0, label.length - suffix.length)
        : label;
  }

  pw.Widget _commercialCard(
    CouponIssuance i,
    IssuedBatch b,
    IssuedPromotion p,
    IssuedCoupon c,
    double width,
  ) {
    final business = b.business!.fields;
    const green = PdfColor.fromInt(0xff225841);
    const line = PdfColor.fromInt(0xffd9dfdb);
    pw.Widget text(
      String value,
      double size, {
      bool bold = false,
      PdfColor? color,
    }) => pw.Text(
      value,
      style: pw.TextStyle(
        fontSize: size,
        fontWeight: bold ? pw.FontWeight.bold : pw.FontWeight.normal,
        color: color,
      ),
    );
    final contacts = <pw.Widget>[
      for (final item in [
        ('Visítanos', business.address),
        ('Horario de atención', business.openingHours),
        ('Teléfono', business.phone),
      ])
        if (item.$2 != null)
          pw.Padding(
            padding: const pw.EdgeInsets.only(bottom: 4),
            child: pw.Column(
              crossAxisAlignment: pw.CrossAxisAlignment.start,
              children: [text(item.$1, 7.5, bold: true), text(item.$2!, 8)],
            ),
          ),
    ];
    final barcodeWidth = (width - 48) / 2;
    return pw.Padding(
      padding: const pw.EdgeInsets.only(bottom: 7),
      child: pw.Container(
        width: width,
        constraints: const pw.BoxConstraints(minHeight: 74 * PdfPageFormat.mm),
        decoration: pw.BoxDecoration(
          border: pw.Border.all(
            color: PdfColors.grey500,
            width: .5,
            style: pw.BorderStyle.dashed,
          ),
        ),
        child: pw.Column(
          crossAxisAlignment: pw.CrossAxisAlignment.stretch,
          mainAxisSize: pw.MainAxisSize.min,
          children: [
            pw.Padding(
              padding: const pw.EdgeInsets.symmetric(
                horizontal: 12,
                vertical: 8,
              ),
              child: pw.Row(
                crossAxisAlignment: pw.CrossAxisAlignment.start,
                children: [
                  pw.Expanded(
                    child: pw.Column(
                      crossAxisAlignment: pw.CrossAxisAlignment.start,
                      children: [
                        text(business.name, 15, bold: true),
                        if (business.description != null)
                          text(business.description!, 8.5),
                      ],
                    ),
                  ),
                  pw.SizedBox(width: 12),
                  text(
                    i.preview ? 'MUESTRA SIN VALOR' : 'USO ÚNICO',
                    7.5,
                    bold: true,
                  ),
                ],
              ),
            ),
            pw.Divider(height: .5, thickness: .5, color: line),
            pw.Padding(
              padding: const pw.EdgeInsets.symmetric(
                horizontal: 12,
                vertical: 9,
              ),
              child: pw.Row(
                crossAxisAlignment: pw.CrossAxisAlignment.start,
                children: [
                  pw.Expanded(
                    flex: 6,
                    child: pw.Column(
                      crossAxisAlignment: pw.CrossAxisAlignment.start,
                      children: [
                        text(p.name, 8, bold: true),
                        pw.SizedBox(height: 4),
                        text(p.benefit, 20, bold: true, color: green),
                        if (p.description.isNotEmpty) ...[
                          pw.SizedBox(height: 4),
                          text(p.description, 8.5),
                        ],
                      ],
                    ),
                  ),
                  if (contacts.isNotEmpty ||
                      business.googleMapsUrl != null) ...[
                    pw.SizedBox(width: 16),
                    pw.Expanded(
                      flex: 5,
                      child: pw.Container(
                        padding: const pw.EdgeInsets.only(left: 12),
                        decoration: const pw.BoxDecoration(
                          border: pw.Border(
                            left: pw.BorderSide(color: line, width: .5),
                          ),
                        ),
                        child: pw.Row(
                          crossAxisAlignment: pw.CrossAxisAlignment.start,
                          children: [
                            pw.Expanded(
                              child: pw.Column(
                                crossAxisAlignment: pw.CrossAxisAlignment.start,
                                children: contacts,
                              ),
                            ),
                            if (business.googleMapsUrl != null) ...[
                              pw.SizedBox(width: 6),
                              locationQr(
                                business.googleMapsUrl!,
                                compact: true,
                              ),
                            ],
                          ],
                        ),
                      ),
                    ),
                  ],
                ],
              ),
            ),
            pw.Container(
              color: const PdfColor.fromInt(0xfff3f6f3),
              padding: const pw.EdgeInsets.symmetric(
                horizontal: 12,
                vertical: 7,
              ),
              child: pw.Row(
                crossAxisAlignment: pw.CrossAxisAlignment.center,
                children: [
                  pw.Expanded(
                    child: pw.Column(
                      crossAxisAlignment: pw.CrossAxisAlignment.start,
                      children: [
                        text(_printedValidity(i), 7.5, bold: true),
                        pw.SizedBox(height: 4),
                        text('Distribuidor: ${b.distributorName}', 8),
                      ],
                    ),
                  ),
                  pw.SizedBox(width: 12),
                  pw.SizedBox(
                    width: barcodeWidth,
                    child: pw.Column(
                      children: [
                        pw.Container(
                          color: PdfColors.white,
                          padding: const pw.EdgeInsets.symmetric(
                            horizontal: 12,
                            vertical: 2,
                          ),
                          child: pw.BarcodeWidget(
                            barcode: pw.Barcode.code128(),
                            data: c.code,
                            width: barcodeWidth - 24,
                            height: 32,
                            drawText: false,
                          ),
                        ),
                        pw.SizedBox(height: 3),
                        text(c.code, 11, bold: true),
                      ],
                    ),
                  ),
                ],
              ),
            ),
            pw.Padding(
              padding: const pw.EdgeInsets.symmetric(
                horizontal: 12,
                vertical: 7,
              ),
              child: pw.Column(
                crossAxisAlignment: pw.CrossAxisAlignment.start,
                children: [
                  text(
                    p.terms.isEmpty
                        ? 'Condiciones: sin condiciones adicionales.'
                        : 'Condiciones: ${p.terms}',
                    8,
                  ),
                  pw.SizedBox(height: 4),
                  pw.Center(
                    child: text(
                      i.preview
                          ? 'EJEMPLO · NO CANJEABLE'
                          : 'Válido para un solo uso. Las copias comparten el mismo cupón.',
                      7,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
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
