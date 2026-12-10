import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:nota/l10n/generated/app_localizations.dart';
import 'package:nota/routing/routes.dart';

import '../../testing/nota_app_tester.dart';

/// Every screen of the app, checked by the tests below.
/// Add each new screen here: a screen missing from this list
/// escapes the accessibility checks without any test failing.
const screens = [
  (name: 'home', location: Routes.home),
  (name: 'journal', location: Routes.journal),
  (name: 'foods', location: Routes.foods),
  (name: 'not found', location: '/does-not-exist'),
];

Future<void> expectMeetsAccessibilityGuidelines(WidgetTester tester) async {
  await expectLater(tester, meetsGuideline(textContrastGuideline));
  await expectLater(tester, meetsGuideline(labeledTapTargetGuideline));
  await expectLater(tester, meetsGuideline(androidTapTargetGuideline));
  await expectLater(tester, meetsGuideline(iOSTapTargetGuideline));
}

/// Largest font scale offered by Android accessibility settings.
const maxTextScale = 2.0;

void main() {
  group('guidelines', () {
    for (final screen in screens) {
      for (final brightness in Brightness.values) {
        testWidgets(
          '${screen.name} screen meets accessibility guidelines in ${brightness.name} theme',
          (tester) async {
            final semantics = tester.ensureSemantics();
            await tester.pumpNotaApp(
              brightness: brightness,
              location: screen.location,
            );
            await expectMeetsAccessibilityGuidelines(tester);
            semantics.dispose();
          },
        );
      }
    }
  });
  group('large text', () {
    for (final screen in screens) {
      for (final locale in AppLocalizations.supportedLocales) {
        testWidgets(
          '${screen.name} screen fits at ${maxTextScale}x text in ${locale.languageCode}',
          (tester) async {
            await tester.pumpNotaApp(
              locale: locale,
              textScale: maxTextScale,
              location: screen.location,
            );

            expect(tester.takeException(), isNull);
          },
        );
      }
    }
  });
}
