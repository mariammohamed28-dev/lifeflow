import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:lifeflow/core/helpers/spacing.dart';
import 'package:lifeflow/core/theming/colors.dart';
import 'package:material_ui/material_ui.dart';

class LifeFlowContainer extends StatelessWidget {
  final VoidCallback? onExploreTap;
  final String title;
  final String subtitle;
  final String buttonText;
  final IconData icon;

  const LifeFlowContainer({
    super.key,
    this.title = 'Give blood.\nGive hope.',
    this.subtitle = 'EVERY DROP MATTERS',
    this.buttonText = 'Explore Requests',
    this.icon = Icons.water_drop_rounded,
    this.onExploreTap,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,

      decoration: BoxDecoration(
        gradient: const LinearGradient(
          colors: [HomeColors.primaryRed, HomeColors.deepRed],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),

        borderRadius: BorderRadius.circular(22),

        boxShadow:
            HomeColors.isDark(context)
                ? []
                : [
                  BoxShadow(
                    color: HomeColors.primaryRed.withAlpha(30),
                    blurRadius: 18,
                    offset: const Offset(0, 6),
                  ),
                ],
      ),

      clipBehavior: Clip.antiAlias,

      child: Stack(
        children: [
          Positioned(
            top: -50,
            right: -45,
            child: Container(
              width: 170,
              height: 170,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: Colors.white.withAlpha(15),
              ),
            ),
          ),

          Positioned(
            bottom: -70,
            right: -20,
            child: Container(
              width: 160,
              height: 160,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: Colors.white.withAlpha(12),
              ),
            ),
          ),

          Padding(
            padding: const EdgeInsets.all(20),

            child: LayoutBuilder(
              builder: (context, constraints) {
                return Row(
                  children: [
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            subtitle,

                            style: TextStyle(
                              color: Color(0xFFFFD8D8),
                              fontSize: 10,
                              fontWeight: FontWeight.w500,
                              letterSpacing: 1.2,
                            ),
                          ),

                          verticalSpace(10.h),
                          Text(
                            title,

                            style: TextStyle(
                              color: Colors.white,
                              fontSize: 26,
                              fontWeight: FontWeight.w800,
                              height: 1.15,
                            ),
                          ),

                          verticalSpace(16.h),
                          TextButton(
                            onPressed: onExploreTap,

                            style: TextButton.styleFrom(
                              backgroundColor: Colors.white,
                              foregroundColor: HomeColors.primaryRed,
                              disabledBackgroundColor: Colors.white.withAlpha(
                                190,
                              ),
                              disabledForegroundColor: HomeColors.deepRed,
                              padding: const EdgeInsets.symmetric(
                                horizontal: 12,
                                vertical: 10,
                              ),
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(10),
                              ),
                            ),

                            child: Text(
                              buttonText,
                              style: const TextStyle(
                                fontSize: 12,
                                fontWeight: FontWeight.w700,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),

                    if (constraints.maxWidth >= 260) ...[
                      const SizedBox(width: 8),

                      SizedBox(
                        width: constraints.maxWidth >= 340 ? 108 : 86,
                        child:
                            icon == Icons.water_drop_rounded
                                ? const _BloodIllustration()
                                : Icon(icon, size: 80, color: Colors.white),
                      ),
                    ],
                  ],
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}

class _BloodIllustration extends StatelessWidget {
  const _BloodIllustration();

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 116,

      child: Stack(
        alignment: Alignment.center,
        children: [
          Icon(
            Icons.water_drop_rounded,
            size: 105,
            color: Colors.white.withAlpha(65),
          ),

          const Positioned(
            top: 53,
            child: Icon(Icons.favorite_rounded, color: Colors.white, size: 32),
          ),
        ],
      ),
    );
  }
}
