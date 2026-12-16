import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:lifeflow/core/theming/theme_extension.dart';
import 'package:material_ui/material_ui.dart';

class DrawerFooter extends StatelessWidget {
  const DrawerFooter({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(vertical: 20.h, horizontal: 16.w),

      child: Column(
        mainAxisSize: MainAxisSize.min,

        children: [
          Text(
            'LifeFlow',

            style: TextStyle(
              color: context.primaryColor,
              fontSize: 18.sp,
              fontWeight: FontWeight.bold,
            ),
          ),

          SizedBox(height: 6.h),

          Text(
            'Donate Blood. Save Lives.',

            textAlign: TextAlign.center,

            style: TextStyle(
              color: context.secondaryTextColor,
              fontSize: 11.sp,
              fontWeight: FontWeight.w400,
            ),
          ),
        ],
      ),
    );
  }
}
