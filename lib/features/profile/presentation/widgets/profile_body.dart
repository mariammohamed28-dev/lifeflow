// import 'package:flutter_screenutil/flutter_screenutil.dart';
// import 'package:lifeflow/core/helpers/spacing.dart';
// import 'package:lifeflow/core/theming/colors.dart';
// import 'package:lifeflow/features/profile/data/model/user_profile_model.dart';
// import 'package:lifeflow/features/profile/presentation/widgets/profile_info_card.dart';
// import 'package:lifeflow/features/profile/presentation/widgets/profile_item.dart';
// import 'package:material_ui/material_ui.dart';

// class ProfileBody extends StatelessWidget {
//   final UserProfileModel user;
//   final VoidCallback onLogout;
//   final VoidCallback onDonationHistory;
//   final VoidCallback onNotifications;
//   final VoidCallback onPrivacySecurity;
//   final VoidCallback onHelpSupport;
//   const ProfileBody({
//     super.key,
//     required this.user,
//     required this.onLogout,
//     required this.onDonationHistory,
//     required this.onNotifications,
//     required this.onPrivacySecurity,
//     required this.onHelpSupport,
//   });
//   String get _dateBirthDate {
//     final date = user.dateOfBirth;
//     if (date == null) return 'Not provided';
//     return '${date.day.toString().padLeft(2, '0')}/'
//         '${date.month.toString().padLeft(2, '0')}/'
//         '${date.year}';
//   }

//   @override
//   Widget build(BuildContext context) {
//     final items = [
//       ProfileItemModel(
//         title: 'Donation History',
//         iconPath: 'assets/svgs/history.svg',
//         onTap: onDonationHistory,
//       ),
//       ProfileItemModel(
//         title: 'Notifications',
//         iconPath: 'assets/svgs/notification.svg',
//         onTap: onNotifications,
//       ),
//       ProfileItemModel(
//         title: 'Privacy & Security',
//         iconPath: 'assets/svgs/privacy.svg',
//         onTap: onPrivacySecurity,
//       ),
//       ProfileItemModel(
//         title: 'Help & Support',
//         iconPath: 'assets/svgs/help.svg',
//         onTap: onHelpSupport,
//       ),

//     ];

//     return SingleChildScrollView(
//       child: Column(
//         crossAxisAlignment: CrossAxisAlignment.start,
//         children: [
//           Text(
//             'Personal Information',
//             style: TextStyle(fontSize: 18.sp, fontWeight: FontWeight.bold),
//           ),
//           verticalSpace(12.h),
//           Container(
//             width: double.infinity,
//             margin: EdgeInsets.all(8),
//             decoration: BoxDecoration(
//               color: ColorsManager.lighterGrey,
//               borderRadius: BorderRadius.circular(24.r),
//             ),
//             child: Column(
//               crossAxisAlignment: CrossAxisAlignment.start,
//               children: [
//                 ProfileInfoCard(
//                   iconPath: 'assets/svgs/phone.svg',
//                   title: 'Phone Number',
//                   value: user.phone,
//                 ),
//                 ProfileInfoCard(
//                   iconPath: 'assets/svgs/location.svg',
//                   title: 'Address',
//                   value: user.address,
//                 ),
//                 ProfileInfoCard(
//                   iconPath: 'assets/svgs/birthday.svg',
//                   title: 'Date of Birth',
//                   value: _dateBirthDate,
//                 ),
//               ],
//             ),
//           ),
//           verticalSpace(12.h),
//           Divider(color: Colors.grey.shade300),
//           verticalSpace(12.h),
//           Text(
//             'Account & Activity',
//             style: TextStyle(fontSize: 18.sp, fontWeight: FontWeight.bold),
//           ),
//           SizedBox(height: 10.h),

//           ...items.map((item) => ProfileItem(item: item)),
//         ],
//       ),
//     );
//   }
// }
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:lifeflow/core/helpers/spacing.dart';
import 'package:lifeflow/features/profile/presentation/widgets/blood_type_card.dart';
import 'package:lifeflow/features/profile/presentation/widgets/logout_button.dart';
import 'package:lifeflow/features/profile/presentation/widgets/personal_info_section.dart';
import 'package:lifeflow/features/profile/presentation/widgets/profile_activity_card.dart';
import 'package:lifeflow/features/profile/presentation/widgets/profile_header.dart';
import 'package:material_ui/material_ui.dart';

import '../../data/model/user_profile_model.dart';

class ProfileBody extends StatelessWidget {
  final UserProfileModel user;

  final bool isLoggingOut;

  final VoidCallback onLogout;
  final VoidCallback onDonationHistory;

  final VoidCallback? onEditProfile;
  final VoidCallback? onBloodRequests;
  final VoidCallback? onNotifications;
  final VoidCallback? onPrivacySecurity;
  final VoidCallback? onHelpSupport;

  const ProfileBody({
    super.key,
    required this.user,
    required this.onLogout,
    required this.onDonationHistory,
    this.isLoggingOut = false,
    this.onEditProfile,
    this.onBloodRequests,
    this.onNotifications,
    this.onPrivacySecurity,
    this.onHelpSupport,
  });

  @override
  Widget build(BuildContext context) {
    return AbsorbPointer(
      absorbing: isLoggingOut,

      child: ListView(
        padding: EdgeInsets.fromLTRB(16.w, 8.h, 16.w, 24.h),

        children: [
          ProfileHeader(user: user, onEdit: onEditProfile),

          verticalSpace(16.h),
          BloodTypeCard(user: user),

          verticalSpace(24.h),
          PersonalInfoSection(user: user),

          verticalSpace(12.h),
          AccountActivityCard(
            onDonationHistory: onDonationHistory,
            onBloodRequests: onBloodRequests,
            onNotifications: onNotifications,
            onPrivacySecurity: onPrivacySecurity,
            onHelpSupport: onHelpSupport,
          ),
          verticalSpace(24.h),

          LogoutButton(isLoading: isLoggingOut, onTap: onLogout),
        ],
      ),
    );
  }
}
