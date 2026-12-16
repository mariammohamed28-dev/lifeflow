import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:lifeflow/core/helpers/spacing.dart';
import 'package:lifeflow/core/theming/styles.dart';
import 'package:material_ui/material_ui.dart';

class NotificationsEmptyState extends StatelessWidget {
  const NotificationsEmptyState({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(32),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(
              Icons.notifications_none_rounded,
              size: 64,
              color: theme.colorScheme.outline,
            ),
            verticalSpace(16.h),
            Text(
              'No notifications yet',
              textAlign: TextAlign.center,
              style: TextStyles.font18BlackBold,
            ),
            verticalSpace(8.h),

            Text(
              'New blood request notifications will appear here.',
              textAlign: TextAlign.center,
              style: TextStyles.font18BlackBold,
            ),
          ],
        ),
      ),
    );
  }
}
