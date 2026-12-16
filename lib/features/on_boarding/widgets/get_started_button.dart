// ignore_for_file: public_member_api_docs, sort_constructors_first
// ignore_for_file: deprecated_member_use

import 'package:material_ui/material_ui.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:lifeflow/core/helpers/extensions.dart';
import 'package:lifeflow/core/theming/colors.dart';
import 'package:lifeflow/core/theming/styles.dart';
import 'package:lifeflow/core/widgets/app_button.dart';
import 'package:lifeflow/features/on_boarding/data/model/onboarding_model.dart';
import 'package:lifeflow/features/on_boarding/function/on_boarding.dart';

class GetStartedButton extends StatelessWidget {
  final int currentIndex;
  final PageController controller;

  const GetStartedButton({
    super.key,
    required this.currentIndex,
    required this.controller,
  });

  @override
  Widget build(BuildContext context) {
    if (currentIndex == onBoardingData.length - 1) {
      return Column(
        children: [
          AppButton(
            buttonText: 'Create Account',
            buttonHeight: 52.h,
            buttonWidth: 343.w,
            borderRadius: 16,
            backgroundColor: ColorsManager.mainRed,
            textStyle: TextStyles.font16WhiteMedium,
            onPressed: () async {
              final bool saved = await onBoardingVisited();
              if (!context.mounted) return;
              if (!saved) return;
              customReplacementNavigate(context, "/signUpScreen");
            },
          ),
          SizedBox(height: 10.h),
          GestureDetector(
            onTap: () async {
              final bool saved = await onBoardingVisited();
              if (!context.mounted) return;
              if (!saved) return;
              customReplacementNavigate(context, "/loginScreen");
            },
            child: Text('LogIn Now', style: TextStyles.font12BlackRegular),
          ),
        ],
      );
    } else {
      return AppButton(
        buttonText: 'Next',
        textStyle: TextStyles.font16WhiteMedium,
        onPressed: () {
          controller.nextPage(
            duration: const Duration(milliseconds: 200),
            curve: Curves.bounceIn,
          );
        },
      );
    }
  }
}
