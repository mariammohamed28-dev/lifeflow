import 'package:flutter/gestures.dart';
import 'package:material_ui/material_ui.dart';
import 'package:lifeflow/core/theming/styles.dart';
import 'package:lifeflow/features/splash/presentation/splash_screen.dart';

class DontHaveAccountText extends StatelessWidget {
  const DontHaveAccountText({super.key});

  @override
  Widget build(BuildContext context) {
    return RichText(
      textAlign: TextAlign.center,
      text: TextSpan(
        children: [
          TextSpan(
            text: 'Don\'t Have an Account?',
            style: TextStyles.font13DarkRedRegular,
          ),
          TextSpan(
            text: '  Sign Up',
            style: TextStyles.font14RedSemiBold,
            recognizer:
                TapGestureRecognizer()
                  ..onTap = () {
                    delayedNavigate(context, "/signUpScreen");
                  },
          ),
        ],
      ),
    );
  }
}
