import 'dart:io';
import 'dart:typed_data';

import 'package:cuponera/app_services.dart';
import 'package:cuponera/application/commands/business/save_business_profile_command.dart';
import 'package:cuponera/application/events/business_event.dart';
import 'package:cuponera/application/events/payloads/coupons_issued_payload.dart';
import 'package:cuponera/data/adapters/coupon_pdf_exporter.dart';
import 'package:cuponera/data/local/drift/app_database.dart';
import 'package:cuponera/domain/business/business_profile.dart';
import 'package:cuponera/domain/coupons/issuance.dart';
import 'package:drift/native.dart';
import 'package:flutter_test/flutter_test.dart';

import 'support/coupon_fixtures.dart';

const short = 'https://maps.app.goo.gl/PBUh4ecAFepLdvao9';
const full =
    'https://www.google.com/maps/place/TAQUERIA+Y+RECAUDERIA,+Del+Trabajo+Manzana+010,+55679+Santa+Mar%C3%ADa+Ajoloapan,+M%C3%A9x./data=!4m2!3m1!1s0x85d1850b7255e99d:0xb3f15f3d3b507063!18m1!1e1?utm_source=mstt_1&entry=gps&coh=192189';

void main() {
  test(
    'accept shared and full Maps URLs without rewriting query, escapes or fragment',
    () {
      for (final url in [
        short,
        full,
        'https://maps.app.goo.gl/PBUh4ecAFepLdvao9?g_st=ic',
        'https://goo.gl/maps/Example123',
        'https://maps.google.com/?q=19.4326,-99.1332',
        'https://www.google.com.mx/maps/place/Ejemplo/@19.4,-99.1,17z/data=!3m1!4b1?entry=ttu#test',
        'https://www.google.co.uk/maps?cid=123',
      ]) {
        expect(googleMapsUrlError(url), isNull, reason: url);
        expect(
          BusinessFields(name: 'N', googleMapsUrl: ' $url ').googleMapsUrl,
          url,
        );
      }
      expect(
        BusinessFields(name: 'N', googleMapsUrl: ' ').googleMapsUrl,
        isNull,
      );
      for (final url in [
        'maps.app.goo.gl/Example',
        'javascript:alert(1)',
        'https://example.com/maps',
        'https://google.com.evil.com/maps',
        'https://www.google.com/search?q=maps',
        'https://maps.app.goo.gl/',
        'https://maps.app.goo.gl.evil.com/X',
        'https://google.com@evil.com/maps',
        'https://user@maps.google.com/?q=X',
        'https://maps.google.com:8000/?q=X',
        'https://www.google.com/maps/with space',
        'https://maps.app.goo.gl/X\nY',
      ]) {
        expect(googleMapsUrlError(url), isNotNull, reason: url);
        expect(
          () => BusinessFields(name: 'N', googleMapsUrl: url),
          throwsArgumentError,
        );
      }
    },
  );

  test(
    'legacy business v1 can be replayed, edited with v2 and cleared without restoring old data',
    () async {
      final db = AppDatabase(NativeDatabase.memory());
      try {
        final s = await AppServices.open(db);
        final ctx = s.businessCommands.context;
        final old = BusinessEvent(
          eventId: 'legacy-business',
          aggregateType: 'business_profile',
          aggregateId: 'main',
          eventType: 'business_profile_created',
          deviceId: ctx.deviceId,
          operatorId: ctx.operatorId,
          occurredAt: couponTestTime,
          baseVersion: 0,
          payload: {
            'name': 'N',
            'description': null,
            'address': null,
            'opening_hours': null,
            'phone': null,
          },
        );
        final refs = [const LocalEventRef.affects('business_profile', 'main')];
        await s.businessCommands.events.appendAndApply(old, refs: refs);
        expect(
          (await s.businessProfile.watch().first)!.fields.googleMapsUrl,
          isNull,
        );
        for (final url in [short, full, null]) {
          await s.businessCommands.execute(
            SaveBusinessProfileCommand(
              operationId: 'edit-$url',
              occurredAt: couponTestTime,
              base: await s.businessProfile.watch().first,
              fields: BusinessFields(name: 'N', googleMapsUrl: url),
            ),
          );
          await s.businessCommands.events.appendAndApply(old, refs: refs);
          expect(
            (await s.businessProfile.watch().first)!.fields.googleMapsUrl,
            url,
          );
        }
        expect(
          (await db.select(db.events).get()).map((e) => e.payloadVersion),
          [1, 2, 2, 2],
        );
        expect(
          (await db.select(db.events).get()).every(
            (e) => e.deliveryStatus == 'not_required',
          ),
          isTrue,
        );
      } finally {
        await db.close();
      }
    },
  );

  for (final url in [short, full]) {
    test(
      'location snapshot survives disk reopen, profile edit, v5 replay and PDF regeneration: $url',
      () async {
        final dir = await Directory.systemTemp.createTemp('cuponera_maps_');
        final file = File('${dir.path}/test.sqlite');
        var db = AppDatabase(NativeDatabase(file));
        try {
          var s = await AppServices.open(db);
          final draft = await seedCouponCatalogs(
            s,
            template: CouponIssuance.taqueriaTemplate,
          );
          await s.businessCommands.execute(
            SaveBusinessProfileCommand(
              operationId: 'set-location',
              occurredAt: couponTestTime,
              base: draft.business,
              fields: BusinessFields(
                name: 'Negocio ficticio',
                googleMapsUrl: url,
              ),
            ),
          );
          final command = prepareCouponTest(
            IssuanceDraft(
              name: draft.name,
              validity: draft.validity,
              promotions: draft.promotions,
              allocations: draft.allocations,
              paper: draft.paper,
              template: draft.template,
              business: await s.businessProfile.watch().first,
            ),
          );
          await s.couponCommands!.execute(command);
          final eventRow = (await db.select(db.events).get()).last;
          expect(eventRow.payloadVersion, 5);
          final i = command.issuance;
          BusinessEvent event(int version) => BusinessEvent(
            eventId: i.id,
            aggregateId: i.id,
            aggregateType: 'coupon_issuance',
            eventType: 'coupons_issued',
            payloadVersion: version,
            deviceId: s.commands.context.deviceId,
            operatorId: s.commands.context.operatorId,
            occurredAt: i.issuedAt,
            baseVersion: 0,
            payload: i.toJson(),
          );
          expect(
            CouponsIssuedPayload.fromEvent(event(5)).issuance.toJson(),
            i.toJson(),
          );
          expect(
            () => CouponsIssuedPayload.fromEvent(event(4)),
            throwsFormatException,
          );
          await db.close();
          db = AppDatabase(NativeDatabase(file));
          s = await AppServices.open(db);
          final profile = (await s.businessProfile.watch().first)!;
          expect(profile.fields.googleMapsUrl, url);
          await s.businessCommands.execute(
            SaveBusinessProfileCommand(
              operationId: 'remove-location',
              occurredAt: couponTestTime,
              base: profile,
              fields: BusinessFields(name: 'Editado'),
            ),
          );
          await s.couponCommands!.execute(command);
          final loaded = await s.coupons!.load(i.id);
          expect(loaded.toJson(), i.toJson());
          expect(
            loaded.batches.every(
              (b) => b.business!.fields.googleMapsUrl == url,
            ),
            isTrue,
          );
          final exporter = DefaultCouponPdfExporter(
            readFont: (path) async =>
                ByteData.sublistView(await File(path).readAsBytes()),
          );
          expect(
            String.fromCharCodes((await exporter.generate(loaded)).take(5)),
            '%PDF-',
          );
          expect(await db.select(db.coupons).get(), hasLength(5));
          expect(await db.select(db.couponBatches).get(), hasLength(2));
        } finally {
          await db.close();
          await dir.delete(recursive: true);
        }
      },
    );
  }
}
