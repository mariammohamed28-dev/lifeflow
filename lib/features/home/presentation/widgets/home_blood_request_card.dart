import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:lifeflow/core/helpers/spacing.dart';
import 'package:lifeflow/core/theming/colors.dart';
import 'package:lifeflow/core/theming/styles.dart';
import 'package:lifeflow/features/create_request/data/create_request_model.dart';
import 'package:material_ui/material_ui.dart';

// Import your existing BloodRequestModel.

class HomeBloodRequestCard extends StatelessWidget {
  final BloodRequestModel request;
  final VoidCallback? onTap;

  const HomeBloodRequestCard({super.key, required this.request, this.onTap});

  @override
  Widget build(BuildContext context) {
    return Material(
      color: HomeColors.surface(context),

      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16),
        side: BorderSide(color: HomeColors.border(context)),
      ),

      clipBehavior: Clip.antiAlias,

      child: InkWell(
        onTap: onTap,

        child: Padding(
          padding: const EdgeInsets.all(12),

          child: Row(
            children: [
              Container(
                width: 58,
                padding: const EdgeInsets.symmetric(vertical: 10),

                decoration: BoxDecoration(
                  color: HomeColors.softRed(context),
                  borderRadius: BorderRadius.circular(12),
                ),

                child: Column(
                  children: [
                    Icon(
                      Icons.water_drop_outlined,
                      size: 22,
                      color: HomeColors.accentRed(context),
                    ),

                    verticalSpace(4.h),
                    Text(
                      request.bloodType,

                      style: TextStyles.font18BlackBold.copyWith(
                        color: HomeColors.secondaryText(context),
                      ),
                    ),
                  ],
                ),
              ),

              horizontalSpace(12.w),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,

                  children: [
                    Text(
                      request.hospitalName,

                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,

                      style: TextStyles.font12BlackSemiBold.copyWith(
                        color: HomeColors.secondaryText(context),
                      ),
                    ),

                    const SizedBox(height: 6),

                    Row(
                      children: [
                        Icon(
                          Icons.location_on_outlined,
                          size: 14,
                          color: HomeColors.secondaryText(context),
                        ),

                        const SizedBox(width: 4),

                        Expanded(
                          child: Text(
                            request.location,

                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,

                            style: TextStyle(
                              fontSize: 12,
                              color: HomeColors.secondaryText(context),
                            ),
                          ),
                        ),
                      ],
                    ),

                    const SizedBox(height: 5),

                    Text(
                      '${request.numberOfUnits} units needed',

                      style: TextStyle(
                        fontSize: 12,
                        color: HomeColors.secondaryText(context),
                      ),
                    ),
                  ],
                ),
              ),

              const SizedBox(width: 8),

              Column(
                crossAxisAlignment: CrossAxisAlignment.end,

                children: [
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 9,
                      vertical: 5,
                    ),

                    decoration: BoxDecoration(
                      color:
                          request.status.toLowerCase() == 'active'
                              ? HomeColors.softGreen(context)
                              : HomeColors.background(context),

                      borderRadius: BorderRadius.circular(20),
                    ),

                    child: Text(
                      request.status,

                      style: TextStyle(
                        fontSize: 10,
                        fontWeight: FontWeight.w600,

                        color:
                            request.status.toLowerCase() == 'active'
                                ? HomeColors.success(context)
                                : HomeColors.secondaryText(context),
                      ),
                    ),
                  ),

                  const SizedBox(height: 12),

                  Row(
                    children: [
                      Text(
                        'View',
                        style: TextStyles.font12BlackRegular.copyWith(
                          color: HomeColors.secondaryText(context),
                        ),
                      ),

                      Icon(
                        Icons.chevron_right_rounded,
                        size: 18,
                        color: HomeColors.accentRed(context),
                      ),
                    ],
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
