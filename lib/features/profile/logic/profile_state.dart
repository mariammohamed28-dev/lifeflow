import 'package:equatable/equatable.dart';
import 'package:lifeflow/features/profile/data/model/user_profile_model.dart';

abstract class ProfileState extends Equatable {
  const ProfileState();

  @override
  List<Object?> get props => [];
}

class ProfileInitial extends ProfileState {
  const ProfileInitial();
}

class ProfileLoading extends ProfileState {
  const ProfileLoading();
}

class ProfileSuccess extends ProfileState {
  final UserProfileModel user;

  const ProfileSuccess(this.user);

  @override
  List<Object?> get props => [user];
}

class ProfileFailure extends ProfileState {
  final String message;

  const ProfileFailure(this.message);

  @override
  List<Object?> get props => [message];
}

class ProfileLogoutLoading extends ProfileState {
  final UserProfileModel user;
  const ProfileLogoutLoading(this.user);

  @override
  List<Object?> get props => [user];
}

class ProfileLogoutSuccess extends ProfileState {
  const ProfileLogoutSuccess();
}

class ProfileLogoutFailure extends ProfileState {
  final String message;
  final UserProfileModel user;

  const ProfileLogoutFailure({required this.message, required this.user});

  @override
  List<Object?> get props => [message, user];
}
