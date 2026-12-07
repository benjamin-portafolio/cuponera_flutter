import 'package:cuponera/app_services.dart';
import 'package:cuponera/application/commands/distributors/distributor_commands.dart';
import 'package:cuponera/application/commands/promotions/promotion_commands.dart';
import 'package:cuponera/application/commands/coupons/issue_coupons_command.dart';
import 'package:cuponera/application/ports/coupon_identity_generator.dart';
import 'package:cuponera/domain/coupons/coupon_validity.dart';
import 'package:cuponera/domain/coupons/issuance.dart';
import 'package:cuponera/domain/distributors/distributor.dart';
import 'package:cuponera/domain/promotions/promotion.dart';
import 'package:cuponera/domain/business/business_profile.dart';
import 'package:cuponera/application/commands/business/save_business_profile_command.dart';

final couponTestTime = DateTime.utc(2026, 12, 2, 15);

class TestCouponIdentities implements CouponIdentityGenerator {
  TestCouponIdentities([this.prefix = 'test']);
  final String prefix;
  int next = 0;
  @override
  String identity() => '$prefix-${++next}';
  @override
  String code() => '1${(++next).toString().padLeft(11, '0')}';
}

Future<IssuanceDraft> seedCouponCatalogs(
  AppServices services, {
  CouponPaper paper = CouponPaper.letter,
  String template = CouponIssuance.commercialTemplate,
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
  await services.businessCommands.execute(
    SaveBusinessProfileCommand(
      operationId: 'business-created',
      occurredAt: couponTestTime,
      base: null,
      fields: BusinessFields(
        name: 'Negocio ficticio',
        description: 'Comida preparada al momento.',
        address: 'Dirección ficticia del negocio',
        openingHours: 'Horario ficticio de atención',
        phone: 'Teléfono ficticio',
      ),
    ),
  );
  return IssuanceDraft(
    business: await services.businessProfile.watch().first,
    name: 'Emisión sintética',
    validity: CouponValidity(CouponDate(2026, 12, 2), CouponDate(2026, 12, 31)),
    promotions: ps,
    allocations: [
      DistributorAllocation(ds[0], {'p1': 2, 'p2': 1}),
      DistributorAllocation(ds[1], {'p1': 0, 'p2': 2}),
    ],
    paper: paper,
    template: template,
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
