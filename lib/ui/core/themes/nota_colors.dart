import 'package:flutter/material.dart';

@immutable
class NotaColors extends ThemeExtension<NotaColors> {
  const NotaColors({
    required this.protein,
    required this.carbohydrate,
    required this.fat,
    required this.positive,
  });

  final Color protein;
  final Color carbohydrate;
  final Color fat;
  final Color positive;

  static const light = NotaColors(
    protein: Color(0xff006a97),
    carbohydrate: Color(0xffcf6b00),
    fat: Color(0xff563587),
    positive: Color(0xff865300),
  );

  static const dark = NotaColors(
    protein: Color(0xff6eb2e0),
    carbohydrate: Color(0xffffd4b8),
    fat: Color(0xff9a7fc4),
    positive: Color(0xffffb960),
  );

  static NotaColors forBrightness(Brightness brightness) =>
      switch (brightness) {
        Brightness.light => light,
        Brightness.dark => dark,
      };

  static NotaColors of(BuildContext context) =>
      Theme.of(context).extension<NotaColors>()!;

  @override
  NotaColors copyWith({
    Color? protein,
    Color? carbohydrate,
    Color? fat,
    Color? positive,
  }) {
    return NotaColors(
      protein: protein ?? this.protein,
      carbohydrate: carbohydrate ?? this.carbohydrate,
      fat: fat ?? this.fat,
      positive: positive ?? this.positive,
    );
  }

  @override
  NotaColors lerp(NotaColors? other, double t) {
    if (other == null) return this;
    return NotaColors(
      protein: Color.lerp(protein, other.protein, t)!,
      carbohydrate: Color.lerp(carbohydrate, other.carbohydrate, t)!,
      fat: Color.lerp(fat, other.fat, t)!,
      positive: Color.lerp(positive, other.positive, t)!,
    );
  }
}
