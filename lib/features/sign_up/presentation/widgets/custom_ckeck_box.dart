import 'package:material_ui/material_ui.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:lifeflow/core/theming/colors.dart';
import 'package:lifeflow/features/sign_up/logic/cubit/sign_up_cubit.dart';
import 'package:lifeflow/features/sign_up/logic/cubit/sign_up_state.dart';

class CustomCheckBox extends StatelessWidget {
  const CustomCheckBox({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<SignUpCubit, SignUpState>(
      builder: (contxet, state) {
        final cubit = context.read<SignUpCubit>();

        return Checkbox(
          value: cubit.termsAndConditionsCheckBoxValue,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16.0),
          ),
          side: BorderSide(color: ColorsManager.mainRed),
          onChanged: (newValue) {
            cubit.updateTermsAndConditionCheckBox(newValue: newValue ?? false);
          },
        );
      },
    );
  }
}
