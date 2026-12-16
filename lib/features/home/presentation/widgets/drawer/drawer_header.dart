import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:lifeflow/core/theming/colors.dart';
import 'package:material_ui/material_ui.dart';

class HomeDrawerHeader extends StatelessWidget {
  const HomeDrawerHeader({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,

      padding: EdgeInsets.symmetric(horizontal: 24.w, vertical: 25.h),

      decoration: const BoxDecoration(color: ColorsManager.mainRed),

      child: SafeArea(
        bottom: false,

        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,

          children: [
            Container(
              width: 60.w,
              height: 60.w,

              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(16.r),
              ),

              child: Icon(
                Icons.water_drop_rounded,
                color: ColorsManager.mainRed,
                size: 38.sp,
              ),
            ),

            SizedBox(height: 18.h),

            Text(
              'LifeFlow',

              style: TextStyle(
                color: Colors.white,
                fontSize: 28.sp,
                fontWeight: FontWeight.bold,
              ),
            ),

            SizedBox(height: 8.h),

            Text(
              'Every drop makes a difference.',

              style: TextStyle(
                color: Colors.white,
                fontSize: 12.sp,
                fontWeight: FontWeight.w400,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
