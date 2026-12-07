import 'dart:io';
import 'dart:typed_data';
import 'package:cuponera/app_services.dart';
import 'package:cuponera/application/commands/coupons/issue_coupons_command.dart';
import 'package:cuponera/application/events/business_event.dart';
import 'package:cuponera/application/events/payloads/coupons_issued_payload.dart';
import 'package:cuponera/application/ports/coupon_pdf_exporter.dart';
import 'package:cuponera/data/adapters/coupon_pdf_exporter.dart';
import 'package:cuponera/data/local/drift/app_database.dart';
import 'package:cuponera/domain/coupons/issuance.dart';
import 'package:drift/native.dart';
import 'package:flutter_test/flutter_test.dart';
import 'support/coupon_fixtures.dart';

void main() {
  final exporter = DefaultCouponPdfExporter(
    readFont: (path) async =>
        ByteData.sublistView(await File(path).readAsBytes()),
  );
  for (final template in CouponIssuance.foldedTemplates) {
    test(
      '${CouponIssuance.templateName(template)} persists v4 and reprints without new identities',
      () async {
        final db = AppDatabase(NativeDatabase.memory());
        try {
          final s = await AppServices.open(db);
          final draft = await seedCouponCatalogs(s, template: template);
          final command = prepareCouponTest(draft);
          await s.couponCommands!.execute(command);
          final loaded = await s.coupons!.load(command.issuance.id);
          expect(loaded.template, template);
          expect(loaded.toJson(), command.issuance.toJson());
          expect((await db.select(db.events).get()).last.payloadVersion, 4);
          for (final paper in CouponPaper.values) {
            final bytes = await exporter.generate(
              CouponIssuance(
                id: loaded.id,
                name: loaded.name,
                issuedAt: loaded.issuedAt,
                validity: loaded.validity,
                paper: paper,
                batches: loaded.batches,
                template: loaded.template,
              ),
            );
            expect(String.fromCharCodes(bytes.take(5)), '%PDF-');
          }
          await s.couponCommands!.execute(command);
          expect(await db.select(db.coupons).get(), hasLength(5));
          expect(await db.select(db.events).get(), hasLength(6));
          expect((await s.coupons!.load(loaded.id)).toJson(), loaded.toJson());
        } finally {
          await db.close();
        }
      },
    );
  }
  test(
    'v4 rejects template/version mismatches and missing business snapshot',
    () async {
      final db = AppDatabase(NativeDatabase.memory());
      try {
        final s = await AppServices.open(db);
        final command = prepareCouponTest(
          await seedCouponCatalogs(
            s,
            template: CouponIssuance.taqueriaTemplate,
          ),
        );
        final i = command.issuance;
        BusinessEvent event(Map<String, Object?> payload, int version) =>
            BusinessEvent(
              eventId: i.id,
              aggregateId: i.id,
              aggregateType: 'coupon_issuance',
              eventType: 'coupons_issued',
              payloadVersion: version,
              deviceId: s.commands.context.deviceId,
              operatorId: s.commands.context.operatorId,
              occurredAt: i.issuedAt,
              baseVersion: 0,
              payload: payload,
            );
        expect(
          () => CouponsIssuedPayload.fromEvent(event(i.toJson(), 3)),
          throwsFormatException,
        );
        final commercial = {
          ...i.toJson(),
          'template': CouponIssuance.commercialTemplate,
        };
        expect(
          () => CouponsIssuedPayload.fromEvent(event(commercial, 4)),
          throwsFormatException,
        );
        final missing = i.toJson();
        ((missing['batches'] as List).first as Map).remove('business');
        expect(
          () => CouponsIssuedPayload.fromEvent(event(missing, 4)),
          throwsFormatException,
        );
        expect(await db.select(db.coupons).get(), isEmpty);
      } finally {
        await db.close();
      }
    },
  );
  for (final side in ['benefit', 'terms']) {
    test(
      'Taquería rejects overflowing $side before emission instead of clipping',
      () async {
        final db = AppDatabase(NativeDatabase.memory());
        try {
          final s = await AppServices.open(db);
          final sample = buildIssuance(
            await seedCouponCatalogs(
              s,
              template: CouponIssuance.taqueriaTemplate,
            ),
            PreviewCouponIdentityGenerator(),
            couponTestTime,
            preview: true,
          );
          final b = sample.batches.first, p = b.promotions.first;
          final long = List.filled(
            100,
            'Texto completo sin recortar.',
          ).join(' ');
          final i = CouponIssuance(
            id: sample.id,
            name: sample.name,
            issuedAt: sample.issuedAt,
            validity: sample.validity,
            paper: sample.paper,
            template: sample.template,
            preview: true,
            batches: [
              IssuedBatch(
                id: b.id,
                distributorId: b.distributorId,
                distributorName: b.distributorName,
                catalogEventId: b.catalogEventId,
                business: b.business,
                promotions: [
                  IssuedPromotion(
                    id: p.id,
                    campaignId: p.campaignId,
                    benefitId: p.benefitId,
                    catalogEventId: p.catalogEventId,
                    name: p.name,
                    benefit: side == 'benefit' ? long : p.benefit,
                    description: p.description,
                    terms: side == 'terms' ? long : p.terms,
                    coupons: p.coupons,
                  ),
                ],
              ),
            ],
          );
          await expectLater(
            exporter.generate(i),
            throwsA(isA<CouponPdfLayoutException>()),
          );
          expect(await db.select(db.coupons).get(), isEmpty);
        } finally {
          await db.close();
        }
      },
    );
  }
}
