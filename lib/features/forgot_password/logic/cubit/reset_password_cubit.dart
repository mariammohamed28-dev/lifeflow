import 'package:firebase_auth/firebase_auth.dart';
import 'package:material_ui/material_ui.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:lifeflow/features/forgot_password/logic/cubit/reset_password_state.dart';

class ResetPasswordCubit extends Cubit<ResetPasswordState> {
  ResetPasswordCubit() : super(ResetPasswordInitial());
  final TextEditingController emailController = TextEditingController();

  final GlobalKey<FormState> forgotPasswordFormKey = GlobalKey<FormState>();

  Future<void> resetPasswordWithLink() async {
    if (!forgotPasswordFormKey.currentState!.validate()) {
      return;
    }
    try {
      emit(const ResetPasswordLoadingState());

      await FirebaseAuth.instance.sendPasswordResetEmail(
        email: emailController.text.trim(),
      );
      emit(const ResetPasswordSuccessState());
    } on FirebaseAuthException catch (e) {
      String message;
      switch (e.code) {
        case 'user-not-found':
          message = 'Unable to find an Account With this email.';
          break;
        case 'invalid-email':
          message = 'Plaese Enter a valid email address.';
          break;
        case 'too-many-requests':
          message = 'Too Many Requests. Please try again later.';
          break;
        case 'network-request-failed':
          message = 'Plaese Check Your Internet Connection.';
          break;

        default:
          message = 'Failed to reset password. Please try again.';
      }
      emit(ResetPasswordFailureState(errMessage: message));
    } catch (e) {
      emit(
        const ResetPasswordFailureState(
          errMessage: 'Something Went Wrong. Please try again.',
        ),
      );
    }
  }
}
