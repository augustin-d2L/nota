import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:nota/ui/home/widgets/home_screen.dart';

import '../testing/nota_app_tester.dart';

void main() {
  group('NotaApp', () {
    group('localization', () {
      testWidgets('shows the home screen in English', (tester) async {
        await tester.pumpNotaApp();

        expect(find.text('Nothing logged yet today.'), findsOneWidget);
      });
      testWidgets('shows the home screen in French', (tester) async {
        await tester.pumpNotaApp(locale: const Locale('fr'));

        expect(
          find.text("Rien de noté aujourd'hui pour l'instant."),
          findsOneWidget,
        );
      });
      testWidgets('shows the navigation tabs in french', (tester) async {
        await tester.pumpNotaApp(locale: const Locale('fr'));

        expect(find.text('Accueil'), findsOneWidget);
        expect(find.text('Journal'), findsOneWidget);
        expect(find.text('Aliments'), findsOneWidget);
      });
    });

    group('theme', () {
      testWidgets('uses the dark theme when the device is in dark mode', (
        tester,
      ) async {
        await tester.pumpNotaApp(brightness: Brightness.dark);

        final context = tester.element(find.byType(HomeScreen));
        expect(Theme.of(context).brightness, Brightness.dark);
      });
    });

    group('navigation', () {
      testWidgets('shows the journal screen when the journal tab is tapped', (
        tester,
      ) async {
        await tester.pumpNotaApp();
        await tester.tap(find.text('Journal'));

        await tester.pumpAndSettle();

        expect(find.text('Nothing logged for this day.'), findsOneWidget);
      });
      testWidgets('shows the foods screen when the foods tab is tapped', (
        tester,
      ) async {
        await tester.pumpNotaApp();
        await tester.tap(find.text('Foods'));

        await tester.pumpAndSettle();

        expect(find.text('No foods yet.'), findsOneWidget);
      });

      testWidgets('shows the not found screen for an unknown location', (
        tester,
      ) async {
        await tester.pumpNotaApp(location: '/does-not-exist');

        expect(find.text("This page doesn't exist."), findsOneWidget);
      });
    });
  });
}
