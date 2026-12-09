import 'package:pdf/pdf.dart';
import 'package:pdf/widgets.dart' as pw;

/// The saved URL is the QR payload; no app route, redirect or URL rewriting.
pw.Widget locationQr(String url, {bool compact = false}) {
  final side = (compact ? 23 : 30) * PdfPageFormat.mm;
  return pw.SizedBox(
    width: side,
    child: pw.Column(
      mainAxisSize: pw.MainAxisSize.min,
      children: [
        pw.Container(
          color: PdfColors.white,
          padding: pw.EdgeInsets.all(3 * PdfPageFormat.mm),
          child: pw.BarcodeWidget(
            barcode: pw.Barcode.qrCode(),
            data: url,
            width: side - 6 * PdfPageFormat.mm,
            height: side - 6 * PdfPageFormat.mm,
            drawText: false,
            color: PdfColors.black,
          ),
        ),
        pw.Text(
          'Ubicación',
          style: const pw.TextStyle(fontSize: 6),
          textAlign: pw.TextAlign.center,
        ),
      ],
    ),
  );
}
