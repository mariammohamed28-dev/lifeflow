import 'package:lifeflow/features/notifications/domain/entities/notifications_entity.dart';

abstract interface class NotificationsRepository {
  Stream<List<NotificationEntity>> watchNotifications();
}
