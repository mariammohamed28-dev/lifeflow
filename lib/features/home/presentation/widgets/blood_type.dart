import 'package:lifeflow/core/theming/theme_extension.dart';
import 'package:material_ui/material_ui.dart';
import 'package:lifeflow/core/helpers/spacing.dart';
import 'package:lifeflow/core/theming/styles.dart';

class BloodTypeCard extends StatelessWidget {
  const BloodTypeCard({super.key});
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.all(12.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            "Blood Type",
            style: TextStyles.font12BlackSemiBold.copyWith(
              color: context.textColor,
            ),
          ),

          verticalSpace(8),
          GridView.count(
            crossAxisCount: 4,
            crossAxisSpacing: 12,
            mainAxisSpacing: 12,
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            children: [
              BloodImageCard(imagePath: 'assets/images/a-.png'),
              BloodImageCard(imagePath: 'assets/images/a+.png'),
              BloodImageCard(imagePath: 'assets/images/b-.png'),
              BloodImageCard(imagePath: 'assets/images/b+.png'),
              BloodImageCard(imagePath: 'assets/images/o-.png'),
              BloodImageCard(imagePath: 'assets/images/o+.png'),
              BloodImageCard(imagePath: 'assets/images/ab-.png'),
              BloodImageCard(imagePath: 'assets/images/ab+.png'),
            ],
          ),
        ],
      ),
    );
  }
}

class BloodImageCard extends StatelessWidget {
  final String imagePath;
  const BloodImageCard({super.key, required this.imagePath});

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        border: Border.all(color: Colors.red),
        borderRadius: BorderRadius.circular(12),
      ),
      padding: const EdgeInsets.all(8),
      child: Center(
        child: Image.asset(imagePath, height: 66, fit: BoxFit.contain),
      ),
    );
  }
}
