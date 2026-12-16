import 'package:material_ui/material_ui.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:lifeflow/core/helpers/extensions.dart';
import 'package:lifeflow/core/helpers/spacing.dart';
import 'package:lifeflow/core/theming/styles.dart';
import 'package:lifeflow/features/login/presentation/widgets/dont_have_account.dart';
import 'package:lifeflow/features/login/presentation/widgets/email_and_password.dart';
import 'package:lifeflow/features/login/presentation/widgets/terms_and_conditions.dart';

class LoginScreen extends StatelessWidget {
  const LoginScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: 18.w, vertical: 30.h),
          child: SingleChildScrollView(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,

              children: [
                verticalSpace(40.h),
                Text('Welcome Back!', style: TextStyles.font32RedBold),
                verticalSpace(8),
                Text(
                  'We\'re excited to have you back, can\'t wait to see what you\'ve been up to since you last logged in.',
                  style: TextStyles.font14GreyRegular,
                ),
                verticalSpace(36.h),
                Column(
                  children: [
                    const EmailAndPassword(),
                    verticalSpace(16.h),
                    Align(
                      alignment: AlignmentDirectional.centerEnd,
                      child: TextButton(
                        onPressed: () {
                          customNavigate(context, '/forgotPassword');
                        },
                        child: Text(
                          'Forgot Password?',
                          style: TextStyles.font13RedRegular,
                        ),
                      ),
                    ),
                    verticalSpace(16.h),
                    const TermsAndConditionsText(),
                    verticalSpace(20.h),
                    const DontHaveAccountText(),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
