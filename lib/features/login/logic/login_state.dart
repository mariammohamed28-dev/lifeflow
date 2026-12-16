import 'package:equatable/equatable.dart';

class LoginState extends Equatable {
  const LoginState();
  @override
  List<Object?> get props => [];
}

final class LoginInitial extends LoginState {
  const LoginInitial();
}

final class LoginLoadingState extends LoginState {
  const LoginLoadingState();
}

final class LoginSuccessState extends LoginState {
  const LoginSuccessState();
}

final class LoginFailureState extends LoginState {
  final String errMessage;

  const LoginFailureState({required this.errMessage});

  @override
  List<Object?> get props => [errMessage];
}
