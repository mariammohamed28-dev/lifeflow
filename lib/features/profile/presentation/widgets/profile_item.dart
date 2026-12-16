// ignore_for_file: override_on_non_overriding_member, public_member_api_docs, sort_constructors_first

import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:lifeflow/core/helpers/spacing.dart';
import 'package:lifeflow/core/theming/styles.dart';
import 'package:lifeflow/core/theming/theme_extension.dart';
import 'package:material_ui/material_ui.dart';

class ProfileItemModel {
  final String title;
  final String? iconPath;
  final IconData? icon;

  final VoidCallback? onTap;
  final bool hasArrow;

  const ProfileItemModel({
    required this.title,
    this.iconPath,
    this.onTap,
    this.icon,
    this.hasArrow = true,
  });
}

class ProfileItem extends StatelessWidget {
  final ProfileItemModel item;

  const ProfileItem({super.key, required this.item});

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: item.onTap,
      borderRadius: BorderRadius.circular(12.r),
      child: Padding(
        padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 14.h),
        child: Row(
          children: [
            if (item.iconPath != null)
              SvgPicture.asset(
                item.iconPath!,
                width: 24.w,
                height: 24.h,
                colorFilter: ColorFilter.mode(
                  context.primaryColor,
                  BlendMode.srcIn,
                ),
              )
            else
              Icon(
                item.icon ?? Icons.info_outline,
                size: 23.sp,
                color: context.primaryColor,
              ),
            horizontalSpace(14.w),
            Expanded(
              child: Text(
                item.title,
                style: TextStyles.font12BlackSemiBold.adaptive(context),
              ),
            ),
            if (item.hasArrow)
              Icon(
                Icons.arrow_forward_ios,
                size: 16.sp,
                color: context.secondaryTextColor,
              ),
          ],
        ),
      ),
    );
  }
}
