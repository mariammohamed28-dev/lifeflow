import 'package:flutter_screenutil/flutter_screenutil.dart';

import 'package:lifeflow/core/theming/theme_extension.dart';
import 'package:lifeflow/core/widgets/dark_mode.dart';

import 'package:lifeflow/features/home/presentation/widgets/drawer/drawer_header.dart';
import 'package:lifeflow/features/home/presentation/widgets/drawer/drawer_item.dart';
import 'package:lifeflow/features/home/presentation/widgets/drawer/drawer_section_title.dart';
import 'package:lifeflow/features/home/presentation/widgets/drawer/drawer_footer.dart';

import 'package:material_ui/material_ui.dart';

class HomeDrawer extends StatelessWidget {
  const HomeDrawer({super.key});

  void _showAbout(BuildContext context) {
    showAboutDialog(
      context: context,

      applicationName: 'LifeFlow',

      applicationIcon: Icon(
        Icons.water_drop_rounded,
        color: context.primaryColor,
        size: 45.sp,
      ),

      children: const [
        Text(
          'LifeFlow is a blood donation application '
          'that helps users discover blood donation '
          'services and active blood requests.',
        ),
      ],
    );
  }

  void _showInformationDialog(
    BuildContext context, {
    required String title,
    required String description,
    required IconData icon,
  }) {
    showDialog<void>(
      context: context,

      builder: (dialogContext) {
        return AlertDialog(
          backgroundColor: dialogContext.cardColor,

          surfaceTintColor: Colors.transparent,

          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(20.r),
          ),

          icon: Icon(icon, color: dialogContext.primaryColor, size: 38.sp),

          title: Text(
            title,

            style: TextStyle(
              color: dialogContext.textColor,
              fontWeight: FontWeight.bold,
            ),
          ),

          content: Text(
            description,

            textAlign: TextAlign.center,

            style: TextStyle(color: dialogContext.secondaryTextColor),
          ),

          actions: [
            TextButton(
              onPressed: () {
                Navigator.of(dialogContext).pop();
              },

              child: Text(
                'Close',

                style: TextStyle(color: dialogContext.primaryColor),
              ),
            ),
          ],
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Drawer(
      width: 300.w,

      backgroundColor: context.cardColor,

      surfaceTintColor: Colors.transparent,

      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.horizontal(right: Radius.circular(22.r)),
      ),

      child: Column(
        children: [
          Expanded(
            child: ListView(
              padding: EdgeInsets.zero,

              children: [
                const HomeDrawerHeader(),

                Padding(
                  padding: EdgeInsets.symmetric(
                    horizontal: 12.w,
                    vertical: 10.h,
                  ),

                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,

                    children: [
                      const DrawerSectionTitle(title: 'Preferences'),

                      const DarkMode(),

                      SizedBox(height: 8.h),

                      Divider(color: context.borderColor),

                      const DrawerSectionTitle(title: 'Information'),

                      DrawerItem(
                        icon: Icons.info_outline_rounded,

                        title: 'About LifeFlow',

                        onTap: () {
                          _showAbout(context);
                        },
                      ),

                      DrawerItem(
                        icon: Icons.shield_outlined,

                        title: 'Privacy Policy',

                        onTap: () {
                          _showInformationDialog(
                            context,

                            title: 'Privacy Policy',

                            description:
                                'The privacy policy is not '
                                'available yet.',

                            icon: Icons.shield_outlined,
                          );
                        },
                      ),

                      DrawerItem(
                        icon: Icons.help_outline_rounded,

                        title: 'Help & Support',

                        onTap: () {
                          _showInformationDialog(
                            context,

                            title: 'Help & Support',

                            description:
                                'Support services are not '
                                'available yet.',

                            icon: Icons.help_outline_rounded,
                          );
                        },
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),

          Padding(
            padding: EdgeInsets.symmetric(horizontal: 20.w),

            child: Divider(color: context.borderColor),
          ),

          const SafeArea(top: false, child: DrawerFooter()),
        ],
      ),
    );
  }
}
