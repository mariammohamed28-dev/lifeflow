import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:lifeflow/features/blood_donate_organization/data/data_model.dart';
import 'package:lifeflow/features/blood_donate_organization/presentation/widgets/organzations_card.dart';
import 'package:material_ui/material_ui.dart';

class OrganzationsList extends StatelessWidget {
  const OrganzationsList({super.key});

  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      physics: const NeverScrollableScrollPhysics(),
      shrinkWrap: true,
      padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 20.h),
      itemCount: organizations.length,
      itemBuilder: (context, index) {
        final organization = organizations[index];
        return OrganizationsCard(organization: organization);
      },
    );
  }
}
