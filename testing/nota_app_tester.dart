import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:nota/app.dart';
import 'package:nota/routing/routes.dart';

extension NotaAppTester on WidgetTester {
  Future<void> pumpNotaApp({
    Locale locale = const Locale('en'),
    Brightness brightness = Brightness.light,
    double textScale = 1.0,
    String location = Routes.home,
  }) async {
    platformDispatcher.localesTestValue = [locale];
    addTearDown(platformDispatcher.clearLocalesTestValue);

    platformDispatcher.platformBrightnessTestValue = brightness;
    addTearDown(platformDispatcher.clearPlatformBrightnessTestValue);

    platformDispatcher.textScaleFactorTestValue = textScale;
    addTearDown(platformDispatcher.clearTextScaleFactorTestValue);

    await pumpWidget(NotaApp(initialLocation: location));
  }
}
