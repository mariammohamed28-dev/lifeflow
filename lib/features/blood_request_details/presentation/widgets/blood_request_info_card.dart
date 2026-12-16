import 'package:material_ui/material_ui.dart';

class BloodRequestInfoCard extends StatelessWidget {
  final String hospitalName;
  final String location;
  final String date;
  final String? notes;

  const BloodRequestInfoCard({
    super.key,
    required this.hospitalName,
    required this.location,
    required this.date,
    this.notes,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;
    final hasNotes = notes?.trim().isNotEmpty ?? false;

    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: colors.surface,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: colors.outlineVariant),
      ),
      child: Column(
        children: [
          RequestInfoItem(
            icon: Icons.local_hospital_outlined,
            title: 'Hospital',
            value: hospitalName,
          ),

          const SizedBox(height: 12),
          const Divider(height: 1),
          const SizedBox(height: 12),

          RequestInfoItem(
            icon: Icons.location_on_outlined,
            title: 'Location',
            value: location,
          ),

          const SizedBox(height: 12),
          const Divider(height: 1),
          const SizedBox(height: 12),

          RequestInfoItem(
            icon: Icons.calendar_today_outlined,
            title: 'Date',
            value: date,
          ),

          if (hasNotes) ...[
            const SizedBox(height: 12),
            const Divider(height: 1),
            const SizedBox(height: 12),

            RequestInfoItem(
              icon: Icons.description_outlined,
              title: 'Notes',
              value: notes!,
            ),
          ],
        ],
      ),
    );
  }
}

class RequestInfoItem extends StatelessWidget {
  final IconData icon;
  final String title;
  final String value;

  const RequestInfoItem({
    super.key,
    required this.icon,
    required this.title,
    required this.value,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;

    final isDark = theme.brightness == Brightness.dark;

    final redColor = isDark ? const Color(0xFFFF7777) : const Color(0xFFD20C0C);

    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Container(
          width: 44,
          height: 44,
          decoration: BoxDecoration(
            color: redColor.withAlpha(22),
            borderRadius: BorderRadius.circular(12),
          ),
          child: Icon(icon, color: redColor, size: 23),
        ),

        const SizedBox(width: 14),

        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                title,
                style: theme.textTheme.bodySmall?.copyWith(
                  color: colors.onSurfaceVariant,
                  fontWeight: FontWeight.w500,
                ),
              ),

              const SizedBox(height: 5),

              Text(
                value.trim().isEmpty ? 'Not provided' : value.trim(),
                style: theme.textTheme.bodyLarge?.copyWith(
                  color: colors.onSurface,
                  fontWeight: FontWeight.w500,
                  height: 1.4,
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}
