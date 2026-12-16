import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:lifeflow/core/helpers/spacing.dart';
import 'package:lifeflow/core/theming/styles.dart';
import 'package:lifeflow/core/theming/theme_extension.dart';
import 'package:lifeflow/core/widgets/app_button.dart';
import 'package:material_ui/material_ui.dart';

class ProfileErrorView extends StatelessWidget {
  final String message;
  final VoidCallback onRetry;
  final bool isUnauthenticated;

  const ProfileErrorView({
    super.key,
    required this.message,
    required this.onRetry,
    this.isUnauthenticated = false,
  });

  @override
  Widget build(BuildContext context) {
    return Center(
      child: SingleChildScrollView(
        padding: EdgeInsets.all(24.w),

        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(
              Icons.error_outline_rounded,
              size: 56.sp,
              color: context.primaryColor,
            ),

            verticalSpace(16.h),
            Text(
              isUnauthenticated ? 'Session ended' : 'Unable to load profile',
              textAlign: TextAlign.center,
              style: TextStyles.font22BlackBold.adaptive(context),
            ),

            verticalSpace(8.h),
            Text(
              message,
              textAlign: TextAlign.center,
              style: TextStyles.font12GreyRegular.adaptiveSecondary(context),
            ),

            verticalSpace(24.h),
            AppButton(
              buttonWidth: 150.w,
              buttonHeight: 50.h,
              borderRadius: 16,

              buttonText: isUnauthenticated ? 'Log In' : 'Try Again',

              textStyle: TextStyles.font16WhiteSemiBold,
              onPressed: onRetry,
            ),
          ],
        ),
      ),
    );
  }
}
