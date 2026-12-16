// ignore_for_file: non_constant_identifier_names

import 'package:bloc/bloc.dart' as flutter_bloc;
import 'package:firebase_auth/firebase_auth.dart';
import 'package:material_ui/material_ui.dart';
import 'package:lifeflow/features/login/logic/login_state.dart';

class LoginCubit extends flutter_bloc.Cubit<LoginState> {
  LoginCubit() : super(const LoginInitial());
  final TextEditingController emailController = TextEditingController();
  final TextEditingController passwordController = TextEditingController();
  final GlobalKey<FormState> loginFormKey = GlobalKey<FormState>();

  Future<void> signInWithEmailAndPassword() async {
    try {
      emit(const LoginLoadingState());
      final UserCredential credential = await FirebaseAuth.instance
          .signInWithEmailAndPassword(
            email: emailController.text.trim(),
            password: passwordController.text,
          );
      final User? user = credential.user;
      if (user == null) {
        emit(
          const LoginFailureState(
            errMessage: "Unable to Login. Please try again",
          ),
        );
        return;
      }
      await user.reload();

      final User? refreshedUser = FirebaseAuth.instance.currentUser;
      if (refreshedUser == null) {
        emit(
          const LoginFailureState(
            errMessage: 'Unable to retrieve user information.',
          ),
        );
        return;
      }

      if (!refreshedUser.emailVerified) {
        try {
          await refreshedUser.sendEmailVerification();
          debugPrint('Verification Email Sent Successfully');
          debugPrint('Email: ${refreshedUser.email}');
          await FirebaseAuth.instance.signOut();
          emit(
            const LoginFailureState(
              errMessage:
                  "Verification email has been sent. Please check your inbox.",
            ),
          );
        } on FirebaseAuthException catch (e) {
          debugPrint('Verification Error Code: ${e.code}');
          debugPrint('Verification Error Message: ${e.message}');
          await FirebaseAuth.instance.signOut();
          emit(
            LoginFailureState(
              errMessage: 'Unable to send verification email: ${e.code}',
            ),
          );
        }
        return;
      }
      emit(const LoginSuccessState());
    } on FirebaseAuthException catch (e) {
      debugPrint('Login Firebase Auth Error: ${e.code}');
      debugPrint('Login Firebase Auth Message: ${e.message}');
      _handleLoginExpection(e);
    } catch (e) {
      debugPrint('Unexpected Login Error: $e');

      emit(
        const LoginFailureState(
          errMessage: "Something Went Wrong. Please Try Again",
        ),
      );
    }
  }

  void _handleLoginExpection(FirebaseAuthException e) {
    String message;
    switch (e.code) {
      case 'user-not-found':
        message = 'No Account found with this Email';
        break;
      case 'wrong-password':
      case 'invalid-credential':
        message = 'Incorrect Email Or Password';
        break;

      case 'invalid-email':
        message = 'This Account has been Disabled';
        break;
      case 'too-many-requests':
        message = 'Too many Attempts. Please try again later';
        break;
      case 'network-request-failed':
        message = 'Please Check Your Internet Connection';
        break;
      default:
        message = 'Login Failed Please try again.';
    }
    emit(LoginFailureState(errMessage: message));
  }

  @override
  Future<void> close() {
    emailController.dispose();
    passwordController.dispose();
    return super.close();
  }
}
