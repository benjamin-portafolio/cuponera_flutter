import 'dart:typed_data';
import '../../domain/coupons/issuance.dart';

abstract interface class CouponPdfExporter {
  Future<Uint8List> generate(CouponIssuance issuance);
}

class CouponPdfLayoutException implements Exception {
  const CouponPdfLayoutException([
    this.message =
        'El texto de un cupón excede una hoja. Reduce sus textos en el catálogo y vuelve a revisar la vista previa antes de emitir.',
  ]);
  final String message;
  @override
  String toString() => message;
}
