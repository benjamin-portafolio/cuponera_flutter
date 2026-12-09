import 'dart:typed_data';
// Synthetic, non-redeemable PDF evidence. Never opens an operational database.
import 'dart:io';
import 'package:cuponera/application/commands/coupons/issue_coupons_command.dart';
import 'package:cuponera/data/adapters/coupon_pdf_exporter.dart';
import 'package:cuponera/domain/coupons/coupon_validity.dart';
import 'package:cuponera/domain/coupons/issuance.dart';
import 'package:cuponera/domain/distributors/distributor.dart';
import 'package:cuponera/domain/promotions/promotion.dart';
import 'package:cuponera/domain/business/business_profile.dart';

Future<void> main() async {
  final now = DateTime.utc(2026, 12, 2);
  final ds = [
    for (var n = 1; n <= 2; n++)
      Distributor(
        id: 'demo-d$n',
        fields: DistributorFields(name: 'Distribuidor sintético $n'),
        active: true,
        version: 1,
        createdAt: now,
        updatedAt: now,
        createdEventId: 'demo',
        lastEventId: 'demo',
      ),
  ];
  final ps = [
    for (var n = 1; n <= 2; n++)
      Promotion(
        id: 'demo-p$n',
        benefitId: 'demo-b$n',
        fields: PromotionFields(
          name: n == 1 ? 'Torta de regalo' : 'Dos tacos de regalo',
          benefitName: n == 1
              ? 'Una torta de preparación especial'
              : 'Dos tacos a elegir del menú del día',
          benefitDescription:
              'Ejemplo sintético. Incluye la preparación descrita en este cupón.',
          terms: n == 1
              ? 'Presentar este cupón completo antes de caducar. No acumulable. Sujeto a los horarios del establecimiento.'
              : 'Canje por el producto descrito. No intercambiable por efectivo. Una sola presentación válida por cupón. Respetar las condiciones impresas.',
        ),
        active: true,
        version: 1,
        createdAt: now,
        updatedAt: now,
        createdEventId: 'demo',
        lastEventId: 'demo',
      ),
  ];
  final out = Directory('output/pdf')..createSync(recursive: true);
  for (final location in ['', 'short-', 'full-']) {
    for (final template in [
      CouponIssuance.commercialTemplate,
      ...CouponIssuance.foldedTemplates,
    ]) {
      for (final paper in CouponPaper.values) {
        final draft = IssuanceDraft(
          template: template,
          business: BusinessProfile(
            fields: BusinessFields(
              name: 'NEGOCIO DE EJEMPLO',
              description: 'Comida preparada al momento.',
              address: 'Dirección registrada del negocio',
              openingHours: 'Horario registrado del negocio',
              phone: 'Teléfono registrado del negocio',
              googleMapsUrl: location == ''
                  ? null
                  : location == 'short-'
                  ? 'https://maps.app.goo.gl/PBUh4ecAFepLdvao9'
                  : 'https://www.google.com/maps/place/TAQUERIA+Y+RECAUDERIA,+Del+Trabajo+Manzana+010,+55679+Santa+Mar%C3%ADa+Ajoloapan,+M%C3%A9x./data=!4m2!3m1!1s0x85d1850b7255e99d:0xb3f15f3d3b507063!18m1!1e1?utm_source=mstt_1&entry=gps&coh=192189',
            ),
            version: 1,
            createdAt: now,
            updatedAt: now,
            createdEventId: 'demo-business',
            lastEventId: 'demo-business',
          ),
          name: 'MUESTRA · Emisión sintética',
          validity: CouponValidity(
            CouponDate(2026, 12, 2),
            CouponDate(2026, 12, 31),
          ),
          promotions: ps,
          allocations: [
            DistributorAllocation(ds[0], {'demo-p1': 2, 'demo-p2': 2}),
            DistributorAllocation(ds[1], {'demo-p1': 0, 'demo-p2': 3}),
          ],
          paper: paper,
        );
        final i = buildIssuance(
          draft,
          PreviewCouponIdentityGenerator(),
          now,
          preview: true,
        );
        final variant = template == CouponIssuance.commercialTemplate
            ? ''
            : '${template.split('-')[1]}${template == CouponIssuance.taqueriaLegacyTemplate ? '-v1' : ''}-';
        await File(
          '${out.path}/cupones-muestra-$location$variant${paper.name}.pdf',
        ).writeAsBytes(
          await DefaultCouponPdfExporter(
            readFont: (path) async =>
                ByteData.sublistView(await File(path).readAsBytes()),
          ).generate(i),
        );
      }
    }
  }
}
