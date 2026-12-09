import 'package:pdf/pdf.dart';
import 'package:pdf/widgets.dart' as pw;
import '../../application/ports/coupon_pdf_exporter.dart';
import '../../domain/coupons/issuance.dart';
import 'location_qr_pdf.dart';

/// Fixed physical pieces: pagination never divides a coupon or either face.
void addFoldedCouponPages(
  pw.Document pdf,
  CouponIssuance issuance,
  PdfPageFormat paper,
  String validity,
  pw.Font fallback,
) {
  final compact = issuance.template == CouponIssuance.taqueriaTemplate;
  final oldTaqueria =
      issuance.template == CouponIssuance.taqueriaLegacyTemplate;
  final count = compact
      ? 4
      : oldTaqueria
      ? 3
      : 2;
  final height =
      (compact
          ? 60
          : oldTaqueria
          ? 80
          : 120) *
      PdfPageFormat.mm;
  final gap =
      (compact
          ? 3
          : oldTaqueria
          ? 4
          : 8) *
      PdfPageFormat.mm;
  final coupons = [
    for (final batch in issuance.batches)
      for (final promotion in batch.promotions)
        for (final coupon in promotion.coupons) (batch, promotion, coupon),
  ];
  for (var offset = 0; offset < coupons.length; offset += count) {
    final first = offset;
    final last = (offset + count).clamp(0, coupons.length);
    pdf.addPage(
      pw.Page(
        pageFormat: paper,
        margin: pw.EdgeInsets.symmetric(
          horizontal: (paper.width - 190 * PdfPageFormat.mm) / 2,
          vertical: 12 * PdfPageFormat.mm,
        ),
        build: (_) => pw.Column(
          crossAxisAlignment: pw.CrossAxisAlignment.center,
          children: [
            for (var index = first; index < last; index++) ...[
              if (index > first) pw.SizedBox(height: gap),
              _FoldedPiece(
                issuance,
                coupons[index].$1,
                coupons[index].$2,
                coupons[index].$3,
                height,
                validity,
                fallback,
              ).build(),
            ],
            pw.SizedBox(height: 6),
            pw.Text(
              'Una cara · 100 % · Recorta el contorno; dobla hacia atrás por el centro, sin cortarlo. '
              '${first ~/ count + 1}/${(coupons.length / count).ceil()}',
              style: const pw.TextStyle(fontSize: 6.5),
              textAlign: pw.TextAlign.center,
            ),
          ],
        ),
      ),
    );
  }
}

class _FoldedPiece {
  _FoldedPiece(
    this.i,
    this.b,
    this.p,
    this.c,
    this.height,
    this.validity,
    this.fallback,
  );
  final CouponIssuance i;
  final IssuedBatch b;
  final IssuedPromotion p;
  final IssuedCoupon c;
  final double height;
  final String validity;
  final pw.Font fallback;
  static const width = 95 * PdfPageFormat.mm;
  double get pad => (fourPerPage ? 3 : 5) * PdfPageFormat.mm;
  static const red = PdfColor.fromInt(0xffa73222);
  static const green = PdfColor.fromInt(0xff243c2c);
  static const deepGreen = PdfColor.fromInt(0xff173d37);
  static const cream = PdfColor.fromInt(0xfffff7e8);
  static const dark = PdfColor.fromInt(0xff252525);
  bool get fourPerPage => i.template == CouponIssuance.taqueriaTemplate;
  bool get taqueria =>
      fourPerPage || i.template == CouponIssuance.taqueriaLegacyTemplate;
  bool get classic => i.template == CouponIssuance.classicTemplate;
  PdfColor get ink => taqueria
      ? green
      : classic
      ? dark
      : deepGreen;
  PdfColor get accent => taqueria ? red : ink;
  pw.TextAlign get align => taqueria ? pw.TextAlign.center : pw.TextAlign.left;

  pw.Widget text(
    String value,
    double size, {
    bool bold = false,
    PdfColor? color,
    bool serif = false,
    pw.TextAlign? alignment,
  }) => pw.Text(
    value,
    textAlign: alignment ?? align,
    style: pw.TextStyle(
      fontSize: size,
      fontWeight: bold ? pw.FontWeight.bold : pw.FontWeight.normal,
      font: serif ? (bold ? pw.Font.timesBold() : pw.Font.times()) : null,
      fontFallback: [fallback],
      color: color ?? ink,
    ),
  );

  pw.Widget column(List<pw.Widget> children) => pw.Column(
    mainAxisSize: pw.MainAxisSize.min,
    crossAxisAlignment: pw.CrossAxisAlignment.stretch,
    children: children,
  );

  pw.Widget get sample => text(
    i.preview ? 'MUESTRA SIN VALOR · NO CANJEABLE' : 'VÁLIDO PARA UN SOLO USO',
    6,
    bold: true,
    alignment: pw.TextAlign.center,
  );

  pw.Widget rule() => pw.Padding(
    padding: pw.EdgeInsets.symmetric(vertical: fourPerPage ? 2 : 4),
    child: pw.Divider(height: .5, thickness: .5, color: accent),
  );

  pw.Widget ornament() => pw.SvgImage(
    width: width,
    height: 8,
    svg:
        '<svg xmlns="http://www.w3.org/2000/svg" width="270" height="8" viewBox="0 0 270 8">'
        '${[for (var n = 0; n < 19; n++) '<path fill="${n.isEven ? '#A73222' : '#587447'}" d="M${n * 270 / 19},0h${270 / 19}v3l-${270 / 38},5l-${270 / 38},-5z"/>'].join()}'
        '</svg>',
  );

  pw.Widget trompo() => pw.Center(
    child: pw.SvgImage(
      width: 28,
      height: 23,
      svg:
          '<svg xmlns="http://www.w3.org/2000/svg" width="32" height="28" viewBox="0 0 32 28">'
          '<path d="M16 2v24" stroke="#8A512D" stroke-width="1"/>'
          '<ellipse cx="16" cy="3" rx="4" ry="2" fill="#C79C43"/>'
          '${[for (var n = 0; n < 6; n++) '<rect x="${5 + n * 1.3}" y="${6 + n * 2.6}" width="${22 - n * 2.6}" height="2" rx="1" fill="${n.isEven ? '#A73222' : '#C06035'}"/>'].join()}'
          '<path d="M8 27h16" stroke="#587447" stroke-width="1.5"/></svg>',
    ),
  );

  pw.Widget front() {
    final business = b.business!.fields;
    final header = <pw.Widget>[
      text(
        'CUPÓN DE PROMOCIÓN',
        7,
        bold: true,
        color: taqueria
            ? red
            : classic
            ? ink
            : PdfColors.white,
      ),
      pw.SizedBox(height: fourPerPage ? 2 : 3),
      text(
        business.name,
        fourPerPage
            ? 11
            : taqueria
            ? 12.5
            : 15,
        bold: true,
        serif: classic,
        color: !taqueria && !classic ? PdfColors.white : ink,
      ),
      if (business.description != null) ...[
        pw.SizedBox(height: 2),
        text(
          business.description!,
          7.5,
          color: !taqueria && !classic ? PdfColors.white : ink,
        ),
      ],
    ];
    final body = column([
      if (classic) rule(),
      if (!taqueria && !classic)
        pw.Container(
          decoration: const pw.BoxDecoration(
            color: deepGreen,
            border: pw.Border(
              left: pw.BorderSide(
                color: PdfColor.fromInt(0xffe6ad62),
                width: 3,
              ),
            ),
          ),
          padding: const pw.EdgeInsets.all(10),
          child: column(header),
        )
      else if (taqueria)
        pw.Row(
          children: [
            pw.Expanded(child: column(header)),
            pw.SizedBox(width: 6),
            pw.SizedBox(width: 28, height: 23, child: trompo()),
          ],
        )
      else
        ...header,
      rule(),
      text(
        p.benefit,
        fourPerPage
            ? 14
            : taqueria
            ? 16
            : classic
            ? 25
            : 23,
        bold: true,
        serif: classic,
        color: accent,
      ),
      pw.SizedBox(height: taqueria ? 3 : 10),
      text(p.name, 8, bold: true),
      if (p.description.isNotEmpty) ...[
        pw.SizedBox(height: 2),
        text(p.description, fourPerPage ? 7 : 8),
      ],
    ]);
    final footer = column([
      pw.Container(
        color: classic
            ? PdfColors.white
            : taqueria
            ? const PdfColor.fromInt(0xfff1e6cf)
            : const PdfColor.fromInt(0xffeff4f1),
        padding: pw.EdgeInsets.all(fourPerPage ? 3 : 5),
        child: column([
          text('Vigencia: $validity', 7, bold: true),
          pw.SizedBox(height: 2),
          text('Distribuidor: ${b.distributorName}', 7.5),
        ]),
      ),
      pw.SizedBox(height: fourPerPage ? 2 : 4),
      sample,
    ]);
    return face(body, footer, 'frente');
  }

  pw.Widget back() {
    final business = b.business!.fields;
    final body = column([
      if (classic) rule(),
      if (!taqueria && !classic)
        pw.Container(
          decoration: const pw.BoxDecoration(
            color: deepGreen,
            border: pw.Border(
              left: pw.BorderSide(
                color: PdfColor.fromInt(0xffe6ad62),
                width: 3,
              ),
            ),
          ),
          padding: const pw.EdgeInsets.all(8),
          child: text(
            'DETALLES DEL CUPÓN',
            10,
            bold: true,
            color: PdfColors.white,
          ),
        )
      else if (!fourPerPage)
        text(
          taqueria ? 'PARA TU VISITA' : 'Detalles del cupón',
          classic
              ? 18
              : fourPerPage
              ? 8
              : 10,
          bold: true,
          serif: classic,
          color: accent,
          alignment: pw.TextAlign.left,
        ),
      if (!fourPerPage) pw.SizedBox(height: 5),
      for (final item in [
        ('DIRECCIÓN', business.address),
        ('HORARIO DE ATENCIÓN', business.openingHours),
        ('TELÉFONO', business.phone),
      ])
        if (item.$2 != null) ...[
          if (taqueria)
            pw.RichText(
              text: pw.TextSpan(
                children: [
                  pw.TextSpan(
                    text: '${item.$1}: ',
                    style: pw.TextStyle(
                      fontSize: 6.5,
                      fontWeight: pw.FontWeight.bold,
                      color: accent,
                    ),
                  ),
                  pw.TextSpan(
                    text: item.$2!,
                    style: pw.TextStyle(
                      fontSize: fourPerPage ? 7.2 : 7.8,
                      color: ink,
                    ),
                  ),
                ],
              ),
            )
          else ...[
            text(
              item.$1,
              6.5,
              bold: true,
              color: accent,
              alignment: pw.TextAlign.left,
            ),
            text(item.$2!, 7.8, alignment: pw.TextAlign.left),
          ],
          pw.SizedBox(height: fourPerPage ? 1.5 : 3),
        ],
      rule(),
      text(
        'CONDICIONES',
        6.5,
        bold: true,
        color: accent,
        alignment: pw.TextAlign.left,
      ),
      pw.SizedBox(height: 2),
      text(
        p.terms.isEmpty ? 'Sin condiciones adicionales.' : p.terms,
        fourPerPage ? 7.2 : 7.8,
        alignment: pw.TextAlign.left,
      ),
    ]);
    final hasLocation = business.googleMapsUrl != null;
    final barcodeWidth =
        width -
        2 * pad -
        (hasLocation ? (taqueria ? 23 : 30) * PdfPageFormat.mm + 6 : 0);
    final redemption = column([
      text(
        'Un solo uso. Las copias son el mismo cupón.',
        6.5,
        alignment: pw.TextAlign.left,
      ),
      pw.SizedBox(height: fourPerPage ? 2 : 4),
      pw.Container(
        color: PdfColors.white,
        // Quiet zones are physical whitespace, independent of decorative skin.
        padding: pw.EdgeInsets.symmetric(
          horizontal: 12,
          vertical: fourPerPage ? 1 : 3,
        ),
        child: pw.BarcodeWidget(
          barcode: pw.Barcode.code128(),
          data: c.code,
          width: barcodeWidth - 24,
          height: fourPerPage ? 26 : 30,
          drawText: false,
          color: PdfColors.black,
        ),
      ),
      pw.SizedBox(height: 2),
      text(c.code, 10, bold: true, alignment: pw.TextAlign.center),
      pw.SizedBox(height: fourPerPage ? 1 : 3),
      sample,
    ]);
    final footer = hasLocation
        ? pw.Row(
            crossAxisAlignment: pw.CrossAxisAlignment.center,
            children: [
              pw.Expanded(child: redemption),
              pw.SizedBox(width: 6),
              locationQr(business.googleMapsUrl!, compact: taqueria),
            ],
          )
        : redemption;
    return face(body, footer, 'reverso');
  }

  pw.Widget face(pw.Widget body, pw.Widget footer, String side) {
    final top = pad + (taqueria ? 6 : 0);
    return _MeasuredFace(
      body: body,
      footer: footer,
      width: width - 2 * pad,
      available: height - top - pad,
      message:
          'El $side de ${CouponIssuance.templateName(i.template)} no admite todos los textos. Revisa el negocio o la promoción, o selecciona una plantilla más amplia, y vuelve a abrir la vista previa antes de emitir.',
      child: pw.Container(
        width: width,
        height: height,
        color: taqueria ? cream : PdfColors.white,
        child: pw.Stack(
          children: [
            if (taqueria) pw.Positioned(top: 0, left: 0, child: ornament()),
            pw.Positioned(top: top, left: pad, right: pad, child: body),
            pw.Positioned(bottom: pad, left: pad, right: pad, child: footer),
          ],
        ),
      ),
    );
  }

  pw.Widget build() => pw.Container(
    width: 2 * width,
    height: height,
    foregroundDecoration: pw.BoxDecoration(
      border: pw.Border.all(
        color: PdfColors.grey500,
        width: .5,
        style: pw.BorderStyle.dashed,
      ),
    ),
    child: pw.Stack(
      children: [
        pw.Row(children: [front(), back()]),
        pw.Positioned(
          left: width,
          top: 0,
          bottom: 0,
          child: pw.Container(
            width: .5,
            decoration: const pw.BoxDecoration(
              border: pw.Border(
                left: pw.BorderSide(
                  color: PdfColors.grey500,
                  width: .5,
                  style: pw.BorderStyle.dotted,
                ),
              ),
            ),
          ),
        ),
      ],
    ),
  );
}

/// Measure unconstrained text first. Stack/Positioned cannot silently clip a
/// promise into the barcode, footer, fold, next coupon or the edge of the paper.
class _MeasuredFace extends pw.Inseparable {
  _MeasuredFace({
    required this.body,
    required this.footer,
    required this.width,
    required this.available,
    required this.message,
    required super.child,
  });
  final pw.Widget body, footer;
  final double width, available;
  final String message;
  @override
  void layout(
    pw.Context context,
    pw.BoxConstraints constraints, {
    bool parentUsesSize = false,
  }) {
    final natural = pw.BoxConstraints.tightFor(width: width);
    body.layout(context, natural);
    footer.layout(context, natural);
    if (body.box!.height + footer.box!.height + 4 > available) {
      throw CouponPdfLayoutException(message);
    }
    super.layout(context, constraints, parentUsesSize: parentUsesSize);
  }
}
