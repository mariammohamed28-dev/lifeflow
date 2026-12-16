import 'package:lifeflow/features/blood_donate_organization/presentation/widgets/organzations_list.dart';
import 'package:material_ui/material_ui.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:lifeflow/core/helpers/spacing.dart';
import 'package:lifeflow/features/blood_donate_organization/presentation/widgets/app_bar.dart';

class BloodDonateOrganizationScreen extends StatelessWidget {
  const BloodDonateOrganizationScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        body: SingleChildScrollView(
          child: Padding(
            padding: EdgeInsets.symmetric(horizontal: 5.w, vertical: 20.h),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const AppBarBloodDonateOrganization(),
                verticalSpace(30),
                const OrganzationsList(),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
