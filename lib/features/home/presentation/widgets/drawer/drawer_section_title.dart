import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:lifeflow/core/theming/theme_extension.dart';
import 'package:material_ui/material_ui.dart';

class DrawerSectionTitle extends StatelessWidget {
  final String title;

  const DrawerSectionTitle({super.key, required this.title});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.only(left: 14.w, top: 14.h, bottom: 8.h),

      child: Text(
        title.toUpperCase(),

        style: TextStyle(
          color: context.secondaryTextColor,
          fontSize: 11.sp,
          fontWeight: FontWeight.w600,
          letterSpacing: 1.2,
        ),
      ),
    );
  }
}
