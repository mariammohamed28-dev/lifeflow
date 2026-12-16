import 'package:material_ui/material_ui.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:lifeflow/core/theming/styles.dart';

class LogoAndName extends StatelessWidget {
  const LogoAndName({super.key});

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        SvgPicture.asset('assets/svgs/logo.svg', height: 30.h),
        SizedBox(width: 5.w),
        Text('LifeFlow', style: TextStyles.font24BlackBold),
        SizedBox(width: 10.w),
      ],
    );
  }
}
