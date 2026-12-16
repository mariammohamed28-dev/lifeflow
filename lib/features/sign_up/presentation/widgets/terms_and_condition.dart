import 'package:material_ui/material_ui.dart';
import 'package:lifeflow/core/theming/styles.dart';
import 'package:lifeflow/features/sign_up/presentation/widgets/custom_ckeck_box.dart';

class TermsAndConditionText extends StatelessWidget {
  const TermsAndConditionText({super.key});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        const CustomCheckBox(),
        Text.rich(
          TextSpan(
            children: [
              TextSpan(
                text: "iHaveAgreeToOur",
                style: TextStyles.font12GreyRegular,
              ),
              TextSpan(
                text: "Terms & Conditions",
                style: TextStyles.font12DarkRedRegular.copyWith(
                  decoration: TextDecoration.underline,
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}
