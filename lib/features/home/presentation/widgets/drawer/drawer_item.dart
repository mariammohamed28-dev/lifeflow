import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:lifeflow/core/theming/theme_extension.dart';
import 'package:material_ui/material_ui.dart';

class DrawerItem extends StatelessWidget {
  final IconData icon;
  final String title;
  final VoidCallback onTap;

  const DrawerItem({
    super.key,
    required this.icon,
    required this.title,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return ListTile(
      onTap: onTap,

      contentPadding: EdgeInsets.symmetric(horizontal: 14.w, vertical: 5.h),

      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12.r)),

      leading: Icon(icon, size: 24.sp, color: context.secondaryTextColor),

      title: Text(
        title,

        style: TextStyle(
          color: context.textColor,
          fontSize: 14.sp,
          fontWeight: FontWeight.w500,
        ),
      ),

      trailing: Icon(
        Icons.arrow_forward_ios_rounded,
        size: 12.sp,
        color: context.secondaryTextColor,
      ),
    );
  }
}
