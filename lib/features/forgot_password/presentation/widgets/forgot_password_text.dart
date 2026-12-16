import 'package:material_ui/material_ui.dart';
import 'package:lifeflow/core/helpers/spacing.dart';
import 'package:lifeflow/core/theming/styles.dart';

class ForgotPasswordText extends StatelessWidget {
  const ForgotPasswordText({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Text(
          'Forgot Password',
          style: TextStyles.font24BlackBold,
          textAlign: TextAlign.center,
        ),
        verticalSpace(18),
        Text(
          'Enter your registered email address. '
          'We will send you a link to reset your password.',
          style: TextStyles.font14LightGreyRegular,
          textAlign: TextAlign.center,
        ),
      ],
    );
  }
}
