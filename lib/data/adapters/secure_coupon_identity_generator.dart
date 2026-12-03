import 'dart:math';
import 'package:uuid/uuid.dart';
import '../../application/ports/coupon_identity_generator.dart';

class SecureCouponIdentityGenerator implements CouponIdentityGenerator {
  final Random _random = Random.secure();
  @override
  String identity() => const Uuid().v4();
  @override
  String code() =>
      '${_random.nextInt(9) + 1}${List.generate(11, (_) => _random.nextInt(10)).join()}';
}
