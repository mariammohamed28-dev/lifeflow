import 'package:lifeflow/core/theming/colors.dart';
import 'package:material_ui/material_ui.dart';

class AppTheme {
  AppTheme._();

  static final ThemeData lightTheme = _buildTheme(isDark: false);

  static final ThemeData darkTheme = _buildTheme(isDark: true);

  static ThemeData _buildTheme({required bool isDark}) {
    final brightness = isDark ? Brightness.dark : Brightness.light;

    final primary = isDark ? AppColors.darkPrimary : AppColors.primary;

    final background =
        isDark ? AppColors.darkBackground : AppColors.lightBackground;

    final surface = isDark ? AppColors.darkSurface : AppColors.lightSurface;

    final text = isDark ? AppColors.darkText : AppColors.lightText;

    final secondaryText =
        isDark ? AppColors.darkSecondaryText : AppColors.lightSecondaryText;

    final border = isDark ? AppColors.darkBorder : AppColors.lightBorder;

    final colorScheme = ColorScheme.fromSeed(
      seedColor: AppColors.primary,
      brightness: brightness,
    ).copyWith(
      primary: primary,
      onPrimary: isDark ? const Color(0xFF380000) : AppColors.white,
      surface: surface,
      onSurface: text,
      onSurfaceVariant: secondaryText,
      outline: border,
      outlineVariant: border,
    );

    return ThemeData(
      useMaterial3: true,

      brightness: brightness,

      colorScheme: colorScheme,

      primaryColor: primary,

      scaffoldBackgroundColor: background,

      canvasColor: surface,

      cardColor: surface,

      dividerColor: border,

      textTheme: ThemeData(
        brightness: brightness,
      ).textTheme.apply(bodyColor: text, displayColor: text),

      iconTheme: IconThemeData(color: text),

      drawerTheme: DrawerThemeData(backgroundColor: surface),

      dividerTheme: DividerThemeData(color: border, thickness: 1),

      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          backgroundColor: primary,
          foregroundColor: colorScheme.onPrimary,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
          ),
        ),
      ),
    );
  }
}
