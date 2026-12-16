import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:lifeflow/features/sign_up/presentation/widgets/sign_up_birth_date_field.dart';
import 'package:lifeflow/features/sign_up/presentation/widgets/sign_up_blood_type_field.dart';
import 'package:lifeflow/features/sign_up/presentation/widgets/sign_up_photo_picker.dart';
import 'package:material_ui/material_ui.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:lifeflow/core/functions/custom_toast.dart';
import 'package:lifeflow/core/helpers/app_regex.dart';
import 'package:lifeflow/core/helpers/extensions.dart';
import 'package:lifeflow/core/helpers/spacing.dart';
import 'package:lifeflow/core/theming/colors.dart';
import 'package:lifeflow/core/theming/styles.dart';
import 'package:lifeflow/core/widgets/app_button.dart';
import 'package:lifeflow/core/widgets/app_text_form_field.dart';
import 'package:lifeflow/features/sign_up/logic/cubit/sign_up_cubit.dart';
import 'package:lifeflow/features/sign_up/logic/cubit/sign_up_state.dart';
import 'package:lifeflow/features/sign_up/presentation/widgets/terms_and_condition.dart';

class SignUpForm extends StatelessWidget {
  const SignUpForm({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<SignUpCubit, SignUpState>(
      listener: (context, state) {
        if (state is SignupSuccessState) {
          showToast(state.message);
          customReplacementNavigate(context, "/loginScreen");
        } else if (state is SignupFailureState) {
          showToast(state.errMessage);
        }
      },
      builder: (context, state) {
        final signupCubit = context.read<SignUpCubit>();
        return AbsorbPointer(
          absorbing: signupCubit.isBusy,
          child: Form(
            key: signupCubit.signupFormKey,
            child: Column(
              children: [
                if (SignUpCubit.enablePhotoUpload)
                  SignUpPhotoPicker(cubit: signupCubit),

                verticalSpace(16.h),
                AppTextFormField(
                  hintText: 'Name:',
                  controller: signupCubit.nameController,

                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return 'Please enter Your Name';
                    }
                    return null;
                  },
                ),
                verticalSpace(8),
                AppTextFormField(
                  hintText: 'Phone Number:',
                  controller: signupCubit.phoneController,
                  validator: (value) {
                    if (value == null ||
                        value.isEmpty ||
                        !AppRegex.isPhoneNumberValid(value.trim())) {
                      return 'Please enter a valid phone number';
                    }
                    return null;
                  },
                ),
                verticalSpace(8),
                AppTextFormField(
                  hintText: 'Email:',
                  controller: signupCubit.emailController,
                  validator: (value) {
                    final email = value?.trim() ?? '';

                    if (email.isEmpty || !AppRegex.isEmailValid(email)) {
                      return 'Please enter a valid email';
                    }
                    return null;
                  },
                ),

                verticalSpace(8),
                SignUpBirthDateField(cubit: signupCubit),
                verticalSpace(8),
                AppTextFormField(
                  hintText: 'Governorate / City:',

                  controller: signupCubit.addressController,

                  validator: (value) {
                    final address = value?.trim() ?? '';

                    if (address.isEmpty) {
                      return 'Please enter your governorate or city';
                    }

                    if (address.length > 100) {
                      return 'Address must not exceed 100 characters';
                    }

                    return null;
                  },
                ),
                verticalSpace(8),

                AppTextFormField(
                  hintText: 'Gender',
                  controller: signupCubit.genderController,
                  validator: (value) {
                    if (value == null || value.trim().isEmpty) {
                      return 'Please enter a valid Gender';
                    }
                    return null;
                  },
                ),
                verticalSpace(8),
                SignUpBloodTypeField(cubit: signupCubit),

                verticalSpace(8),
                AppTextFormField(
                  hintText: 'Password:',
                  controller: signupCubit.passwordController,
                  isObscureText: true,
                  validator: (value) {
                    final password = value ?? '';
                    if (password.isEmpty) {
                      return 'Please enter a valid password';
                    }
                    if (!AppRegex.isPasswordValid(password)) {
                      return 'Password must contain uppercase, lowercase, number, special character and at least 8 characters';
                    }
                    return null;
                  },
                ),
                verticalSpace(8),
                AppTextFormField(
                  hintText: 'Password Confirmation:',
                  controller: signupCubit.passwordConfirmationController,
                  isObscureText: true,

                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return 'Please confirm your password';
                    }
                    if (value != signupCubit.passwordController.text) {
                      return 'Password do not Match';
                    }
                    return null;
                  },
                ),

                verticalSpace(8),

                const TermsAndConditionText(),
                verticalSpace(16),
                if (state is SignupLoadingState)
                  const CircularProgressIndicator(color: ColorsManager.mainRed)
                else
                  AppButton(
                    color:
                        signupCubit.termsAndConditionsCheckBoxValue &&
                                !signupCubit.isBusy
                            ? null
                            : ColorsManager.deepGrey,

                    onPressed: () async {
                      if (signupCubit.isBusy) return;

                      if (!signupCubit.termsAndConditionsCheckBoxValue) {
                        showToast("Please accept Terms & Conditions");
                        return;
                      }
                      FocusScope.of(context).unfocus();
                      await signupCubit.signUpWithEmailAndPassword();
                    },

                    buttonText: 'Create Account',
                    textStyle: TextStyles.font16WhiteSemiBold,
                  ),
              ],
            ),
          ),
        );
      },
    );
  }
}
