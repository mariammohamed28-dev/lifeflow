// ignore_for_file: unused_element

import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:lifeflow/core/helpers/spacing.dart';
import 'package:lifeflow/core/theming/styles.dart';
import 'package:lifeflow/core/theming/theme_extension.dart';
import 'package:lifeflow/features/profile/data/model/user_profile_model.dart';
import 'package:material_ui/material_ui.dart';

class BloodTypeCard extends StatelessWidget {
  final UserProfileModel user;

  const BloodTypeCard({super.key, required this.user});

  @override
  Widget build(BuildContext context) {
    // final date = user.lastDonationDate;

    return Container(
      padding: EdgeInsets.all(20.w),

      decoration: BoxDecoration(
        color: context.cardColor,

        borderRadius: BorderRadius.circular(20.r),
        border: Border.all(color: context.borderColor),
      ),

      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Your blood type',
                      style: TextStyles.font16WhiteMedium.adaptiveSecondary(
                        context,
                      ),
                    ),
                    verticalSpace(6.h),
                    Text(
                      user.bloodType.trim().isEmpty
                          ? 'Unknown'
                          : user.bloodType,

                      style: TextStyles.font24WhiteBold.adaptivePrimary(
                        context,
                      ),
                    ),

                    Text(
                      'Your donation journey',
                      style: TextStyles.font16WhiteMedium.adaptivePrimary(
                        context,
                      ),
                    ),
                  ],
                ),
              ),
              Container(
                width: 72.w,
                height: 72.w,

                decoration: BoxDecoration(
                  color: context.primaryColor.withValues(alpha: 0.10),
                  shape: BoxShape.circle,
                ),

                child: Icon(
                  Icons.bloodtype_rounded,
                  color: context.primaryColor,
                  size: 54.sp,
                ),
              ),
            ],
          ),

          verticalSpace(16.h),
          Divider(color: context.borderColor),
          verticalSpace(10.h),
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Expanded(
                child: Text(
                  'Completed donations ',
                  style: TextStyle(color: context.secondaryTextColor),
                  // '${user.totalDonations}',
                ),
              ),

              SizedBox(width: 12.w),

              Expanded(
                child: Text(
                  'Not recorded',
                  style: TextStyle(color: context.textColor),
                  // : DateFormat('dd MMM yyyy').format(date),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _stat(String label, String value) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(label, style: TextStyle(color: Colors.white, fontSize: 12.sp)),

        SizedBox(height: 5.h),

        Text(
          value,
          style: TextStyle(
            color: Colors.white,
            fontSize: 17.sp,
            fontWeight: FontWeight.w600,
          ),
        ),
      ],
    );
  }
}
