// ignore_for_file: deprecated_member_use

import 'package:material_ui/material_ui.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:lifeflow/core/functions/navigation.dart';
import 'package:lifeflow/core/theming/styles.dart';

class FaqAppBar extends StatelessWidget {
  const FaqAppBar({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 4.w, vertical: 8.h),
      child: Row(
        children: [
          IconButton(
            tooltip: 'Back',
            onPressed: () {
              customReplacementNavigate(context, "/homeScreen");
            },
            icon: const Icon(Icons.arrow_back, color: Colors.black),
          ),
          Expanded(
            child: Text(
              'Frequently Asked Questions',
              style: TextStyles.font18BlackBold,
              textAlign: TextAlign.center,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
            ),
          ),
          SizedBox(width: 48.w),
        ],
      ),
    );
  }
}
