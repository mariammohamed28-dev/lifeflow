import 'package:lifeflow/core/theming/styles.dart';
import 'package:lifeflow/core/theming/theme_extension.dart';
import 'package:material_ui/material_ui.dart';

class ProfileSectionTitle extends StatelessWidget {
  final String title;

  const ProfileSectionTitle(this.title, {super.key});

  @override
  Widget build(BuildContext context) {
    return Text(title, style: TextStyles.font22BlackBold.adaptive(context));
  }
}
