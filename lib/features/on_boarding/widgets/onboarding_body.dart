import 'package:lifeflow/features/on_boarding/data/model/onboarding_model.dart';
import 'package:lifeflow/features/on_boarding/widgets/smooth_page_indicator.dart';
import 'package:material_ui/material_ui.dart';

class OnBoardingBody extends StatelessWidget {
  const OnBoardingBody({
    super.key,
    required this.controller,
    this.onPageChanged,
  });

  final PageController controller;
  final ValueChanged<int>? onPageChanged;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;

    return LayoutBuilder(
      builder: (context, bounds) {
        final gap = (bounds.maxHeight * 0.09)
            .clamp(8.0, 68.0)
            .toDouble();

        return Column(
          children: [
            Expanded(
              child: PageView.builder(
                controller: controller,
                onPageChanged: onPageChanged,
                itemCount: onBoardingData.length,
                itemBuilder: (context, index) {
                  final page = onBoardingData[index];

                  return LayoutBuilder(
                    builder: (context, area) {
                      final height = (area.maxHeight * 0.49)
                          .clamp(96.0, 360.0)
                          .toDouble();

                      return SingleChildScrollView(
                        key: PageStorageKey<int>(index),
                        child: ConstrainedBox(
                          constraints: BoxConstraints(
                            minHeight: area.maxHeight,
                          ),
                          child: Column(
                            mainAxisAlignment:
                                MainAxisAlignment.center,
                            children: [
                              SizedBox(
                                height: area.maxHeight * 0.11,
                              ),

                              // Onboarding Image
                              Image.asset(
                                page.imagePath,
                                width: area.maxWidth,
                                height: height,
                                fit: BoxFit.contain,
                                excludeFromSemantics: true,
                              ),

                              SizedBox(
                                height: area.maxHeight * 0.085,
                              ),

                              // Title
                              Text(
                                page.title,
                                textAlign: TextAlign.center,
                                style: TextStyle(
                                  fontSize: 24,
                                  fontWeight: FontWeight.w700,
                                  color: colors.onSurface,
                                ),
                              ),

                              const SizedBox(
                                height: 14,
                              ),

                              // Description
                              Padding(
                                padding:
                                    const EdgeInsets.symmetric(
                                  horizontal: 8,
                                ),
                                child: Text(
                                  page.subTitle,
                                  textAlign: TextAlign.center,
                                  style: TextStyle(
                                    fontSize: 14,
                                    height: 1.5,
                                    fontWeight: FontWeight.w400,
                                    color: colors.onSurfaceVariant,
                                  ),
                                ),
                              ),

                              const SizedBox(
                                height: 12,
                              ),
                            ],
                          ),
                        ),
                      );
                    },
                  );
                },
              ),
            ),

            // Page Indicator
            CustomSmoothPageIndicator(
              controller: controller,
            ),

            // Space between indicator and button
            SizedBox(
              height: gap,
            ),
          ],
        );
      },
    );
  }
}