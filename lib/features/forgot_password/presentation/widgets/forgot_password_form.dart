import 'package:material_ui/material_ui.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:lifeflow/core/functions/custom_toast.dart';
import 'package:lifeflow/core/helpers/app_regex.dart';
import 'package:lifeflow/core/helpers/extensions.dart';
import 'package:lifeflow/core/helpers/spacing.dart';
import 'package:lifeflow/core/theming/colors.dart';
import 'package:lifeflow/core/theming/styles.dart';
import 'package:lifeflow/core/widgets/app_button.dart';
import 'package:lifeflow/core/widgets/app_text_form_field.dart';
import 'package:lifeflow/features/forgot_password/logic/cubit/reset_password_cubit.dart';
import 'package:lifeflow/features/forgot_password/logic/cubit/reset_password_state.dart';

class ForgotPasswordForm extends StatelessWidget {
  const ForgotPasswordForm({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<ResetPasswordCubit, ResetPasswordState>(
      listener: (context, state) {
        if (state is ResetPasswordSuccessState) {
          showToast('Check Your Email To Reset Your Password');
          customReplacementNavigate(context, '/loginScreen');
        } else if (state is ResetPasswordFailureState) {
          showToast(state.errMessage);
        }
      },

      builder: (context, state) {
        final cubit = context.read<ResetPasswordCubit>();
        return Form(
          key: cubit.forgotPasswordFormKey,
          child: Column(
            children: [
              AppTextFormField(
                hintText: 'Email Address:',
                controller: cubit.emailController,
                validator: (value) {
                  final email = value?.trim() ?? '';
                  if (email.isEmpty || !AppRegex.isEmailValid(email)) {
                    return 'Please enter a valid email address';
                  }
                  return null;
                },
              ),
              verticalSpace(16),
              SizedBox(
                width: double.infinity,
                height: 50.h,
                child:
                    state is ResetPasswordLoadingState
                        ? const Center(
                          child: CircularProgressIndicator(
                            color: ColorsManager.mainRed,
                          ),
                        )
                        : AppButton(
                          onPressed: () {
                            cubit.resetPasswordWithLink();
                          },

                          buttonText: 'Reset Password',
                          textStyle: TextStyles.font12BlackRegular,
                        ),
              ),
            ],
          ),
        );
      },
    );
  }
}
