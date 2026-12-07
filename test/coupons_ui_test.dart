import 'dart:async';
import 'package:cuponera/app_services.dart';
import 'package:cuponera/data/local/drift/app_database.dart';
import 'package:cuponera/data/repositories/drift_coupon_browser_repository.dart';
import 'package:cuponera/domain/coupons/coupon_browser.dart';
import 'package:cuponera/domain/coupons/issuance.dart';
import 'package:cuponera/main.dart';
import 'package:cuponera/presentation/coupons/coupons_page.dart';
import 'package:drift/native.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'support/coupon_fixtures.dart';
import 'support/ui_helpers.dart';

class RetryBrowser implements CouponBrowserRepository {
  RetryBrowser(this.real);
  final CouponBrowserRepository real;
  int calls = 0;
  @override
  Stream<CouponBrowsePage> watch(CouponBrowseQuery query) =>
      ++calls == 1 ? Stream.error(StateError('synthetic')) : real.watch(query);
  @override
  Stream<CouponDetailResult> watchCoupon(String id) => real.watchCoupon(id);
}

void main() {
  late AppDatabase db;
  late AppServices s;
  late CouponIssuance issuance;
  late CouponBrowserRepository repository;
  setUp(() async {
    db = AppDatabase(NativeDatabase.memory());
    s = await AppServices.open(db);
    final command = prepareCouponTest(await seedCouponCatalogs(s));
    await s.couponCommands!.execute(command);
    issuance = command.issuance;
    repository = DriftCouponBrowserRepository(db, clock: () => couponTestTime);
  });
  tearDown(() => db.close());
  void uiTest(String name, Future<void> Function(WidgetTester) body) {
    testWidgets(name, (t) async {
      try {
        await body(t);
      } finally {
        await t.pumpWidget(const SizedBox());
        await settleUi(t);
        await t.runAsync(() => db.close());
        await t.binding.setSurfaceSize(null);
      }
    });
  }

  Future<void> open(WidgetTester t, {CouponBrowserRepository? source}) async {
    await t.pumpWidget(
      MaterialApp(
        home: Scaffold(body: CouponsPage(repository: source ?? repository)),
      ),
    );
    await settleUi(t);
  }

  uiTest(
    'menu opens coupons and returning preserves search; detail never consumes',
    (t) async {
      await t.binding.setSurfaceSize(const Size(800, 1100));
      await t.pumpWidget(CuponeraApp(services: s));
      await settleUi(t);
      await t.tap(find.byTooltip('Open navigation menu'));
      await settleUi(t);
      await tapKey(t, 'nav_coupons');
      expect(find.byKey(const Key('coupon_search')), findsOneWidget);
      final c = issuance.batches.first.promotions.first.coupons.first;
      await enter(t, 'coupon_search', c.folio);
      await t.pump(const Duration(milliseconds: 350));
      await settleUi(t);
      expect(find.text('1 cupón · Orden: folio'), findsOneWidget);
      final searchEditor = t.widget<EditableText>(
        find.descendant(
          of: find.byKey(const Key('coupon_search')),
          matching: find.byType(EditableText),
        ),
      );
      expect(searchEditor.focusNode.hasFocus, isTrue);
      await tapKey(t, 'coupon_${c.id}');
      expect(find.text('Detalle del cupón'), findsOneWidget);
      expect(find.text('Beneficio de prueba 1'), findsOneWidget);
      expect(
        find.text('Presentar antes de caducar. Un solo uso.'),
        findsOneWidget,
      );
      await t.pageBack();
      await settleUi(t);
      expect(find.text(c.folio), findsWidgets);
      expect(find.text('1 cupón · Orden: folio'), findsOneWidget);
      expect(await t.runAsync(() => db.select(db.redemptions).get()), isEmpty);
    },
  );
  uiTest('status filters leave cohort counts intact; empty and clear work', (
    t,
  ) async {
    await open(t);
    await tapKey(t, 'coupon_status_expired');
    expect(find.text('Sin resultados.'), findsOneWidget);
    expect(t.widget<Text>(find.byKey(const Key('coupon_count_all'))).data, '5');
    await t.tap(find.text('Limpiar búsqueda y filtros'));
    await settleUi(t);
    expect(find.text('5 cupones · Orden: folio'), findsOneWidget);
    await enter(t, 'coupon_search', 'not-present');
    await t.pump(const Duration(milliseconds: 350));
    await settleUi(t);
    expect(find.text('Sin resultados.'), findsOneWidget);
  });
  uiTest('date validation and historical promotion filter on 320px layout', (
    t,
  ) async {
    await t.binding.setSurfaceSize(const Size(320, 900));
    await open(t);
    await t.tap(find.text('Filtros'));
    await settleUi(t);
    await enter(t, 'coupon_from', '03/12/2026');
    await enter(t, 'coupon_through', '02/12/2026');
    await t.pump(const Duration(milliseconds: 400));
    await settleUi(t);
    expect(find.byKey(const Key('coupon_date_error')), findsOneWidget);
    await enter(t, 'coupon_from', '02/12/2026');
    await t.pump(const Duration(milliseconds: 400));
    await settleUi(t);
    expect(find.byKey(const Key('coupon_date_error')), findsNothing);
    final dropdown = find.byWidgetPredicate(
      (w) =>
          w is DropdownButtonFormField<String> &&
          w.decoration.labelText == 'Promoción',
    );
    await t.ensureVisible(dropdown);
    await t.tap(dropdown);
    await settleUi(t);
    await t.tap(find.text('Promoción ficticia 1').last);
    await settleUi(t);
    await t.scrollUntilVisible(
      find.byKey(const Key('coupon_matches')),
      200,
      scrollable: find.byType(Scrollable).first,
    );
    await settleUi(t);
    expect(find.text('2 cupones · Orden: folio'), findsOneWidget);
    expect(t.takeException(), isNull);
  });
  uiTest('query error can retry without dropping filters', (t) async {
    await open(t, source: RetryBrowser(repository));
    expect(find.byKey(const Key('coupon_list_error')), findsOneWidget);
    await t.tap(find.text('Reintentar'));
    await settleUi(t);
    expect(find.text('5 cupones · Orden: folio'), findsOneWidget);
  });
}
