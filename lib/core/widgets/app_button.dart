import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:lifeflow/core/theming/theme_extension.dart';
import 'package:material_ui/material_ui.dart';

class AppButton extends StatelessWidget {
  final double? borderRadius;
  final VoidCallback? onPressed;
  final String buttonText;
  final TextStyle? textStyle;
  final Color? backgroundColor;
  final double? buttonWidth;
  final double? buttonHeight;
  final double? verticalPadding;
  final double? horizontalPadding;
  final Color? color;

  const AppButton({
    super.key,
    this.borderRadius,
    required this.onPressed,
    required this.buttonText,
    this.textStyle,
    this.backgroundColor,
    this.buttonWidth,
    this.buttonHeight,
    this.verticalPadding,
    this.horizontalPadding,
    this.color,
  });

  @override
  Widget build(BuildContext context) {
    final buttonBackgroundColor = backgroundColor ?? context.primaryColor;

    final buttonForegroundColor =
        color ??
        (backgroundColor == null
            ? context.onPrimaryColor
            : ThemeData.estimateBrightnessForColor(buttonBackgroundColor) ==
                Brightness.dark
            ? Colors.white
            : Colors.black);

    return SizedBox(
      width: buttonWidth?.w ?? double.infinity,

      child: TextButton(
        onPressed: onPressed,

        style: TextButton.styleFrom(
          backgroundColor: buttonBackgroundColor,

          foregroundColor: buttonForegroundColor,

          disabledBackgroundColor: context.colors.onSurface.withValues(
            alpha: 0.12,
          ),

          disabledForegroundColor: context.colors.onSurface.withValues(
            alpha: 0.38,
          ),

          textStyle:
              textStyle ??
              TextStyle(fontSize: 16.sp, fontWeight: FontWeight.w600),

          minimumSize: Size(0, buttonHeight?.h ?? 50.h),

          padding: EdgeInsets.symmetric(
            horizontal: horizontalPadding?.w ?? 12.w,
            vertical: verticalPadding?.h ?? 0,
          ),

          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(borderRadius ?? 16),
          ),
        ),

        child: Text(buttonText),
      ),
    );
  }
}
