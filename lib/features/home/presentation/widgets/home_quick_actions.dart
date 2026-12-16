import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:lifeflow/core/helpers/spacing.dart';
import 'package:lifeflow/features/home/presentation/widgets/home_header.dart';
import 'package:lifeflow/features/home/presentation/widgets/quick_action_card.dart';
import 'package:material_ui/material_ui.dart';

class HomeQuickActions extends StatelessWidget {
  final bool canManageRequests;
  final bool canFindDonors;
  final bool canCreateRequest;

  final VoidCallback? onCreateRequestTap;
  final VoidCallback? onOrganizationsTap;
  final VoidCallback? onFindDonorsTap;
  final VoidCallback? onBloodBanksTap;
  final VoidCallback? onHospitalsTap;
  final VoidCallback? onDonationGuideTap;
  final VoidCallback? onMyRequestsTap;
  final VoidCallback? onRequestHistoryTap;
  const HomeQuickActions({
    super.key,
    this.canManageRequests = false,
    this.canFindDonors = false,
    this.canCreateRequest = false,

    this.onCreateRequestTap,
    this.onOrganizationsTap,
    this.onFindDonorsTap,
    this.onBloodBanksTap,
    this.onHospitalsTap,
    this.onDonationGuideTap,
    this.onMyRequestsTap,
    this.onRequestHistoryTap,
  });

  @override
  Widget build(BuildContext context) {
    final actions = [
      if (canCreateRequest)
        QuickActionCard(
          icon: Icons.post_add_rounded,
          title: 'Create Request',
          subtitle: 'Publish a request',
          onTap: onCreateRequestTap,
        ),
      if (canManageRequests && onMyRequestsTap != null)
        QuickActionCard(
          icon: Icons.assignment_outlined,
          title: 'My Requests',
          subtitle: 'Manage requests',
          onTap: onMyRequestsTap,
        ),
      if (canFindDonors)
        QuickActionCard(
          icon: Icons.people_outline_rounded,
          title: 'Search Requests',
          subtitle: 'Search by blood type',
          onTap: onFindDonorsTap,
        ),
      if (canManageRequests && onRequestHistoryTap != null)
        QuickActionCard(
          icon: Icons.history_rounded,
          title: 'Request History',
          subtitle: 'Previous requests',
          onTap: onRequestHistoryTap,
        ),

      QuickActionCard(
        icon: Icons.bloodtype_outlined,
        title: 'Blood Banks',
        subtitle: 'Explore centers',
        onTap: onBloodBanksTap,
      ),
      if (onHospitalsTap != null)
        QuickActionCard(
          icon: Icons.local_hospital_outlined,
          title: 'Hospitals',
          subtitle: 'Find hospitals',
          onTap: onHospitalsTap,
        ),

      QuickActionCard(
        icon: Icons.local_hospital_outlined,
        title: 'Ambulance',
        subtitle: 'Explore services',
        onTap: onOrganizationsTap,
      ),

      QuickActionCard(
        icon: Icons.menu_book_rounded,
        title: 'Blood Compatibility',
        subtitle: 'Learn about blood types',
        onTap: onDonationGuideTap,
      ),
    ];

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,

      children: [
        const HomeHeader(title: 'Quick Actions'),

        verticalSpace(14.h),
        LayoutBuilder(
          builder: (context, constraints) {
            const double spacing = 12;

            final int columns = constraints.maxWidth < 280 ? 1 : 2;

            final double cardWidth =
                (constraints.maxWidth - (spacing * (columns - 1))) / columns;

            return Wrap(
              spacing: spacing,
              runSpacing: spacing,

              children:
                  actions.map((action) {
                    return SizedBox(width: cardWidth, child: action);
                  }).toList(),
            );
          },
        ),
      ],
    );
  }
}
