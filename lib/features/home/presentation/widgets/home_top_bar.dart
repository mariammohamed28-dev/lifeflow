// ignore_for_file: file_names

import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:lifeflow/core/helpers/spacing.dart';
import 'package:lifeflow/core/theming/colors.dart';
import 'package:lifeflow/core/theming/theme_extension.dart';
import 'package:material_ui/material_ui.dart';

import 'package:lifeflow/core/theming/styles.dart';
import 'package:lifeflow/features/notifications/presentation/widgets/notifications_badge.dart';

class HomeTopBar extends StatelessWidget {
  final String userName;
  final bool showVerifiedBadge;
  const HomeTopBar({
    super.key,
    required this.userName,
    this.showVerifiedBadge = false,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Builder(
          builder: (context) {
            return IconButton(
              tooltip: 'Menu',
              icon: Icon(
                Icons.menu_rounded,
                color: context.iconColor,
                size: 27.sp,
              ),

              onPressed: () {
                Scaffold.of(context).openDrawer();
              },
            );
          },
        ),
        horizontalSpace(12.w),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Welcome back,',
                style: TextStyles.font12GreyRegular.copyWith(
                  color: HomeColors.secondaryText(context),
                ),
              ),
              verticalSpace(4.h),
              Row(
                children: [
                  Flexible(
                    child: Text(
                      userName,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: TextStyles.font12GreyRegular.copyWith(
                        color: HomeColors.primaryText(context),
                      ),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
        if (showVerifiedBadge) ...[
          horizontalSpace(4.w),

          Icon(
            Icons.verified_rounded,

            size: 18.sp,

            color: HomeColors.success(context),
          ),
        ],
        horizontalSpace(12.h),
        // Notifications
        NotificationsBadge(
          onTap: () {
            context.push('/notificationsScreen');
          },
        ),
      ],
    );
  }
}
