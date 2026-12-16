import 'package:lifeflow/core/theming/styles.dart';
import 'package:lifeflow/core/theming/theme_extension.dart';
import 'package:material_ui/material_ui.dart';

class ProfileAppBar extends StatelessWidget implements PreferredSizeWidget {
  final VoidCallback? onSettings;

  const ProfileAppBar({super.key, this.onSettings});

  @override
  Size get preferredSize => const Size.fromHeight(kToolbarHeight);

  @override
  Widget build(BuildContext context) {
    return AppBar(
      backgroundColor: context.backgroundColor,
      surfaceTintColor: Colors.transparent,
      centerTitle: false,
      foregroundColor: context.textColor,

      title: Text(
        'My Profile',
        style: TextStyles.font18BlackBold.adaptive(context),
      ),

      actions: [
        if (onSettings != null)
          IconButton(
            onPressed: onSettings,
            tooltip: 'Settings',
            icon: Icon(Icons.settings_accessibility, color: context.iconColor),
          ),
      ],
    );
  }
}
