import 'package:flutter/material.dart';

const Color brandIndigo = Color(0xFF3047A8);

ThemeData buildAppTheme(Brightness brightness) {
  final colorScheme = ColorScheme.fromSeed(
    seedColor: brandIndigo,
    brightness: brightness,
    dynamicSchemeVariant: DynamicSchemeVariant.fidelity,
  );
  return ThemeData(colorScheme: colorScheme, fontFamily: 'PlusJakartaSans');
}
