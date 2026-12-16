import 'package:lifeflow/core/theming/colors.dart';
import 'package:material_ui/material_ui.dart';

extension AppThemeContext on BuildContext {
  ThemeData get appTheme => Theme.of(this);

  ColorScheme get colors => appTheme.colorScheme;

  bool get isDark => appTheme.brightness == Brightness.dark;

  Color get backgroundColor => appTheme.scaffoldBackgroundColor;

  Color get cardColor => colors.surface;

  Color get textColor => colors.onSurface;

  Color get secondaryTextColor => colors.onSurfaceVariant;

  Color get primaryColor => colors.primary;

  Color get onPrimaryColor => colors.onPrimary;

  Color get borderColor => colors.outlineVariant;

  Color get dividerColor => appTheme.dividerColor;

  Color get iconColor => colors.onSurface;

  Color get inputColor => isDark ? AppColors.darkInput : AppColors.lightInput;

  Color get errorColor => colors.error;
}

extension AdaptiveTextStyle on TextStyle {
  TextStyle adaptive(BuildContext context) {
    return copyWith(color: context.textColor);
  }

  TextStyle adaptiveSecondary(BuildContext context) {
    return copyWith(color: context.secondaryTextColor);
  }

  TextStyle adaptivePrimary(BuildContext context) {
    return copyWith(color: context.primaryColor);
  }

  TextStyle adaptiveOnPrimary(BuildContext context) {
    return copyWith(color: context.onPrimaryColor);
  }
}
