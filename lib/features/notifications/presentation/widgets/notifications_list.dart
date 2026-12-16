import 'package:lifeflow/features/notifications/domain/entities/notifications_entity.dart';
import 'package:lifeflow/features/notifications/presentation/widgets/notifications_item.dart';
import 'package:material_ui/material_ui.dart';

class NotificationsList extends StatelessWidget {
  final List<NotificationEntity> notifications;
  final void Function(NotificationEntity notification)? onNotificationTap;

  const NotificationsList({
    super.key,
    required this.notifications,
    this.onNotificationTap,
  });

  @override
  Widget build(BuildContext context) {
    return ListView.separated(
      padding: const EdgeInsets.symmetric(vertical: 16),

      itemCount: notifications.length,
      separatorBuilder: (context, index) => const SizedBox(height: 12),
      itemBuilder: (context, index) {
        final notification = notifications[index];

        return NotificationItem(
          notification: notification,
          onTap: () => onNotificationTap?.call(notification),
        );
      },
    );
  }
}
