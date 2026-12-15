import 'package:flutter/material.dart';

/// Brand palette.
abstract final class BrandColors {
  static const slate = Color(0xFF344955);
  static const slateLight = Color(0xFF4A6572);
  static const slateDark = Color(0xFF232F34);
  static const amber = Color(0xFFF9AA33);
  static const success = Color(0xFF4CAF50);
}

/// Extra colours that don't fit in [ColorScheme].
@immutable
class AppColors extends ThemeExtension<AppColors> {
  const AppColors({
    required this.heroGradient,
    required this.scrim,
    required this.accent,
    required this.success,
    required this.glass,
  });

  final List<Color> heroGradient;
  final Color scrim;
  final Color accent;
  final Color success;
  final Color glass;

  static const light = AppColors(
    heroGradient: [
      BrandColors.slateDark,
      BrandColors.slate,
      BrandColors.slateLight,
    ],
    scrim: Color(0xB3000000),
    accent: BrandColors.amber,
    success: BrandColors.success,
    glass: Color(0xCCFFFFFF),
  );

  static const dark = AppColors(
    heroGradient: [Color(0xFF0E1417), BrandColors.slateDark, BrandColors.slate],
    scrim: Color(0xCC000000),
    accent: BrandColors.amber,
    success: Color(0xFF81C784),
    glass: Color(0xB31E2427),
  );

  @override
  AppColors copyWith({
    List<Color>? heroGradient,
    Color? scrim,
    Color? accent,
    Color? success,
    Color? glass,
  }) => AppColors(
    heroGradient: heroGradient ?? this.heroGradient,
    scrim: scrim ?? this.scrim,
    accent: accent ?? this.accent,
    success: success ?? this.success,
    glass: glass ?? this.glass,
  );

  @override
  AppColors lerp(covariant AppColors? other, double t) {
    if (other == null) return this;
    return AppColors(
      heroGradient: [
        for (var i = 0; i < heroGradient.length; i++)
          Color.lerp(heroGradient[i], other.heroGradient[i], t)!,
      ],
      scrim: Color.lerp(scrim, other.scrim, t)!,
      accent: Color.lerp(accent, other.accent, t)!,
      success: Color.lerp(success, other.success, t)!,
      glass: Color.lerp(glass, other.glass, t)!,
    );
  }
}

extension AppColorsX on BuildContext {
  AppColors get appColors => Theme.of(this).extension<AppColors>()!;
}
