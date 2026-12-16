import 'dart:typed_data';

import 'package:equatable/equatable.dart';

class SignUpState extends Equatable {
  const SignUpState();
  @override
  List<Object?> get props => [];
}

final class SignUpInitial extends SignUpState {
  const SignUpInitial();
}

final class SignupLoadingState extends SignUpState {
  const SignupLoadingState();
}

final class SignupSuccessState extends SignUpState {
  final String message;

  const SignupSuccessState({required this.message});
}

final class SignupFailureState extends SignUpState {
  final String errMessage;

  const SignupFailureState({required this.errMessage});
  @override
  List<Object?> get props => [errMessage];
}

final class TermsAndConditionUpdateState extends SignUpState {
  final bool isAccepted;

  const TermsAndConditionUpdateState(this.isAccepted);

  @override
  List<Object?> get props => [isAccepted];
}

final class SignupPhotoUpdatedState extends SignUpState {
  final Uint8List? photoBytes;
  final bool isPicking;

  const SignupPhotoUpdatedState({
    required this.photoBytes,
    required this.isPicking,
  });

  @override
  List<Object?> get props => [photoBytes, isPicking];
}
