import 'package:lifeflow/core/theming/colors.dart';
import 'package:material_ui/material_ui.dart';

class QuickActionCard extends StatelessWidget {
  final IconData icon;
  final String title;
  final String subtitle;
  final VoidCallback? onTap;

  const QuickActionCard({
    super.key,
    required this.icon,
    required this.title,
    required this.subtitle,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(18),
        boxShadow: HomeColors.cardShadow(context),
      ),

      child: Material(
        color: HomeColors.surface(context),

        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(18),
          side: BorderSide(color: HomeColors.border(context)),
        ),

        clipBehavior: Clip.antiAlias,

        child: InkWell(
          onTap: onTap,

          child: Container(
            constraints: const BoxConstraints(minHeight: 136),

            padding: const EdgeInsets.all(14),

            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisAlignment: MainAxisAlignment.center,

              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,

                  children: [
                    Container(
                      width: 42,
                      height: 42,

                      decoration: BoxDecoration(
                        color: HomeColors.softRed(context),
                        borderRadius: BorderRadius.circular(12),
                      ),

                      child: Icon(
                        icon,
                        size: 23,
                        color: HomeColors.accentRed(context),
                      ),
                    ),

                    Icon(
                      Icons.arrow_outward_rounded,
                      size: 17,
                      color: HomeColors.secondaryText(context),
                    ),
                  ],
                ),

                const SizedBox(height: 12),

                Text(
                  title,
                  style: TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.w700,
                    color: HomeColors.primaryText(context),
                  ),
                ),

                const SizedBox(height: 4),

                Text(
                  subtitle,
                  style: TextStyle(
                    fontSize: 11,
                    color: HomeColors.secondaryText(context),
                    height: 1.4,
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
