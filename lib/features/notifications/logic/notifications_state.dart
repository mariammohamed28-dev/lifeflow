import 'package:equatable/equatable.dart';
import 'package:lifeflow/features/notifications/domain/entities/notifications_entity.dart';

abstract class NotificationsState extends Equatable {
  const NotificationsState();

  @override
  List<Object?> get props => [];
}

class NotificationsInitial extends NotificationsState {
  const NotificationsInitial();
}

class NotificationsLoading extends NotificationsState {
  const NotificationsLoading();
}

class NotificationsSuccess extends NotificationsState {
  final List<NotificationEntity> notifications;

  const NotificationsSuccess(this.notifications);

  @override
  List<Object?> get props => [notifications];
}

class NotificationsFailure extends NotificationsState {
  final String errorMessage;

  const NotificationsFailure(this.errorMessage);

  @override
  List<Object?> get props => [errorMessage];
}
