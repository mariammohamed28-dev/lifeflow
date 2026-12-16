import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:lifeflow/core/theming/colors.dart';
import 'package:lifeflow/features/notifications/logic/notifications_cubit.dart';
import 'package:lifeflow/features/notifications/logic/notifications_state.dart';
import 'package:material_ui/material_ui.dart';

class NotificationsBadge extends StatelessWidget {
  final VoidCallback onTap;

  const NotificationsBadge({super.key, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<NotificationsCubit, NotificationsState>(
      builder: (context, state) {
        final notificationsCount =
            state is NotificationsSuccess ? state.notifications.length : 0;

        return Stack(
          clipBehavior: Clip.none,
          children: [
            IconButton(
              tooltip: 'Notifications',
              onPressed: onTap,
              icon: CircleAvatar(
                radius: 14.0,
                backgroundColor: ColorsManager.moreLighterGrey,

                child: SvgPicture.asset('assets/svgs/notification.svg'),
              ),
            ),

            if (notificationsCount > 0)
              Positioned(
                top: 2,
                right: 2,
                child: IgnorePointer(
                  child: Container(
                    constraints: BoxConstraints(
                      minWidth: 18.w,
                      minHeight: 18.h,
                    ),

                    padding: const EdgeInsets.all(3),

                    decoration: const BoxDecoration(
                      color: Color(0xFFD20C0C),
                      shape: BoxShape.circle,
                    ),

                    child: Text(
                      notificationsCount > 99
                          ? '99+'
                          : notificationsCount.toString(),

                      textAlign: TextAlign.center,

                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 10.sp,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ),
              ),
          ],
        );
      },
    );
  }
}
