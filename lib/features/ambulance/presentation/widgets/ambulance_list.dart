import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:lifeflow/features/ambulance/data/data_model.dart';
import 'package:lifeflow/features/ambulance/presentation/widgets/ambulance_card.dart';
import 'package:material_ui/material_ui.dart';

class AmbulanceList extends StatelessWidget {
  const AmbulanceList({super.key});
  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      physics: const NeverScrollableScrollPhysics(),
      shrinkWrap: true,
      padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 20.h),
      itemCount: ambulances.length,
      itemBuilder: (context, index) {
        final ambulance = ambulances[index];
        return AmbulanceCard(ambulance: ambulance);
      },
    );
  }
}
