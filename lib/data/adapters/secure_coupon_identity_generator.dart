import 'dart:math';
import 'package:uuid/uuid.dart';
import '../../application/ports/coupon_identity_generator.dart';

class SecureCouponIdentityGenerator implements CouponIdentityGenerator {
  final Random _random = Random.secure();
  @override
  String identity() => const Uuid().v4();
  @override
  String code() =>
      'CPN1:${List.generate(16, (_) => _random.nextInt(256).toRadixString(16).padLeft(2, '0')).join().toUpperCase()}';
}
