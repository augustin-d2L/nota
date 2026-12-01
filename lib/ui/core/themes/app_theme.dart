import 'package:flutter/material.dart';
import 'package:nota/ui/core/themes/nota_colors.dart';

const Color brandIndigo = Color(0xFF3047A8);

ThemeData buildAppTheme(Brightness brightness) {
  final colorScheme = ColorScheme.fromSeed(
    seedColor: brandIndigo,
    brightness: brightness,
    dynamicSchemeVariant: DynamicSchemeVariant.fidelity,
  );
  return ThemeData(
    colorScheme: colorScheme,
    fontFamily: 'PlusJakartaSans',
    extensions: [NotaColors.forBrightness(brightness)],
  );
}
