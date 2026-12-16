import 'package:material_ui/material_ui.dart';
import 'package:smooth_page_indicator/smooth_page_indicator.dart';
import 'package:lifeflow/core/theming/colors.dart';
import 'package:lifeflow/features/on_boarding/data/model/onboarding_model.dart';

class CustomSmoothPageIndicator extends StatelessWidget {
  const CustomSmoothPageIndicator({super.key, required this.controller});
  final PageController controller;
  @override
  Widget build(BuildContext context) {
    return SmoothPageIndicator(
      controller: controller,
      count: onBoardingData.length,
      effect: ExpandingDotsEffect(
        expansionFactor: 2,
        spacing: 10,
        dotColor: ColorsManager.mainRed.withAlpha(55),
        activeDotColor: ColorsManager.mainRed,
        dotHeight: 12,
        dotWidth: 12,
      ),
    );
  }
}
