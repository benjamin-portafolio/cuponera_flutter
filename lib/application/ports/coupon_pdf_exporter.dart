import 'dart:typed_data';
import '../../domain/coupons/issuance.dart';

abstract interface class CouponPdfExporter {
  Future<Uint8List> generate(CouponIssuance issuance);
}

class CouponPdfLayoutException implements Exception {
  const CouponPdfLayoutException([
    this.message =
        'El contenido de un cupón excede una hoja. Revisa los textos del negocio y de la promoción y vuelve a abrir la vista previa antes de emitir.',
  ]);
  final String message;
  @override
  String toString() => message;
}
