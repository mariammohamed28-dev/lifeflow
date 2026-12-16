import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:lifeflow/core/theming/styles.dart';
import 'package:lifeflow/core/theming/theme_extension.dart';
import 'package:material_ui/material_ui.dart';

class BloodRequestTopBar extends StatelessWidget
    implements PreferredSizeWidget {
  const BloodRequestTopBar({super.key});

  @override
  Size get preferredSize => const Size.fromHeight(kToolbarHeight);

  @override
  Widget build(BuildContext context) {
    return AppBar(
      backgroundColor: context.backgroundColor,
      elevation: 0,
      scrolledUnderElevation: 0,
      centerTitle: true,

      leading: IconButton(
        tooltip: 'Back',
        icon: Icon(Icons.arrow_back, color: context.iconColor, size: 27.sp),
        onPressed: () {
          if (context.canPop()) {
            context.pop();
          } else {
            context.go('/notificationsScreen');
          }
        },
      ),

      title: Text(
        'Blood Request Details',
        style: TextStyles.font18DarkRedBold.copyWith(
          color: Theme.of(context).colorScheme.onSurface,
        ),
      ),
    );
  }
}
