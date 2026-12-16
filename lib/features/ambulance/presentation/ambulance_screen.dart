import 'package:lifeflow/core/helpers/spacing.dart';
import 'package:lifeflow/features/ambulance/presentation/widgets/ambulance_list.dart';
import 'package:lifeflow/features/ambulance/presentation/widgets/app_bar.dart';
import 'package:material_ui/material_ui.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class AmbulanceScreen extends StatelessWidget {
  const AmbulanceScreen({super.key});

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
                const AppBarAmbulance(),
                verticalSpace(30.h),
                const AmbulanceList(),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
