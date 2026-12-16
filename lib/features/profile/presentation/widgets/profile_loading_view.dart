import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:lifeflow/core/theming/theme_extension.dart';
import 'package:material_ui/material_ui.dart';

class ProfileLoadingView extends StatelessWidget {
  const ProfileLoadingView({super.key});

  @override
  Widget build(BuildContext context) {
    return Semantics(
      label: 'Loading profile',

      child: ExcludeSemantics(
        child: ListView(
          padding: EdgeInsets.all(16.w),

          children: [
            _block(context, 210),

            SizedBox(height: 16.h),

            _block(context, 170),

            SizedBox(height: 24.h),

            _block(context, 180),

            SizedBox(height: 24.h),

            _block(context, 220),
          ],
        ),
      ),
    );
  }

  Widget _block(BuildContext context, double height) {
    return Container(
      height: height.h,

      decoration: BoxDecoration(
        color: context.isDark ? context.inputColor : const Color(0xFFE5E7EB),
        borderRadius: BorderRadius.circular(20.r),
      ),
    );
  }
}
//test
// import 'package:flutter/material.dart';
// import 'package:lifeflow/core/theming/colors.dart';

// class ProfileLoadingView extends StatelessWidget {
//   const ProfileLoadingView({super.key});

//   @override
//   Widget build(BuildContext context) {
//     return Center(
//       child: CircularProgressIndicator(
//         color: ColorsManager.mainRed,
//       ),
//     );
//   }
// }
