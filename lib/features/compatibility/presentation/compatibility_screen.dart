import 'package:flutter_screenutil/flutter_screenutil.dart';

import 'package:lifeflow/core/helpers/extensions.dart';
import 'package:lifeflow/core/helpers/spacing.dart';
import 'package:lifeflow/core/theming/styles.dart';
import 'package:lifeflow/features/compatibility/presentation/data/blood_compatibility_data_model.dart';
import 'package:material_ui/material_ui.dart';

class CompatibilityScreen extends StatelessWidget {
  const CompatibilityScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: 10.w, vertical: 15.h),
          child: Column(
            children: [
              _buildAppBar(context),

              verticalSpace(20.h),

              _buildIntroduction(theme),

              verticalSpace(20.h),

              Expanded(
                child: SingleChildScrollView(
                  child: SingleChildScrollView(
                    scrollDirection: Axis.horizontal,
                    child: _buildCompatibilityTable(theme),
                  ),
                ),
              ),

              verticalSpace(12.h),

              _buildDisclaimer(theme),
            ],
          ),
        ),
      ),
    );
  }

  // App Bar
  Widget _buildAppBar(BuildContext context) {
    return Row(
      children: [
        IconButton(
          onPressed: () {
            customReplacementNavigate(context, '/homeScreen');
          },
          icon: const Icon(Icons.arrow_back, color: Colors.black),
        ),

        Expanded(
          child: Text(
            'Compatibility',
            textAlign: TextAlign.center,
            style: TextStyles.font22BlackBold,
          ),
        ),

        SizedBox(width: 48.w),
      ],
    );
  }

  // Introduction
  Widget _buildIntroduction(ThemeData theme) {
    return Column(
      children: [
        Text(
          'Blood Type Compatibility',
          textAlign: TextAlign.center,
          style: TextStyles.font22BlackBold,
        ),

        verticalSpace(8.h),

        Text(
          'Check which blood types are compatible '
          'for Red Blood Cell (RBC) transfusion.',
          textAlign: TextAlign.center,
          style: TextStyle(
            fontSize: 12.sp,
            color: theme.colorScheme.onSurfaceVariant,
          ),
        ),
      ],
    );
  }

  // Compatibility Table
  Widget _buildCompatibilityTable(ThemeData theme) {
    return DataTable(
      columnSpacing: 15.w,
      horizontalMargin: 10.w,
      headingRowHeight: 60.h,
      dataRowMinHeight: 55.h,
      dataRowMaxHeight: 100.h,

      border: TableBorder.all(color: theme.colorScheme.outline),

      columns: [
        DataColumn(
          label: SizedBox(
            width: 65.w,
            child: Text(
              'Blood Type',
              textAlign: TextAlign.center,
              style: TextStyles.font12BlackSemiBold,
            ),
          ),
        ),

        DataColumn(
          label: SizedBox(
            width: 120.w,
            child: Text(
              'Can Donate To',
              textAlign: TextAlign.center,
              style: TextStyles.font12BlackSemiBold,
            ),
          ),
        ),

        DataColumn(
          label: SizedBox(
            width: 130.w,
            child: Text(
              'Can Receive From',
              textAlign: TextAlign.center,
              style: TextStyles.font12BlackSemiBold,
            ),
          ),
        ),
      ],

      rows:
          bloodCompatibilityData.map((item) {
            return DataRow(
              cells: [
                // Blood Type
                DataCell(
                  SizedBox(
                    width: 65.w,
                    child: Text(
                      item.bloodType,
                      textAlign: TextAlign.center,
                      style: TextStyles.font12BlackSemiBold,
                    ),
                  ),
                ),

                // Can Donate To
                DataCell(
                  SizedBox(
                    width: 120.w,
                    child: Text(
                      item.canDonateTo.join(', '),
                      textAlign: TextAlign.center,
                      softWrap: true,
                      style: TextStyles.font12BlackSemiBold,
                    ),
                  ),
                ),

                // Can Receive From
                DataCell(
                  SizedBox(
                    width: 130.w,
                    child: Text(
                      item.canReceiveFrom.join(', '),
                      textAlign: TextAlign.center,
                      softWrap: true,
                      style: TextStyles.font12BlackSemiBold,
                    ),
                  ),
                ),
              ],
            );
          }).toList(),
    );
  }

  // Medical Disclaimer
  Widget _buildDisclaimer(ThemeData theme) {
    return Container(
      width: double.infinity,
      padding: EdgeInsets.all(12.w),

      decoration: BoxDecoration(
        color: theme.colorScheme.surfaceContainerHighest,
        borderRadius: BorderRadius.circular(10.r),
      ),

      child: Text(
        'Important: This chart provides general ABO and RhD '
        'compatibility information for red blood cell transfusions '
        'only. Actual transfusions require blood typing, antibody '
        'screening, and crossmatching by qualified medical professionals.',

        textAlign: TextAlign.center,

        style: TextStyle(
          fontSize: 10.sp,
          color: theme.colorScheme.onSurfaceVariant,
        ),
      ),
    );
  }
}
