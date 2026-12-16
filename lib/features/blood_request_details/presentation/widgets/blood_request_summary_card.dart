import 'package:lifeflow/core/theming/styles.dart';
import 'package:lifeflow/core/theming/theme_extension.dart';
import 'package:material_ui/material_ui.dart';

class BloodRequestSummaryCard extends StatelessWidget {
  final String bloodType;
  final int numberOfUnits;
  final String status;

  const BloodRequestSummaryCard({
    super.key,
    required this.bloodType,
    required this.numberOfUnits,
    required this.status,
  });

  Color getStatusColor(bool isDark) {
    switch (status.trim().toLowerCase()) {
      case 'active':
      case 'completed':
        return isDark ? const Color(0xFF81C995) : const Color(0xFF23834D);

      case 'pending':
        return isDark ? const Color(0xFFFFCC80) : const Color(0xFFB45309);

      case 'cancelled':
      case 'canceled':
        return isDark ? const Color(0xFFFF7777) : const Color(0xFFD20C0C);

      default:
        return Colors.grey;
    }
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;
    final isDark = theme.brightness == Brightness.dark;

    final redColor = isDark ? const Color(0xFFFF7777) : const Color(0xFFD20C0C);

    final statusColor = getStatusColor(isDark);

    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: colors.surface,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: redColor.withAlpha(55)),
      ),
      child: Column(
        children: [
          Row(
            children: [
              Container(
                width: 56,
                height: 56,
                decoration: BoxDecoration(
                  color: redColor.withAlpha(22),
                  borderRadius: BorderRadius.circular(16),
                ),
                child: Icon(
                  Icons.bloodtype_outlined,
                  color: redColor,
                  size: 34,
                ),
              ),

              const SizedBox(width: 10),

              Expanded(
                child: Column(
                  children: [
                    Text(
                      'Blood Type',
                      textAlign: TextAlign.center,
                      style: theme.textTheme.bodySmall?.copyWith(
                        color: colors.onSurfaceVariant,
                      ),
                    ),
                    const SizedBox(height: 6),
                    Text(
                      bloodType,
                      style: theme.textTheme.headlineMedium?.copyWith(
                        color: redColor,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ],
                ),
              ),

              Container(width: 1, height: 48, color: colors.outlineVariant),

              Expanded(
                child: Column(
                  children: [
                    Text(
                      'Units Needed',
                      textAlign: TextAlign.center,
                      style: theme.textTheme.bodySmall?.copyWith(
                        color: colors.onSurfaceVariant,
                      ),
                    ),
                    const SizedBox(height: 6),
                    Text(
                      '$numberOfUnits ${numberOfUnits == 1 ? 'Unit' : 'Units'}',
                      textAlign: TextAlign.center,
                      style: theme.textTheme.titleLarge?.copyWith(
                        color: colors.onSurface,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),

          const SizedBox(height: 16),

          Divider(height: 1, color: colors.outlineVariant),

          const SizedBox(height: 14),

          Row(
            children: [
              Expanded(
                child: Text(
                  'Request Status',
                  style: theme.textTheme.bodyMedium?.copyWith(
                    color: colors.onSurfaceVariant,
                  ),
                ),
              ),
              const SizedBox(width: 8),
              Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 12,
                  vertical: 7,
                ),
                decoration: BoxDecoration(
                  color: statusColor.withAlpha(25),
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Container(
                      width: 7,
                      height: 7,
                      decoration: BoxDecoration(
                        color: statusColor,
                        shape: BoxShape.circle,
                      ),
                    ),
                    const SizedBox(width: 6),
                    Text(
                      status.trim().isEmpty ? 'Unknown' : status.trim(),
                      style: TextStyles.font12BlackRegular.adaptivePrimary(
                        context,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
