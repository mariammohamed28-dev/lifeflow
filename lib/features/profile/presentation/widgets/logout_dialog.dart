// import 'package:flutter_screenutil/flutter_screenutil.dart';
// import 'package:flutter_svg/svg.dart';
// import 'package:lifeflow/core/helpers/spacing.dart';
// import 'package:lifeflow/core/theming/styles.dart';
// import 'package:lifeflow/core/widgets/app_button.dart';
// import 'package:material_ui/material_ui.dart';

// class ShowLogoutDialog extends StatelessWidget {
//   final VoidCallback onConfirm;
//   const ShowLogoutDialog({super.key, required this.onConfirm});
//   @override
//   Widget build(BuildContext context) {
//     return AlertDialog(
//       shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
//       contentPadding: EdgeInsets.all(24.w),
//       content: Column(
//         mainAxisSize: MainAxisSize.min,
//         children: [
//           SvgPicture.asset("assets/svgs/logout.svg"),
//           verticalSpace(20),
//           Text(
//             "Are your sure to log out of your account?",
//             textAlign: TextAlign.center,
//             style: TextStyles.font12BlackSemiBold,
//           ),
//           verticalSpace(20),
//           AppButton(
//             buttonWidth: 150.w,
//             buttonHeight: 56.h,
//             borderRadius: 32,
//             buttonText: "Log Out",
//             textStyle: TextStyles.font16WhiteSemiBold,
//             onPressed: () {},
//           ),
//           verticalSpace(12),
//           InkWell(
//             onTap: () {
//               Navigator.pop(context);
//             },
//             child: Text("Cancel", style: TextStyles.font18mainColorSemiBold),
//           ),
//         ],
//       ),
//     );
//   }
// }
import 'package:flutter_screenutil/flutter_screenutil.dart';

import 'package:lifeflow/core/theming/colors.dart';
import 'package:lifeflow/core/theming/theme_extension.dart';
import 'package:material_ui/material_ui.dart';

class ShowLogoutDialog extends StatelessWidget {
  const ShowLogoutDialog({super.key});

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      backgroundColor: context.cardColor,
      surfaceTintColor: Colors.transparent,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(24.r)),

      icon: Icon(
        Icons.logout_rounded,
        size: 40.sp,
        color: context.primaryColor,
      ),

      title: const Text('Log out?'),

      content: Text(
        'Are you sure you want to log out of your account?',
        textAlign: TextAlign.center,
        style: TextStyle(color: context.secondaryTextColor),
      ),

      actions: [
        TextButton(
          style: TextButton.styleFrom(
            foregroundColor: context.secondaryTextColor,
          ),
          onPressed: () {
            Navigator.of(context).pop(false);
          },
          child: const Text('Cancel'),
        ),

        FilledButton(
          style: FilledButton.styleFrom(
            backgroundColor: ColorsManager.mainRed,
            foregroundColor: Colors.white,
          ),

          onPressed: () {
            Navigator.of(context).pop(true);
          },

          child: const Text('Log out'),
        ),
      ],
    );
  }
}
