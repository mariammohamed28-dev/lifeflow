import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:lifeflow/core/helpers/spacing.dart';
import 'package:lifeflow/core/theming/colors.dart';
import 'package:lifeflow/core/theming/styles.dart';
import 'package:lifeflow/features/create_request/data/create_request_model.dart';
import 'package:lifeflow/features/home/presentation/widgets/home_header.dart';
import 'package:material_ui/material_ui.dart';

import 'home_blood_request_card.dart';

class LatestBloodRequests extends StatelessWidget {
  final List<BloodRequestModel> requests;
  final String title;
  final VoidCallback? onSeeAllTap;

  final ValueChanged<BloodRequestModel>? onRequestTap;

  const LatestBloodRequests({
    super.key,
    required this.requests,
    this.title = 'Latest Blood Requests',
    this.onSeeAllTap,
    this.onRequestTap,
  });

  @override
  Widget build(BuildContext context) {
    final latestRequests = requests.take(3).toList();

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,

      children: [
        HomeHeader(
          title: title,
          actionText: onSeeAllTap == null ? null : 'See all',
          onActionTap: onSeeAllTap,
        ),

        verticalSpace(12.h),
        if (latestRequests.isEmpty)
          const _EmptyBloodRequests()
        else
          ...latestRequests.map(
            (request) => Padding(
              padding: const EdgeInsets.only(bottom: 12),

              child: HomeBloodRequestCard(
                request: request,

                onTap:
                    onRequestTap == null ? null : () => onRequestTap!(request),
              ),
            ),
          ),
      ],
    );
  }
}

class _EmptyBloodRequests extends StatelessWidget {
  const _EmptyBloodRequests();

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(24),

      decoration: BoxDecoration(
        color: HomeColors.surface(context),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: HomeColors.border(context)),
      ),

      child: Column(
        children: [
          Icon(
            Icons.water_drop_outlined,
            size: 40,
            color: HomeColors.accentRed(context),
          ),

          verticalSpace(12.h),
          Text(
            'No blood requests yet',

            style: TextStyles.font14RedSemiBold.copyWith(
              color: HomeColors.secondaryText(context),
            ),
          ),

          verticalSpace(6.h),
          Text(
            'New blood requests will appear here.',

            textAlign: TextAlign.center,

            style: TextStyle(
              fontSize: 12,
              color: HomeColors.secondaryText(context),
            ),
          ),
        ],
      ),
    );
  }
}
