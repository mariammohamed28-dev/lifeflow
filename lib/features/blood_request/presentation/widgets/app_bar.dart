import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:lifeflow/core/helpers/spacing.dart';
import 'package:lifeflow/core/theming/theme_extension.dart';
import 'package:material_ui/material_ui.dart';

class AppBarBloodRequest extends StatelessWidget {
  final VoidCallback? onBack;

  const AppBarBloodRequest({super.key, this.onBack});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 20.w),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // LifeFlow Logo

          Row(
            children: [
              Icon(
                Icons.water_drop_rounded,
                color: context.primaryColor,
                size: 28.sp,
              ),

              horizontalSpace(4.w),

              RichText(
                text: TextSpan(
                  style: TextStyle(
                    fontSize: 23.sp,
                    fontWeight: FontWeight.w800,
                    letterSpacing: -0.8,
                    color: context.textColor,
                  ),
                  children: [
                    const TextSpan(text: 'Life'),

                    TextSpan(
                      text: 'Flow',
                      style: TextStyle(color: context.primaryColor),
                    ),
                  ],
                ),
              ),
            ],
          ),

          verticalSpace(20.h),

          // Back Button & Screen Title
          Row(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Container(
                width: 40.w,
                height: 40.w,

                decoration: BoxDecoration(
                  color: context.cardColor,
                  shape: BoxShape.circle,

                  border: Border.all(color: context.borderColor, width: 0.8),

                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withValues(
                        alpha: context.isDark ? 0.15 : 0.05,
                      ),
                      blurRadius: 12,
                      offset: const Offset(0, 4),
                    ),
                  ],
                ),

                child: IconButton(
                  padding: EdgeInsets.zero,
                  tooltip: 'Back to Home',

                  onPressed:
                      onBack ??
                      () {
                        Navigator.maybePop(context);
                      },

                  icon: Icon(
                    Icons.arrow_back_ios_new_rounded,
                    color: context.textColor,
                    size: 18.sp,
                  ),
                ),
              ),

              horizontalSpace(12.w),

              Expanded(
                child: Text(
                  'Blood Requests',
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,

                  style: TextStyle(
                    fontSize: 26.sp,
                    fontWeight: FontWeight.w800,
                    color: context.textColor,
                    letterSpacing: -0.8,
                    height: 1.2,
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
