import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:lifeflow/core/functions/navigation.dart';
import 'package:lifeflow/core/theming/styles.dart';

class AppBarAmbulance extends StatelessWidget {
  const AppBarAmbulance({super.key});
  void _handleBackNavigation(BuildContext context) {
    final router = GoRouter.of(context);

    if (router.canPop()) {
      router.pop();
    } else {
      customReplacementNavigate(context, '/homeScreen');
    }
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 2.w, vertical: 5.h),
      child: Row(
        children: [
          IconButton(
            onPressed: () => _handleBackNavigation(context),

            icon: const Icon(Icons.arrow_back, color: Colors.black),
          ),
          Expanded(
            child: Text(
              'Ambulance',
              style: TextStyles.font18BlackBold,
              textAlign: TextAlign.center,
            ),
          ),
          SizedBox(width: 48.w),
        ],
      ),
    );
  }
}
