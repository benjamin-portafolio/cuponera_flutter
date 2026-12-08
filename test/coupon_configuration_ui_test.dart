import 'dart:typed_data';
import 'package:cuponera/application/commands/coupons/coupon_command_service.dart';
import 'package:cuponera/application/events/local_event_store.dart';
import 'package:cuponera/application/events/business_event.dart';
import 'package:cuponera/app_services.dart';
import 'package:cuponera/application/ports/coupon_pdf_exporter.dart';
import 'package:cuponera/data/local/drift/app_database.dart'
    hide BusinessProfile;
import 'package:cuponera/domain/coupons/issuance.dart';
import 'package:cuponera/domain/business/business_profile.dart';
import 'package:cuponera/application/commands/business/save_business_profile_command.dart';
import 'package:cuponera/presentation/coupon_configuration/coupon_configuration_page.dart';
import 'package:cuponera/presentation/coupon_configuration/coupon_pdf_page.dart';
import 'package:drift/native.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:printing/printing.dart';
import 'package:printing/src/interface.dart';
import 'support/coupon_fixtures.dart';
import 'support/ui_helpers.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  late AppDatabase db;
  late AppServices services;
  late RecordingPdf pdf;
  final originalPlatform = PrintingPlatform.instance;
  setUp(() async {
    PrintingPlatform.instance = TestPrinting();
    db = AppDatabase(NativeDatabase.memory());
    final s = await AppServices.open(db);
    await seedCouponCatalogs(s);
    pdf = RecordingPdf(s.couponPdf!);
    services = AppServices(
      businessProfile: s.businessProfile,
      businessCommands: s.businessCommands,
      distributors: s.distributors,
      commands: s.commands,
      promotions: s.promotions,
      promotionCommands: s.promotionCommands,
      coupons: s.coupons,
      couponCommands: s.couponCommands,
      couponIdentities: s.couponIdentities,
      couponPdf: pdf,
    );
  });
  tearDown(() async {
    PrintingPlatform.instance = originalPlatform;
    await db.close();
  });
  Future<void> open(WidgetTester tester) async {
    tester.view.resetPhysicalSize();
    await tester.binding.setSurfaceSize(const Size(1200, 1100));
    await tester.pumpWidget(
      MaterialApp(
        home: Scaffold(body: CouponConfigurationPage(services: services)),
      ),
    );
    await settleUi(tester);
  }

  Future<void> configure(WidgetTester tester) async {
    await enter(tester, 'issuance_name', 'Prueba de pantalla');
    await enter(tester, 'issuance_end', '31/12/2026');
    await tapKey(tester, 'select_promotion_p1');
    await tapKey(tester, 'select_promotion_p2');
    await tapKey(tester, 'add_distribution');
    await tester.tap(find.text('Distribuidor ficticio 1').last);
    await settleUi(tester);
    await enter(tester, 'quantity_d1_p1', '2');
    await enter(tester, 'quantity_d1_p2', '1');
  }

  Future<void> close(WidgetTester tester) async {
    await tester.pumpWidget(const SizedBox());
    await settleUi(tester);
    await tester.binding.setSurfaceSize(null);
  }

  testWidgets(
    'Taquería inicial y cambio de plantilla exigen revisar una muestra nueva',
    (tester) async {
      try {
        await open(tester);
        await configure(tester);
        await tapKey(tester, 'preview_coupons');
        expect(pdf.calls.last.template, CouponIssuance.taqueriaTemplate);
        await tester.pageBack();
        await settleUi(tester);
        await tapKey(tester, 'coupon_template');
        expect(find.text('Taquería (3 por hoja)'), findsNothing);
        await tester.tap(find.text('Clásica').last);
        await settleUi(tester);
        final button = tester.widget<FilledButton>(
          find.byKey(const Key('issue_coupons')),
        );
        expect(button.onPressed, isNull);
        await tapKey(tester, 'preview_coupons');
        expect(pdf.calls.last.template, CouponIssuance.classicTemplate);
        expect(await db.select(db.coupons).get(), isEmpty);
      } finally {
        await close(tester);
      }
    },
  );
  testWidgets(
    'editar negocio invalida vista previa y la nueva muestra usa el perfil actualizado',
    (tester) async {
      try {
        await open(tester);
        await configure(tester);
        await tapKey(tester, 'preview_coupons');
        expect(
          pdf.calls.last.batches.first.business!.fields.name,
          'Negocio ficticio',
        );
        await tester.pageBack();
        await settleUi(tester);
        await services.businessCommands.execute(
          SaveBusinessProfileCommand(
            operationId: 'business-edit-ui',
            occurredAt: couponTestTime,
            base: await tester.runAsync<BusinessProfile?>(
              () => services.businessProfile.watch().first,
            ),
            fields: BusinessFields(name: 'Negocio actualizado'),
          ),
        );
        await settleUi(tester);
        expect(
          tester
              .widget<FilledButton>(find.byKey(const Key('issue_coupons')))
              .onPressed,
          isNull,
        );
        await tapKey(tester, 'preview_coupons');
        expect(
          pdf.calls.last.batches.first.business!.fields.name,
          'Negocio actualizado',
        );
        expect(await db.select(db.coupons).get(), isEmpty);
      } finally {
        await close(tester);
      }
    },
  );

  testWidgets(
    'matriz valida enteros; vista previa DEMO y cambios invalidan revisión',
    (tester) async {
      try {
        await open(tester);
        await configure(tester);
        await enter(tester, 'quantity_d1_p1', '-1');
        await tapKey(tester, 'preview_coupons');
        expect(find.text('Entero 0–1000'), findsOneWidget);
        expect(await db.select(db.coupons).get(), isEmpty);
        await enter(tester, 'quantity_d1_p1', '2');
        await tapKey(tester, 'preview_coupons');
        expect(find.byType(CouponPdfPage), findsOneWidget);
        expect(pdf.calls.single.preview, isTrue);
        expect(
          pdf.calls.single.batches.first.promotions.first.coupons.first.code,
          matches(RegExp(r'^000000[0-9]{6}$')),
        );
        expect(await db.select(db.coupons).get(), isEmpty);
        await tester.pageBack();
        await settleUi(tester);
        expect(
          tester
              .widget<FilledButton>(find.byKey(const Key('issue_coupons')))
              .onPressed,
          isNotNull,
        );
        await enter(tester, 'quantity_d1_p1', '3');
        expect(
          tester
              .widget<FilledButton>(find.byKey(const Key('issue_coupons')))
              .onPressed,
          isNull,
        );
      } finally {
        await close(tester);
      }
    },
  );
  testWidgets(
    'revisión, commit único y fallo PDF permiten regeneración sin reemisión',
    (tester) async {
      try {
        await open(tester);
        await configure(tester);
        await tapKey(tester, 'preview_coupons');
        await tester.pageBack();
        await settleUi(tester);
        pdf.failReal = true;
        await tapKey(tester, 'issue_coupons');
        expect(find.text('Revisar emisión'), findsOneWidget);
        expect(find.text('Total: 3 cupones en 1 lotes.'), findsOneWidget);
        expect(await db.select(db.coupons).get(), isEmpty);
        await tapKey(tester, 'confirm_issue');
        await settleUi(tester);
        expect(
          find.textContaining('La emisión está confirmada.'),
          findsOneWidget,
        );
        expect(await db.select(db.coupons).get(), hasLength(3));
        expect(await db.select(db.events).get(), hasLength(6));
        final before = (await db.select(db.coupons).get())
            .map((c) => c.token)
            .toList();
        pdf.failReal = false;
        await tapKey(tester, 'regenerate_pdf');
        expect(find.byType(CouponPdfPage), findsOneWidget);
        expect((await db.select(db.coupons).get()).map((c) => c.token), before);
        expect(await db.select(db.events).get(), hasLength(6));
        await tester.pageBack();
        await settleUi(tester);
        await tester.pageBack();
        await settleUi(tester);
        await tester.ensureVisible(find.byKey(const Key('issue_success')));
        expect(find.byKey(const Key('issue_success')), findsOneWidget);
      } finally {
        await close(tester);
      }
    },
  );
  testWidgets(
    'acuse perdido y revisión repetida conservan identidad de intento',
    (tester) async {
      final base = services;
      services = AppServices(
        businessProfile: base.businessProfile,
        businessCommands: base.businessCommands,
        distributors: base.distributors,
        commands: base.commands,
        promotions: base.promotions,
        promotionCommands: base.promotionCommands,
        coupons: base.coupons,
        couponPdf: base.couponPdf,
        couponIdentities: base.couponIdentities,
        couponCommands: CouponCommandService(
          events: LostAckStore(base.couponCommands!.events),
          context: base.couponCommands!.context,
        ),
      );
      try {
        await open(tester);
        await configure(tester);
        await tapKey(tester, 'preview_coupons');
        await tester.pageBack();
        await settleUi(tester);
        final button = find.byKey(const Key('issue_coupons'));
        await tester.ensureVisible(button);
        final submit = tester.widget<FilledButton>(button).onPressed!;
        submit();
        submit();
        await settleUi(tester);
        expect(find.text('Revisar emisión'), findsOneWidget);
        await tapKey(tester, 'confirm_issue');
        await settleUi(tester);
        expect(await db.select(db.coupons).get(), hasLength(3));
        final tokens = (await db.select(db.coupons).get())
            .map((c) => c.token)
            .toList();
        expect(find.text('Reintentar la misma emisión'), findsOneWidget);
        await tapKey(tester, 'issue_coupons');
        await settleUi(tester);
        expect(find.byType(CouponPdfPage), findsOneWidget);
        expect((await db.select(db.coupons).get()).map((c) => c.token), tokens);
        expect(await db.select(db.events).get(), hasLength(6));
      } finally {
        await close(tester);
      }
    },
  );
}

class RecordingPdf implements CouponPdfExporter {
  RecordingPdf(this.delegate);
  final CouponPdfExporter delegate;
  final calls = <CouponIssuance>[];
  bool failReal = false;
  @override
  Future<Uint8List> generate(CouponIssuance issuance) async {
    calls.add(issuance);
    if (failReal && !issuance.preview) throw StateError('synthetic failure');
    return delegate.generate(issuance);
  }
}

class TestPrinting extends PrintingPlatform {
  @override
  Future<PrintingInfo> info() async => const PrintingInfo(canRaster: true);
  @override
  Stream<PdfRaster> raster(
    Uint8List document,
    List<int>? pages,
    double dpi,
  ) async* {
    yield PdfRaster(1, 1, Uint8List.fromList([255, 255, 255, 255]));
  }

  @override
  dynamic noSuchMethod(Invocation invocation) => super.noSuchMethod(invocation);
}

class LostAckStore implements LocalEventStore {
  LostAckStore(this.inner);
  final LocalEventStore inner;
  bool fail = true;
  @override
  Future<T> atomic<T>(Future<T> Function() action) => inner.atomic(action);
  @override
  Future<void> appendAndApply(
    BusinessEvent event, {
    required List<LocalEventRef> refs,
  }) async {
    await inner.appendAndApply(event, refs: refs);
    if (fail) {
      fail = false;
      throw StateError('synthetic lost commit acknowledgement');
    }
  }
}
