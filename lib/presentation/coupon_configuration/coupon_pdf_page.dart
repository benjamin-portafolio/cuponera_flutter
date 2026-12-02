import 'dart:typed_data';
import 'package:flutter/material.dart';
import 'package:printing/printing.dart';

class CouponPdfPage extends StatelessWidget {
  const CouponPdfPage({required this.bytes, required this.preview, super.key});
  final Uint8List bytes;
  final bool preview;
  @override
  Widget build(BuildContext context) => Scaffold(
    appBar: AppBar(
      title: Text(
        preview ? 'Vista previa · MUESTRA SIN VALOR' : 'PDF de cupones',
      ),
    ),
    body: PdfPreview(
      build: (_) async => bytes,
      canChangePageFormat: false,
      canChangeOrientation: false,
      allowPrinting: !preview,
      allowSharing: !preview,
      canDebug: false,
      pdfFileName: 'cupones.pdf',
    ),
  );
}
