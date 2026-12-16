import 'package:material_ui/material_ui.dart';

class ColorsManager {
  static const Color mainRed = Color(0xFFD20D0D);
  static const Color darkRed = Color(0xFF242424);
  static const Color grey = Color(0xFF757575);
  static const Color lightGrey = Color(0xFFC2C2C2);
  static const Color lighterGrey = Color(0xFFEDEDED);
  static const Color moreLightGrey = Color(0xFFFDFDFF);
  static const Color moreLighterGrey = Color(0xFFF5F5F5);
  static const Color primaryColor = Color(0xFFC49E85);
  static const Color offWhite = Color(0xFFF8F4F9);
  static const Color deepBrown = Color(0xFF6B4B3E);
  static const Color warmGrey = Color(0xFFC4C4C4);
  static const Color deepGrey = Color(0xFF6F6460);
  static const Color lightingGrey = Color(0xFFB4B4B4);
  static const Color black = Color(0xFF333333);
}

class AppColors {
  AppColors._();

  static const Color primary = Color(0xFFD20C0C);
  static const Color darkPrimary = Color(0xFFFF7777);

  static const Color lightBackground = Color(0xFFFFFFFF);
  static const Color lightSurface = Color(0xFFFFFFFF);
  static const Color lightText = Color(0xFF171717);
  static const Color lightSecondaryText = Color(0xFF757575);
  static const Color lightBorder = Color(0xFFE5E5E5);
  static const Color lightInput = Color(0xFFF5F5F5);

  static const Color darkBackground = Color(0xFF121212);
  static const Color darkSurface = Color(0xFF1E1E1E);
  static const Color darkText = Color(0xFFF5F5F5);
  static const Color darkSecondaryText = Color(0xFFBDBDBD);
  static const Color darkBorder = Color(0xFF3D3D3D);
  static const Color darkInput = Color(0xFF262626);

  static const Color white = Colors.white;
  static const Color success = Color(0xFF2E7D32);
  static const Color error = Color(0xFFD32F2F);
  static const Color warning = Color(0xFFF9A825);
  static const Color transparent = Colors.transparent;
}

class HomeColors {
  HomeColors._();

  static const Color primaryRed = Color(0xFFD20C0C);

  static const Color deepRed = Color(0xFF920B22);

  static bool isDark(BuildContext context) {
    return Theme.of(context).brightness == Brightness.dark;
  }

  static Color background(BuildContext context) {
    return isDark(context) ? const Color(0xFF121214) : const Color(0xFFF8F8FA);
  }

  static Color surface(BuildContext context) {
    return isDark(context) ? const Color(0xFF202024) : Colors.white;
  }

  static Color primaryText(BuildContext context) {
    return isDark(context) ? const Color(0xFFF5F5F7) : const Color(0xFF202024);
  }

  static Color secondaryText(BuildContext context) {
    return isDark(context) ? const Color(0xFFA5A5AF) : const Color(0xFF71717A);
  }

  static Color accentRed(BuildContext context) {
    return isDark(context) ? const Color(0xFFFF696F) : primaryRed;
  }

  static Color softRed(BuildContext context) {
    return isDark(context) ? const Color(0xFF432126) : const Color(0xFFFCE8E8);
  }

  static Color border(BuildContext context) {
    return isDark(context) ? const Color(0xFF303036) : const Color(0xFFECECEF);
  }

  static Color success(BuildContext context) {
    return isDark(context) ? const Color(0xFF80CA97) : const Color(0xFF287A44);
  }

  static Color softGreen(BuildContext context) {
    return isDark(context) ? const Color(0xFF20392B) : const Color(0xFFE8F5EC);
  }

  static List<BoxShadow> cardShadow(BuildContext context) {
    return isDark(context)
        ? []
        : [
          BoxShadow(
            color: Colors.black.withAlpha(8),
            blurRadius: 16,
            offset: const Offset(0, 4),
          ),
        ];
  }
}
