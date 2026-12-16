// ignore_for_file: public_member_api_docs, sort_constructors_first, unused_import
import 'package:lifeflow/core/logic/theme_cubit.dart';
import 'package:lifeflow/core/theming/app_theme.dart';
import 'package:material_ui/material_ui.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:lifeflow/core/routing/app_router.dart';

class Lifeflow extends StatelessWidget {
  const Lifeflow({super.key});

  @override
  Widget build(BuildContext context) {
    return ScreenUtilInit(
      designSize: const Size(375, 812),
      minTextAdapt: true,
      splitScreenMode: true,

      builder: (context, child) {
        return BlocBuilder<ThemeCubit, ThemeMode>(
          builder: (context, themeMode) {
            return MaterialApp.router(
              title: 'LifeFlow',

              debugShowCheckedModeBanner: false,
              routerConfig: router,
              theme: AppTheme.lightTheme,
              darkTheme: AppTheme.darkTheme,
              themeMode: themeMode,
            );
          },
        );
      },
    );
  }
}
