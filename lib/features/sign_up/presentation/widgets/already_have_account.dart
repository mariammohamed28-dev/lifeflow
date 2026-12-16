// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'package:flutter/gestures.dart';
import 'package:material_ui/material_ui.dart';

import 'package:lifeflow/core/theming/styles.dart';
import 'package:lifeflow/features/splash/presentation/splash_screen.dart';

class AlreadyHaveAccountText extends StatelessWidget {
  const AlreadyHaveAccountText({super.key});

  @override
  Widget build(BuildContext context) {
    return RichText(
      textAlign: TextAlign.center,
      text: TextSpan(
        children: [
          TextSpan(
            text: 'Already have an account?',
            style: TextStyles.font13DarkRedRegular,
          ),
          TextSpan(
            text: '  Login',
            style: TextStyles.font13RedSemiBold,
            recognizer:
                TapGestureRecognizer()
                  ..onTap = () {
                    delayedNavigate(context, "/loginScreen");
                  },
          ),
        ],
      ),
    );
  }
}
