import 'package:cuponera/app_services.dart';
import 'package:cuponera/main.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

Future<void> settleUi(WidgetTester tester) async {
  for (var i = 0; i < 8; i++) {
    await tester.runAsync(
      () => Future<void>.delayed(const Duration(milliseconds: 15)),
    );
    await tester.pump(const Duration(milliseconds: 100));
  }
  await tester.pumpAndSettle();
}

Future<void> tapKey(WidgetTester tester, String key) async {
  FocusManager.instance.primaryFocus?.unfocus();
  await tester.pumpAndSettle();
  final target = find.byKey(Key(key));
  await tester.ensureVisible(target);
  await tester.pumpAndSettle();
  await tester.tap(target);
  await settleUi(tester);
}

Future<void> navigate(WidgetTester tester, AppServices services) async {
  await tester.pumpWidget(CuponeraApp(services: services));
  await settleUi(tester);
  await tester.tap(find.byTooltip('Open navigation menu'));
  await settleUi(tester);
  await tapKey(tester, 'nav_distributors');
}

Future<void> enter(WidgetTester tester, String key, String value) async {
  final target = find.byKey(Key(key));
  await tester.ensureVisible(target);
  await tester.enterText(target, value);
  await tester.pump();
}
