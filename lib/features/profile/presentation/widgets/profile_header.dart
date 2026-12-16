import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:lifeflow/core/helpers/spacing.dart';
import 'package:lifeflow/core/theming/styles.dart';
import 'package:lifeflow/core/theming/theme_extension.dart';
import 'package:lifeflow/features/profile/data/model/user_profile_model.dart';
import 'package:material_ui/material_ui.dart';
import 'profile_avatar.dart';

class ProfileHeader extends StatelessWidget {
  final UserProfileModel user;
  final VoidCallback? onEdit;

  const ProfileHeader({super.key, required this.user, this.onEdit});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: EdgeInsets.all(20.w),
      margin: EdgeInsets.zero,
      decoration: BoxDecoration(
        color: context.cardColor,
        borderRadius: BorderRadius.circular(20.r),
        border: Border.all(color: context.borderColor),
      ),

      child: Padding(
        padding: EdgeInsets.all(20.w),
        child: Column(
          children: [
            ProfileAvatar(photoUrl: user.photoUrl),

            verticalSpace(12.h),
            Text(
              user.name.trim().isEmpty ? 'LifeFlow User' : user.name,
              textAlign: TextAlign.center,
              style: TextStyles.font18BlackBold.adaptive(context),
            ),

            verticalSpace(6.h),
            Text(
              user.email,
              textAlign: TextAlign.center,
              style: TextStyles.font14GreyRegular.adaptiveSecondary(context),
            ),

            if (onEdit != null) ...[
              verticalSpace(16.h),
              SizedBox(
                width: double.infinity,
                child: OutlinedButton.icon(
                  onPressed: onEdit,

                  icon: const Icon(Icons.edit_outlined),

                  label: const Text('Edit Profile'),

                  style: OutlinedButton.styleFrom(
                    minimumSize: const Size(0, 48),
                    foregroundColor: context.primaryColor,

                    side: BorderSide(color: context.borderColor),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12.r),
                    ),
                  ),
                ),
              ),
            ],
          ],
        ),
      ),
    );
  }
}
