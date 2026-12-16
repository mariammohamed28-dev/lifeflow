import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:lifeflow/core/logic/theme_cubit.dart';
import 'package:lifeflow/core/theming/theme_extension.dart';
import 'package:material_ui/material_ui.dart';

class DarkMode extends StatelessWidget {
  const DarkMode({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<ThemeCubit, ThemeMode>(
      builder: (context, themeMode) {
        final isDark = themeMode == ThemeMode.dark;

        return SwitchListTile(
          contentPadding: EdgeInsets.symmetric(horizontal: 14.w, vertical: 5.h),

          secondary: Icon(
            Icons.dark_mode_outlined,
            size: 24.sp,

            color: isDark ? context.primaryColor : context.secondaryTextColor,
          ),

          title: Text(
            'Dark Mode',

            style: TextStyle(
              color: context.textColor,
              fontSize: 14.sp,
              fontWeight: FontWeight.w500,
            ),
          ),

          value: isDark,

          activeThumbColor: Colors.white,

          activeTrackColor: const Color(0xFFD20C0C),

          onChanged: (value) async {
            try {
              await context.read<ThemeCubit>().changeTheme(value);
            } catch (_) {
              if (!context.mounted) return;

              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(content: Text('Unable to change theme.')),
              );
            }
          },
        );
      },
    );
  }
}
