// import 'dart:async';

// import 'package:flutter_bloc/flutter_bloc.dart';
// import 'package:lifeflow/features/profile/data/model/user_profile_model.dart';
// import 'package:lifeflow/features/profile/data/repository/profile_repository.dart';

// import 'profile_state.dart';

// class ProfileCubit extends Cubit<ProfileState> {
//   final ProfileRepository repository;

//   StreamSubscription<UserProfileModel>? _profileSubscription;

//   ProfileCubit(this.repository) : super(const ProfileInitial());

//   void loadProfile() {
//     emit(const ProfileLoading());

//     try {
//       _profileSubscription?.cancel();

//       _profileSubscription = repository.watchUserProfile().listen(
//         (user) {
//           emit(ProfileSuccess(user));
//         },
//         onError: (error) {
//           emit(ProfileFailure(error.toString()));
//         },
//       );
//     } catch (error) {
//       emit(ProfileFailure(error.toString()));
//     }
//   }

//   Future<void> logout() async {
//     final currentState = state;

//     if (currentState is ProfileSuccess) {
//       emit(ProfileLogoutLoading(currentState.user));

//       try {
//         await repository.logout();
//         emit(const ProfileLogoutSuccess());
//       } catch (error) {
//         emit(
//           ProfileLogoutFailure(
//             message: error.toString(),
//             user: currentState.user,
//           ),
//         );
//       }
//     } else if (currentState is ProfileLogoutFailure) {
//       emit(ProfileLogoutLoading(currentState.user));

//       try {
//         await repository.logout();
//         emit(const ProfileLogoutSuccess());
//       } catch (error) {
//         emit(
//           ProfileLogoutFailure(
//             message: error.toString(),
//             user: currentState.user,
//           ),
//         );
//       }
//     }
//   }

//   @override
//   Future<void> close() {
//     _profileSubscription?.cancel();
//     return super.close();
//   }
// }
import 'dart:async';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:lifeflow/features/profile/data/model/user_profile_model.dart';
import 'package:lifeflow/features/profile/data/repository/profile_repository.dart';

import 'profile_state.dart';

class ProfileCubit extends Cubit<ProfileState> {
  final ProfileRepository repository;

  StreamSubscription<UserProfileModel>? _profileSubscription;

  bool _isLoggingOut = false;
  bool _isClosing = false;

  ProfileCubit(this.repository) : super(const ProfileInitial());

  bool get _isActive => !isClosed && !_isClosing;

  Future<void> loadProfile() async {
    if (!_isActive ||
        _isLoggingOut ||
        state is ProfileLoading ||
        state is ProfileLogoutSuccess) {
      return;
    }

    emit(const ProfileLoading());

    try {
      await _profileSubscription?.cancel();

      if (!_isActive) return;

      _watchProfile();
    } catch (error, stackTrace) {
      if (_isActive) return;
      addError(error, stackTrace);

      emit(
        const ProfileFailure('Unable to load your profile. Please try again.'),
      );
    }
  }

  void _watchProfile() {
    _profileSubscription = repository.watchUserProfile().listen(
      (user) {
        if (!_isActive || _isLoggingOut || state is ProfileLogoutSuccess) {
          return;
        }
        emit(ProfileSuccess(user));
      },
      onError: (Object error, StackTrace stackTrace) {
        if (!_isActive || _isLoggingOut || state is ProfileLogoutSuccess) {
          return;
        }
        addError(error, stackTrace);

        emit(
          const ProfileFailure(
            'Unable to load your profile. Please try again.',
          ),
        );
      },
    );
  }

  Future<void> logout() async {
    if (!_isActive || _isLoggingOut) return;

    final currentState = state;

    UserProfileModel? user;

    if (currentState is ProfileSuccess) {
      user = currentState.user;
    } else if (currentState is ProfileLogoutFailure) {
      user = currentState.user;
    }

    if (user == null) return;

    _isLoggingOut = true;

    emit(ProfileLogoutLoading(user));

    try {
      await _profileSubscription?.cancel();

      _profileSubscription = null;

      await repository.logout();

      if (!_isActive) return;

      emit(const ProfileLogoutSuccess());
    } catch (error, stackTrace) {
      if (!_isActive) return;
      addError(error, stackTrace);

      if (repository.firebaseAuth.currentUser == null) {
        emit(const ProfileLogoutSuccess());
      } else {
        emit(
          ProfileLogoutFailure(
            message: 'Unable to log out. Please try again.',
            user: user,
          ),
        );
      }
    } finally {
      _isLoggingOut = false;
    }

    if (_isActive && state is ProfileLogoutFailure) {
      try {
        _watchProfile();
      } catch (error, stackTrace) {
        addError(error, stackTrace);
      }
    }
  }

  @override
  Future<void> close() async {
    _isClosing = true;

    try {
      await _profileSubscription?.cancel();
    } finally {
      await super.close();
    }
  }
}
