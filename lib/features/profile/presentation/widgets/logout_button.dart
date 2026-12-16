import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:lifeflow/core/theming/theme_extension.dart';
import 'package:material_ui/material_ui.dart';

class LogoutButton extends StatelessWidget {
  final bool isLoading;
  final VoidCallback onTap;

  const LogoutButton({super.key, required this.isLoading, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: double.infinity,
      child: OutlinedButton.icon(
        onPressed: isLoading ? null : onTap,

        icon:
            isLoading
                ? SizedBox(
                  width: 18,
                  height: 18,
                  child: CircularProgressIndicator(
                    strokeWidth: 2,
                    color: context.primaryColor,
                  ),
                )
                : const Icon(Icons.logout),

        label: Text(isLoading ? 'Logging out...' : 'Log out'),

        style: OutlinedButton.styleFrom(
          backgroundColor: context.cardColor,

          foregroundColor: context.primaryColor,

          minimumSize: const Size(0, 52),

          side: BorderSide(color: context.primaryColor.withAlpha(55)),

          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16.r),
          ),
        ),
      ),
    );
  }
}
