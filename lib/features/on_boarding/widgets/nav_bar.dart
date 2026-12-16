// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'package:material_ui/material_ui.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import 'package:lifeflow/core/theming/styles.dart';

class NavBar extends StatelessWidget {
  const NavBar({super.key, required this.onTap});
  final VoidCallback onTap;
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 2.w, vertical: 5.h),
      child: GestureDetector(
        onTap: onTap,
        child: Align(
          alignment: Alignment.centerRight,
          child: Text('skip', style: TextStyles.font12BlackRegular),
        ),
      ),
    );
  }
}
