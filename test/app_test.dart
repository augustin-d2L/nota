import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:go_router/go_router.dart';
import 'package:nota/app.dart';
import 'package:nota/ui/home/widgets/home_screen.dart';

void main() {
  group('NotaApp', () {
    testWidgets('shows the home screen in English', (tester) async {
      tester.platformDispatcher.localesTestValue = const [Locale('en')];
      addTearDown(tester.platformDispatcher.clearLocalesTestValue);

      await tester.pumpWidget(const NotaApp());

      expect(find.text('Nothing logged yet today.'), findsOneWidget);
    });
    testWidgets('shows the home screen in French', (tester) async {
      tester.platformDispatcher.localesTestValue = const [Locale('fr')];
      addTearDown(tester.platformDispatcher.clearLocalesTestValue);

      await tester.pumpWidget(const NotaApp());

      expect(
        find.text("Rien de noté aujourd'hui pour l'instant."),
        findsOneWidget,
      );
    });
    testWidgets('uses the dark theme when the device is in dark mode', (
      tester,
    ) async {
      tester.platformDispatcher.platformBrightnessTestValue = Brightness.dark;
      addTearDown(tester.platformDispatcher.clearPlatformBrightnessTestValue);

      await tester.pumpWidget(const NotaApp());

      final context = tester.element(find.byType(HomeScreen));
      expect(Theme.of(context).brightness, Brightness.dark);
    });
    testWidgets('shows the journal screen when the journal tab is tapped', (
      tester,
    ) async {
      await tester.pumpWidget(const NotaApp());
      await tester.tap(find.text('Journal'));

      await tester.pumpAndSettle();

      expect(find.text('Nothing logged for this day.'), findsOneWidget);
    });
    testWidgets('shows the foods screen when the foods tab is tapped', (
      tester,
    ) async {
      await tester.pumpWidget(const NotaApp());
      await tester.tap(find.text('Foods'));

      await tester.pumpAndSettle();

      expect(find.text('No foods yet.'), findsOneWidget);
    });
    testWidgets('shows the home tab in french', (tester) async {
      tester.platformDispatcher.localesTestValue = const [Locale('fr')];
      addTearDown(tester.platformDispatcher.clearLocalesTestValue);

      await tester.pumpWidget(const NotaApp());

      expect(find.text('Accueil'), findsOneWidget);
    });
    testWidgets('shows the journal tab in french', (tester) async {
      tester.platformDispatcher.localesTestValue = const [Locale('fr')];
      addTearDown(tester.platformDispatcher.clearLocalesTestValue);

      await tester.pumpWidget(const NotaApp());

      expect(find.text('Journal'), findsOneWidget);
    });
    testWidgets('shows the foods tab in french', (tester) async {
      tester.platformDispatcher.localesTestValue = const [Locale('fr')];
      addTearDown(tester.platformDispatcher.clearLocalesTestValue);

      await tester.pumpWidget(const NotaApp());

      expect(find.text('Aliments'), findsOneWidget);
    });
    testWidgets('show not found page when redirected to a not existant page', (
      tester,
    ) async {
      await tester.pumpWidget(NotaApp());
      final router = GoRouter.of(tester.element(find.byType(HomeScreen)));

      router.go('/does-not-exist');
      await tester.pumpAndSettle();

      expect(find.text("This page doesn't exist."), findsOneWidget);
    });
  });
}
