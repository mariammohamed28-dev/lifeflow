import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:lifeflow/core/theming/styles.dart';
import 'package:lifeflow/core/theming/theme_extension.dart';
import 'package:material_ui/material_ui.dart';

class AppTextFormField extends StatelessWidget {
  final EdgeInsetsGeometry? contentPadding;
  final InputBorder? focusedBorder;
  final InputBorder? enabledBorder;
  final TextStyle? inputTextStyle;
  final TextStyle? hintStyle;
  final String hintText;
  final bool? isObscureText;
  final Widget? suffixIcon;
  final Color? backgroundColor;
  final TextEditingController? controller;
  final FormFieldValidator<String> validator;
  final TextInputType? keyboardType;

  const AppTextFormField({
    super.key,
    this.contentPadding,
    this.focusedBorder,
    this.enabledBorder,
    this.inputTextStyle,
    this.hintStyle,
    required this.hintText,
    this.isObscureText,
    this.suffixIcon,
    this.backgroundColor,
    this.controller,
    this.keyboardType,
    required this.validator,
  });

  @override
  Widget build(BuildContext context) {
    return TextFormField(
      controller: controller,

      keyboardType: keyboardType,

      validator: validator,

      obscureText: isObscureText ?? false,

      cursorColor: context.primaryColor,

      style: (inputTextStyle ?? TextStyles.font14DarkRedMedium).copyWith(
        color: context.textColor,
      ),

      decoration: InputDecoration(
        isDense: true,

        contentPadding:
            contentPadding ??
            EdgeInsets.symmetric(horizontal: 20.w, vertical: 18.h),

        focusedBorder:
            focusedBorder ??
            OutlineInputBorder(
              borderSide: BorderSide(color: context.primaryColor, width: 1.3),
              borderRadius: BorderRadius.circular(16),
            ),

        enabledBorder:
            enabledBorder ??
            OutlineInputBorder(
              borderSide: BorderSide(color: context.borderColor, width: 1.3),
              borderRadius: BorderRadius.circular(16),
            ),

        errorBorder: OutlineInputBorder(
          borderSide: BorderSide(color: context.errorColor, width: 1.3),
          borderRadius: BorderRadius.circular(16),
        ),

        focusedErrorBorder: OutlineInputBorder(
          borderSide: BorderSide(color: context.errorColor, width: 1.3),
          borderRadius: BorderRadius.circular(16),
        ),

        hintStyle: (hintStyle ?? TextStyles.font14LightGreyRegular).copyWith(
          color: context.secondaryTextColor,
        ),

        hintText: hintText,

        suffixIcon: suffixIcon,

        suffixIconColor: context.iconColor,

        fillColor: backgroundColor ?? context.inputColor,

        filled: true,
      ),
    );
  }
}
