// ignore_for_file: use_build_context_synchronously, avoid_print, unused_element

import 'package:material_ui/material_ui.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:lifeflow/core/functions/custom_toast.dart';
import 'package:lifeflow/core/functions/navigation.dart';
import 'package:lifeflow/core/helpers/app_regex.dart';
import 'package:lifeflow/core/helpers/spacing.dart';
import 'package:lifeflow/core/theming/colors.dart';
import 'package:lifeflow/core/theming/styles.dart';
import 'package:lifeflow/core/widgets/app_button.dart';
import 'package:lifeflow/core/widgets/app_text_form_field.dart';
import 'package:lifeflow/features/login/logic/login_cubit.dart';
import 'package:lifeflow/features/login/logic/login_state.dart';

class EmailAndPassword extends StatelessWidget {
  const EmailAndPassword({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<LoginCubit, LoginState>(
      listener: (context, state) {
        if (state is LoginSuccessState) {
          customReplacementNavigate(context, "/mainNavigationScreen");
        } else if (state is LoginFailureState) {
          showToast(state.errMessage);
        }
      },
      builder: (context, state) {
        final loginCubit = context.read<LoginCubit>();
        return Form(
          key: loginCubit.loginFormKey,
          child: Column(
            children: [
              AppTextFormField(
                hintText: 'Email:',
                controller: loginCubit.emailController,
                validator: (value) {
                  final email = value?.trim() ?? '';
                  if (email.isEmpty || !AppRegex.isEmailValid(email)) {
                    return 'Please enter a valid email';
                  }
                  return null;
                },
              ),
              verticalSpace(10.h),
              AppTextFormField(
                hintText: 'Password:',
                controller: loginCubit.passwordController,
                isObscureText: true,
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'Please enter a valid password';
                  }
                  return null;
                },
              ),
              verticalSpace(10.h),

              if (state is LoginLoadingState)
                const CircularProgressIndicator(color: ColorsManager.mainRed)
              else
                AppButton(
                  onPressed: () async {
                    if (!loginCubit.loginFormKey.currentState!.validate()) {
                      return;
                    }
                    await loginCubit.signInWithEmailAndPassword();
                  },
                  buttonText: 'Login',
                  textStyle: TextStyles.font16WhiteSemiBold,
                ),
            ],
          ),
        );
      },
    );
  }
}
