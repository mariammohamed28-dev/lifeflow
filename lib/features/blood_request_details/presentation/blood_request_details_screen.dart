import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:lifeflow/core/helpers/spacing.dart';
import 'package:lifeflow/core/theming/styles.dart';
import 'package:lifeflow/core/theming/theme_extension.dart';
import 'package:lifeflow/features/blood_request_details/presentation/widgets/blood_request_info_card.dart';
import 'package:lifeflow/features/blood_request_details/presentation/widgets/blood_request_summary_card.dart';
import 'package:lifeflow/features/blood_request_details/presentation/widgets/blood_request_top_bar.dart';
import 'package:lifeflow/features/create_request/data/create_request_model.dart';
import 'package:material_ui/material_ui.dart';

class BloodRequestDetailsScreen extends StatelessWidget {
  final BloodRequestModel request;

  const BloodRequestDetailsScreen({super.key, required this.request});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: context.backgroundColor,

      body: SafeArea(
        top: false,
        child: SingleChildScrollView(
          padding: EdgeInsets.symmetric(horizontal: 20.w, vertical: 20.h),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const BloodRequestTopBar(),
              verticalSpace(16.h),
              BloodRequestSummaryCard(
                bloodType: request.bloodType,
                numberOfUnits: request.numberOfUnits,
                status: request.status,
              ),
              verticalSpace(26.h),

              Text(
                'Request Information',
                style: TextStyles.font18BlackBold.copyWith(
                  color: context.iconColor,
                ),
              ),
              verticalSpace(12.h),
              BloodRequestInfoCard(
                hospitalName: request.hospitalName,
                location: request.location,
                date: request.date,
                notes: request.notes,
              ),
              verticalSpace(20.h),
            ],
          ),
        ),
      ),
    );
  }
}
