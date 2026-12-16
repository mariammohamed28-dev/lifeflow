import 'package:firebase_auth/firebase_auth.dart';
import 'package:material_ui/material_ui.dart';
import 'package:flutter_svg/svg.dart';
import 'package:lifeflow/core/database/cache/cache_helper.dart';
import 'package:lifeflow/core/helpers/extensions.dart';
import 'package:lifeflow/core/helpers/spacing.dart';
import 'package:lifeflow/core/services/service_locator.dart';
import 'package:lifeflow/core/theming/colors.dart';
import 'package:lifeflow/core/theming/styles.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  @override
  void initState() {
    super.initState();
    _handleNavigation();
  }

  void _handleNavigation() {
    final bool isOnBoardingVisited =
        getIt<CacheHelper>().getData(key: "isOnBoardingVisited") ?? false;
    final user = FirebaseAuth.instance.currentUser;
    if (!isOnBoardingVisited) {
      delayedNavigate(context, "/onBoardingScreen");
      return;
    }
    if (user == null) {
      delayedNavigate(context, "/loginScreen");
      return;
    }
    if (user.emailVerified) {
      delayedNavigate(context, "/mainNavigationScreen");
    } else {
      delayedNavigate(context, "/loginScreen");
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: ColorsManager.mainRed,
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            SvgPicture.asset(
              'assets/svgs/logo.svg',
              colorFilter: ColorFilter.mode(
                ColorsManager.offWhite,
                BlendMode.srcIn,
              ),
            ),
            verticalSpace(5),
            Text('LifeFlow', style: TextStyles.font24WhiteBold),
            verticalSpace(10),
          ],
        ),
      ),
    );
  }
}

void delayedNavigate(BuildContext context, String path) {
  Future.delayed(const Duration(seconds: 2), () {
    if (!context.mounted) return;
    customReplacementNavigate(context, path);
  });
}
