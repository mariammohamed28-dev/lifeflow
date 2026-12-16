import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:lifeflow/core/theming/theme_extension.dart';
import 'package:material_ui/material_ui.dart';

class ProfileAvatar extends StatelessWidget {
  final String? photoUrl;

  const ProfileAvatar({super.key, required this.photoUrl});

  @override
  Widget build(BuildContext context) {
    final url = photoUrl?.trim();

    return ClipOval(
      child: SizedBox(
        width: 84.w,
        height: 84.w,
        child:
            url == null || url.isEmpty
                ? _buildPlaceholder(context)
                : Image.network(
                  url,
                  fit: BoxFit.cover,
                  errorBuilder: (_, __, ___) {
                    return _buildPlaceholder(context);
                  },
                ),
      ),
    );
  }

  Widget _buildPlaceholder(BuildContext context) {
    return ColoredBox(
      color: context.primaryColor.withAlpha(20),
      child: Center(
        child: Icon(
          Icons.person_outline_rounded,
          size: 44.sp,
          color: context.iconColor,
        ),
      ),
    );
  }
}
