import 'package:material_ui/material_ui.dart';

abstract final class AppColors {
  static const primary = Color(0xFF0891B2);
  static const tint = Color(0xFFE6F6FA);
  static const ink = Color(0xFF0F2530);
  static const danger = Color(0xFFE5484D);
}

abstract final class AppSpacing {
  static const small = 8.0;
  static const medium = 12.0;
  static const large = 16.0;
  static const radius = 14.0;
}

abstract final class AppTheme {
  static final light = _build(
    Brightness.light,
    Colors.white,
    AppColors.ink,
    AppColors.tint,
  );
  static final dark = _build(
    Brightness.dark,
    AppColors.ink,
    AppColors.tint,
    const Color(0xFF1B3A47),
  );

  static ThemeData _build(
    Brightness brightness,
    Color surface,
    Color text,
    Color tint,
  ) {
    final colors =
        ColorScheme.fromSeed(
          seedColor: AppColors.primary,
          brightness: brightness,
        ).copyWith(
          primary: AppColors.primary,
          onPrimary: Colors.white,
          surface: surface,
          onSurface: text,
          secondaryContainer: tint,
          error: AppColors.danger,
        );
    return ThemeData(colorScheme: colors, scaffoldBackgroundColor: surface);
  }
}
