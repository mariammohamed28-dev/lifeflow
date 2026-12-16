import 'package:material_ui/material_ui.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:lifeflow/core/functions/navigation.dart';
import 'package:lifeflow/core/helpers/spacing.dart';
import 'package:lifeflow/core/theming/styles.dart';

class AppBarBloodDonateOrganization extends StatelessWidget {
  const AppBarBloodDonateOrganization({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 2.5.w, vertical: 5.h),
      child: Row(
        children: [
          IconButton(
            onPressed: () {
              customReplacementNavigate(context, "/homeScreen");
            },
            icon: Icon(Icons.arrow_back, color: Colors.black),
          ),
          horizontalSpace(20.w),
          Expanded(
            child: Text(
              'Blood Donate Organization',
              style: TextStyles.font18BlackBold,
              overflow: TextOverflow.ellipsis,
            ),
          ),
        ],
      ),
    );
  }
}
