import 'package:lifeflow/core/theming/colors.dart';
import 'package:material_ui/material_ui.dart';

class HomeHeader extends StatelessWidget {
  final String title;
  final String? actionText;
  final VoidCallback? onActionTap;

  const HomeHeader({
    super.key,
    required this.title,
    this.actionText,
    this.onActionTap,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Expanded(
          child: Text(
            title,
            style: TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.w700,
              color: HomeColors.primaryText(context),
            ),
          ),
        ),

        if (actionText != null)
          TextButton(
            onPressed: onActionTap,

            style: TextButton.styleFrom(
              foregroundColor: HomeColors.accentRed(context),
              padding: const EdgeInsets.symmetric(horizontal: 8),
            ),

            child: Text(
              actionText!,
              style: const TextStyle(fontSize: 12, fontWeight: FontWeight.w600),
            ),
          ),
      ],
    );
  }
}
