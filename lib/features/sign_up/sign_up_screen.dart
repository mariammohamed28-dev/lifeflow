import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:lifeflow/features/sign_up/logic/cubit/sign_up_cubit.dart';
import 'package:lifeflow/features/sign_up/logic/cubit/sign_up_state.dart';
import 'package:material_ui/material_ui.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:lifeflow/core/helpers/spacing.dart';
import 'package:lifeflow/core/theming/styles.dart';
import 'package:lifeflow/features/sign_up/presentation/widgets/already_have_account.dart';

import 'package:lifeflow/features/sign_up/presentation/widgets/sign_up_form.dart';

class SignUpScreen extends StatelessWidget {
  const SignUpScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<SignUpCubit, SignUpState>(
      builder: (context, state) {
        final busy =
            state is SignupLoadingState ||
            context.read<SignUpCubit>().isPickingPhoto;

        return PopScope(
          canPop: !busy,
          child: Scaffold(
            body: SafeArea(
              child: Padding(
                padding: EdgeInsets.symmetric(horizontal: 30.w, vertical: 30.h),
                child: SingleChildScrollView(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text('Create Account', style: TextStyles.font24RedBold),
                      verticalSpace(5),
                      Text(
                        'Sign up now and start exploring '
                        'all that our app has to offer.'
                        ' We\'re excited to welcome you'
                        ' to our community!',
                        style: TextStyles.font14GreyRegular,
                      ),
                      verticalSpace(20),
                      Column(
                        children: [
                          const SignUpForm(),
                          verticalSpace(30),
                          AbsorbPointer(
                            absorbing: busy,
                            child: const AlreadyHaveAccountText(),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
        );
      },
    );
  }
}
