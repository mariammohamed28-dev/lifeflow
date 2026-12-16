import 'package:lifeflow/core/helpers/spacing.dart';
import 'package:material_ui/material_ui.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:lifeflow/core/helpers/extensions.dart';
import 'package:lifeflow/features/on_boarding/function/on_boarding.dart';
import 'package:lifeflow/features/on_boarding/widgets/get_started_button.dart';
import 'package:lifeflow/features/on_boarding/widgets/logo_and_name.dart';
import 'package:lifeflow/features/on_boarding/widgets/nav_bar.dart';
import 'package:lifeflow/features/on_boarding/widgets/onboarding_body.dart';

class OnBoardingScreen extends StatefulWidget {
  const OnBoardingScreen({super.key});

  @override
  State<OnBoardingScreen> createState() => _OnBoardingViewState();
}

class _OnBoardingViewState extends State<OnBoardingScreen> {
  final PageController _controller = PageController(initialPage: 0);
  int currentIndex = 0;
  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 560),
            child: Padding(
              padding: const EdgeInsets.fromLTRB(20, 0, 20, 16),
              child: Column(
                children: [
                  NavBar(
                    onTap: () async {
                      final saved = await onBoardingVisited();
                      if (!context.mounted) return;
                      if (!saved) return;
                      customReplacementNavigate(context, "/loginScreen");
                    },
                  ),
                  const LogoAndName(),
                  verticalSpace(10.h),
                  Expanded(
                    child: OnBoardingBody(
                      onPageChanged: (index) {
                        setState(() {
                          currentIndex = index;
                        });
                      },
                      controller: _controller,
                    ),
                  ),
                  GetStartedButton(
                    currentIndex: currentIndex,
                    controller: _controller,
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
