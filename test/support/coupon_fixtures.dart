import 'package:cuponera/app_services.dart';
import 'package:cuponera/application/commands/distributors/distributor_commands.dart';
import 'package:cuponera/application/commands/promotions/promotion_commands.dart';
import 'package:cuponera/application/commands/coupons/issue_coupons_command.dart';
import 'package:cuponera/application/ports/coupon_identity_generator.dart';
import 'package:cuponera/domain/coupons/coupon_validity.dart';
import 'package:cuponera/domain/coupons/issuance.dart';
import 'package:cuponera/domain/distributors/distributor.dart';
import 'package:cuponera/domain/promotions/promotion.dart';

final couponTestTime = DateTime.utc(2026, 12, 2, 15);

class TestCouponIdentities implements CouponIdentityGenerator {
  TestCouponIdentities([this.prefix = 'test']);
  final String prefix;
  int next = 0;
  @override
  String identity() => '$prefix-${++next}';
  @override
  String code() =>
      'CPN1:${(++next).toRadixString(16).padLeft(32, '0').toUpperCase()}';
}

Future<IssuanceDraft> seedCouponCatalogs(
  AppServices services, {
  CouponPaper paper = CouponPaper.letter,
}) async {
  for (var n = 1; n <= 2; n++) {
    await services.commands.execute(
      CreateDistributorCommand(
        operationId: 'dc$n',
        occurredAt: couponTestTime,
        distributorId: 'd$n',
        fields: DistributorFields(name: 'Distribuidor ficticio $n'),
      ),
    );
    await services.promotionCommands.execute(
      CreatePromotionCommand(
        operationId: 'pc$n',
        occurredAt: couponTestTime,
        promotionId: 'p$n',
        benefitId: 'b$n',
        fields: PromotionFields(
          name: 'Promoción ficticia $n',
          benefitName: 'Beneficio de prueba $n',
          benefitDescription: 'Producto sintético para pruebas.',
          terms: 'Presentar antes de caducar. Un solo uso.',
        ),
      ),
    );
  }
  final ds = await services.distributors.watchActive().first;
  final ps = await services.promotions.watchActive().first;
  return IssuanceDraft(
    name: 'Emisión sintética',
    validity: CouponValidity(CouponDate(2026, 12, 2), CouponDate(2026, 12, 31)),
    promotions: ps,
    allocations: [
      DistributorAllocation(ds[0], {'p1': 2, 'p2': 1}),
      DistributorAllocation(ds[1], {'p1': 0, 'p2': 2}),
    ],
    paper: paper,
  );
}

IssueCouponsCommand prepareCouponTest(
  IssuanceDraft draft, [
  String prefix = 'test',
]) => IssueCouponsCommand.prepare(
  draft,
  TestCouponIdentities(prefix),
  couponTestTime,
);
