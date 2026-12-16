import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:intl/intl.dart';
import 'package:lifeflow/core/helpers/spacing.dart';
import 'package:lifeflow/core/theming/styles.dart';
import 'package:lifeflow/features/notifications/domain/entities/notifications_entity.dart';
import 'package:material_ui/material_ui.dart';

class NotificationItem extends StatelessWidget {
  final NotificationEntity notification;
  final VoidCallback onTap;
  const NotificationItem({
    super.key,
    required this.notification,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;

    final createdAt = notification.createdAt;

    final dateLabel =
        createdAt == null
            ? ''
            : DateFormat('dd MMM yyyy, hh:mm a').format(createdAt);
    return Card(
      margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
      clipBehavior: Clip.antiAlias,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12.r)),
      child: InkWell(
        borderRadius: BorderRadius.circular(12),
        onTap: onTap,

        child: Padding(
          padding: EdgeInsets.all(14.w),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              CircleAvatar(
                backgroundColor: colors.primaryContainer,

                child: Icon(
                  Icons.bloodtype_outlined,
                  color: colors.onPrimaryContainer,
                ),
              ),
              horizontalSpace(12.w),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      notification.title,

                      style: TextStyles.font18BlackBold.copyWith(
                        color: colors.onSurface,
                        fontSize: 15.sp,
                      ),
                    ),
                    verticalSpace(5.h),
                    Text(
                      notification.body,
                      style: TextStyles.font12GreyRegular.copyWith(
                        color: colors.onSurfaceVariant,
                      ),
                    ),

                    if (notification.bloodType != null ||
                        notification.hospitalName != null ||
                        notification.numberOfUnits != null) ...[
                      verticalSpace(8.h),
                      Text(
                        [
                          if (notification.bloodType != null)
                            'Blood type: ${notification.bloodType}',

                          if (notification.hospitalName != null)
                            'Hospital: ${notification.hospitalName}',
                          if (notification.numberOfUnits != null)
                            'Units: ${notification.numberOfUnits}',
                        ].join(' • '),

                        style: TextStyles.font12GreyRegular.copyWith(
                          color: colors.onSurfaceVariant,
                        ),
                      ),
                    ],

                    if (dateLabel.isNotEmpty) ...[
                      verticalSpace(8.h),

                      Text(
                        dateLabel,
                        style: TextStyles.font12GreyRegular.copyWith(
                          color: colors.onSurfaceVariant,
                          fontSize: 11.sp,
                        ),
                      ),
                    ],
                  ],
                ),
              ),
              horizontalSpace(8.w),

              Icon(Icons.chevron_right, color: colors.onSurfaceVariant),
            ],
          ),
        ),
      ),
    );
  }
}
