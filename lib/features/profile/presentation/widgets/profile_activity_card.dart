import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:lifeflow/core/helpers/spacing.dart';
import 'package:lifeflow/core/theming/theme_extension.dart';
import 'package:lifeflow/features/profile/presentation/widgets/profile_item.dart';
import 'package:lifeflow/features/profile/presentation/widgets/profile_section_title.dart';
import 'package:material_ui/material_ui.dart';

class AccountActivityCard extends StatelessWidget {
  final VoidCallback onDonationHistory;

  final VoidCallback? onBloodRequests;

  final VoidCallback? onNotifications;
  final VoidCallback? onPrivacySecurity;
  final VoidCallback? onHelpSupport;

  const AccountActivityCard({
    super.key,
    required this.onDonationHistory,
    this.onBloodRequests,
    this.onNotifications,
    this.onPrivacySecurity,
    this.onHelpSupport,
  });

  @override
  Widget build(BuildContext context) {
    final items = [
      ProfileItemModel(
        title: 'Donation History',
        iconPath: 'assets/svgs/history.svg',
        onTap: onDonationHistory,
      ),

      ProfileItemModel(
        title: 'My Blood Requests',
        icon: Icons.assignment_outlined,
        onTap: onBloodRequests ?? () => _showUnavailable(context),
      ),

      ProfileItemModel(
        icon: Icons.notifications_none,
        title: 'Notifications',
        onTap: onNotifications ?? () => _showUnavailable(context),
      ),

      ProfileItemModel(
        icon: Icons.shield_outlined,
        title: 'Privacy & security',
        onTap: onPrivacySecurity ?? () => _showUnavailable(context),
      ),

      ProfileItemModel(
        icon: Icons.help_outline,
        title: 'Help & support',
        onTap: onHelpSupport ?? () => _showUnavailable(context),
      ),
    ];
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const ProfileSectionTitle('Account & Activity'),
        verticalSpace(12.h),
        Material(
          color: context.cardColor,
          borderRadius: BorderRadius.circular(16.r),
          clipBehavior: Clip.antiAlias,

          child: Column(
            children: [
              for (int i = 0; i < items.length; i++) ...[
                ProfileItem(item: items[i]),
                if (i != items.length - 1)
                  Divider(
                    height: 1,
                    indent: 16,
                    endIndent: 16,
                    color: context.borderColor,
                  ),
              ],
            ],
          ),
        ),
      ],
    );
  }

  void _showUnavailable(BuildContext context) {
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('This feature is not available yet.')),
    );
  }
}
