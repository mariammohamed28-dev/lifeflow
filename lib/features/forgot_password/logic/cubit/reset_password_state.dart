import 'package:equatable/equatable.dart';

abstract class ResetPasswordState extends Equatable {
  const ResetPasswordState();
  @override
  List<Object?> get props => [];
}

final class ResetPasswordInitial extends ResetPasswordState {
  const ResetPasswordInitial();
}

final class ResetPasswordLoadingState extends ResetPasswordState {
  const ResetPasswordLoadingState();
}

final class ResetPasswordSuccessState extends ResetPasswordState {
  const ResetPasswordSuccessState();
}

final class ResetPasswordFailureState extends ResetPasswordState {
  final String errMessage;

  const ResetPasswordFailureState({required this.errMessage});

  @override
  List<Object?> get props => [errMessage];
}
