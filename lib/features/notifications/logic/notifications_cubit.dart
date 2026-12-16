import 'dart:async';
import 'package:flutter/foundation.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:lifeflow/features/notifications/domain/entities/notifications_entity.dart';
import 'package:lifeflow/features/notifications/domain/repositories/notifications_repository.dart';
import 'package:lifeflow/features/notifications/logic/notifications_state.dart';

class NotificationsCubit extends Cubit<NotificationsState> {
  final NotificationsRepository _repository;
  StreamSubscription<List<NotificationEntity>>? _subscription;
  NotificationsCubit(this._repository) : super(const NotificationsInitial());

  void watchNotifications() {
    if (_subscription != null || isClosed) return;

    emit(const NotificationsLoading());
    try {
      _subscription = _repository.watchNotifications().listen(
        (notifications) {
          if (isClosed) return;

          emit(NotificationsSuccess(notifications));
        },
        // ignore: non_constant_identifier_names
        onError: (Object error, StackTrace stackTrace) {
          debugPrint('Notifications Error: $error');

          if (isClosed) return;

          emit(
            const NotificationsFailure(
              'Unable to load notifications. Please try again.',
            ),
          );
        },
      );
    } catch (error) {
      if (isClosed) return;
      emit(const NotificationsFailure('Unable to load notifications.'));
    }
  }

  Future<void> retry() async {
    await _subscription?.cancel();

    _subscription = null;
    if (!isClosed) {
      watchNotifications();
    }
  }

  @override
  Future<void> close() async {
    await _subscription?.cancel();
    return super.close();
  }
}
