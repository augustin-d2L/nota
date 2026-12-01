import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:nota/ui/core/themes/app_theme.dart';
import 'package:nota/ui/core/themes/nota_colors.dart';

double contrastRatio(Color a, Color b) {
  final la = a.computeLuminance();
  final lb = b.computeLuminance();
  final (lighter, darker) = la > lb ? (la, lb) : (lb, la);
  return (lighter + 0.05) / (darker + 0.05);
}

void main() {
  for (final brightness in Brightness.values) {
    group('NotaColors in $brightness theme', () {
      final theme = buildAppTheme(brightness);
      final colors = theme.extension<NotaColors>()!;
      final surface = theme.colorScheme.surface;

      test('macro colors stand out from the surface', () {
        expect(contrastRatio(colors.protein, surface), greaterThanOrEqualTo(3));
        expect(
          contrastRatio(colors.carbohydrate, surface),
          greaterThanOrEqualTo(3),
        );
        expect(contrastRatio(colors.fat, surface), greaterThanOrEqualTo(3));
      });
      test('positive color is readable as text', () {
        expect(
          contrastRatio(colors.positive, surface),
          greaterThanOrEqualTo(4.5),
        );
      });
      test('macro colors are distinguishable from each other', () {
        expect(
          contrastRatio(colors.protein, colors.carbohydrate),
          greaterThanOrEqualTo(1.4),
        );
        expect(
          contrastRatio(colors.protein, colors.fat),
          greaterThanOrEqualTo(1.4),
        );
        expect(
          contrastRatio(colors.carbohydrate, colors.fat),
          greaterThanOrEqualTo(1.4),
        );
      });
    });
  }
  test('copyWith keeps the colors that are not replaced', () {
    const replacement = Color(0xFF000000);
    final copy = NotaColors.light.copyWith(fat: replacement);
    expect(copy.fat, replacement);
    expect(copy.protein, NotaColors.light.protein);
    expect(copy.carbohydrate, NotaColors.light.carbohydrate);
    expect(copy.positive, NotaColors.light.positive);
  });
}
