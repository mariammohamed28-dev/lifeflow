// ignore_for_file: public_member_api_docs, sort_constructors_first, non_constant_identifier_names, prefer_typing_uninitialized_variables
import 'package:lifeflow/core/theming/colors.dart';
import 'package:material_ui/material_ui.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:lifeflow/core/helpers/spacing.dart';
import 'package:lifeflow/core/theming/styles.dart';
import 'package:lifeflow/features/blood_donate_organization/data/data_model.dart';

class OrganizationsCard extends StatelessWidget {
  final DataModelOrganization organization;
  const OrganizationsCard({super.key, required this.organization});

  @override
  Widget build(BuildContext context) {
    return Card(
      surfaceTintColor: Colors.white,
      clipBehavior: Clip.none,
      margin: EdgeInsets.symmetric(vertical: 8.h),
      elevation: 4.5,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12.0.r),
      ),
      child: Padding(
        padding: EdgeInsets.all(12.w),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Center(
              child: Image.asset(
                organization.image,
                height: 90.h,
                fit: BoxFit.contain,
              ),
            ),
            verticalSpace(12.h),
            _buildInfoRow(
              icon: Icons.local_hospital_rounded,
              text: organization.name,
            ),
            verticalSpace(12.h),

            _buildInfoRow(icon: Icons.location_on, text: organization.address),
            verticalSpace(12.h),
            _buildInfoRow(icon: Icons.phone, text: organization.phone),
          ],
        ),
      ),
    );
  }

  Widget _buildInfoRow({required IconData icon, required String text}) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Icon(icon, color: ColorsManager.mainRed, size: 22.sp),

        horizontalSpace(12.w),
        Expanded(child: Text(text, style: TextStyles.font14DarkRedBold)),
      ],
    );
  }
}
