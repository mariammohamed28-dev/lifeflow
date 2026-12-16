import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:intl/intl.dart';
import 'package:lifeflow/core/theming/theme_extension.dart';
import 'package:lifeflow/features/profile/data/model/user_profile_model.dart';
import 'package:material_ui/material_ui.dart';

import 'profile_info_card.dart';
import 'profile_section_title.dart';

class PersonalInfoSection extends StatelessWidget {
  final UserProfileModel user;

  const PersonalInfoSection({super.key, required this.user});

  String get _birthDate {
    final date = user.dateOfBirth;

    if (date == null) {
      return 'Not provided';
    }

    return DateFormat('dd MMM yyyy').format(date);
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,

      children: [
        const ProfileSectionTitle('Personal Information'),

        SizedBox(height: 12.h),

        Container(
          width: double.infinity,

          padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 4.h),

          decoration: BoxDecoration(
            color: context.cardColor,

            borderRadius: BorderRadius.circular(16.r),
            border: Border.all(color: context.borderColor),
          ),

          child: Column(
            children: [
              ProfileInfoCard(
                iconPath: 'assets/svgs/phone.svg',
                title: 'Phone Number',
                value: user.phone,
              ),

              const Divider(height: 1),

              ProfileInfoCard(
                iconPath: 'assets/svgs/location.svg',
                title: 'Address',
                value: user.address,
              ),

              const Divider(height: 1),

              ProfileInfoCard(
                iconPath: 'assets/svgs/birthday.svg',
                title: 'Date of Birth',
                value: _birthDate,
              ),
            ],
          ),
        ),
      ],
    );
  }
}
