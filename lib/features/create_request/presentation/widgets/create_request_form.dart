import 'package:lifeflow/core/theming/colors.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:lifeflow/core/helpers/spacing.dart';
import 'package:lifeflow/core/theming/styles.dart';
import 'package:lifeflow/core/widgets/app_button.dart';
import 'package:lifeflow/core/widgets/app_text_form_field.dart';
import 'package:lifeflow/features/create_request/logic/cubit/create_blood_request_cubit.dart';
import 'package:lifeflow/features/create_request/logic/cubit/create_blood_request_state.dart';
import 'package:material_ui/material_ui.dart';

class CreateRequestForm extends StatefulWidget {
  const CreateRequestForm({super.key});

  @override
  State<CreateRequestForm> createState() => _CreateRequestFormState();
}

class _CreateRequestFormState extends State<CreateRequestForm> {
  @override
  void initState() {
    super.initState();
    context.read<CreateBloodRequestCubit>().loadInstitution();
  }

  String? _validateNumberOfUnits(String? value) {
    final units = int.tryParse(value?.trim() ?? '');

    if (units == null || units <= 0) {
      return 'Please enter a valid number of units';
    }

    return null;
  }

  String? _validateNotes(String? value) {
    if ((value?.trim().length ?? 0) > 500) {
      return 'Notes must not exceed 500 characters';
    }

    return null;
  }

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<CreateBloodRequestCubit, CreateBloodRequestState>(
      listener: (context, state) {
        final cubit = context.read<CreateBloodRequestCubit>();

        if (state is CreateBloodRequestSuccess) {
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(
              content: Text('Request Created Successfully'),
              backgroundColor: Colors.green,
            ),
          );
        } else if (state is CreateBloodRequestFailure && cubit.hasInstitution) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Text(state.errMessage),
              backgroundColor: ColorsManager.mainRed,
            ),
          );
        }
      },
      builder: (context, state) {
        final cubit = context.read<CreateBloodRequestCubit>();
        final isLoading = state is CreateBloodRequestLoading;

        if (!cubit.hasInstitution) {
          return isLoading
              ? const Center(child: CircularProgressIndicator())
              : _buildInstitutionError(cubit, state);
        }

        return Form(
          key: cubit.formKey,
          child: AbsorbPointer(
            absorbing: isLoading,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                _buildInstitutionCard(cubit),

                verticalSpace(24.h),

                _buildBloodTypeField(cubit, isLoading),

                verticalSpace(16.h),

                AppTextFormField(
                  hintText: 'Number of Units *',
                  controller: cubit.numberOfUnits,
                  keyboardType: TextInputType.number,
                  validator: _validateNumberOfUnits,
                ),

                verticalSpace(20.h),

                _buildUrgencyField(cubit, isLoading),

                verticalSpace(20.h),

                _buildNeededByField(cubit, isLoading),

                verticalSpace(20.h),

                _buildNotesField(cubit, isLoading),

                verticalSpace(30.h),

                SizedBox(
                  width: double.infinity,
                  height: 50.h,
                  child:
                      isLoading
                          ? const Center(child: CircularProgressIndicator())
                          : AppButton(
                            onPressed: () {
                              FocusScope.of(context).unfocus();
                              cubit.createBloodRequest();
                            },
                            buttonText: 'Publish Blood Request',
                            textStyle: TextStyles.font16WhiteSemiBold,
                          ),
                ),

                verticalSpace(12.h),

                Center(
                  child: Text(
                    'Only verified institutions can publish requests.',
                    textAlign: TextAlign.center,
                    style: Theme.of(context).textTheme.bodySmall,
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  // Display institution information.
  Widget _buildInstitutionCard(CreateBloodRequestCubit cubit) {
    final isHospital = cubit.institutionType == 'hospital';

    return Card(
      margin: EdgeInsets.zero,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16.r)),
      child: Column(
        children: [
          ListTile(
            leading: Icon(
              isHospital
                  ? Icons.local_hospital_outlined
                  : Icons.bloodtype_outlined,
              color: ColorsManager.mainRed,
            ),
            title: Text(
              cubit.hospitalName,
              style: const TextStyle(fontWeight: FontWeight.bold),
            ),
            subtitle: Text(
              isHospital ? 'Verified Hospital' : 'Verified Blood Bank',
              style: const TextStyle(color: Colors.green),
            ),
            trailing: const Icon(Icons.verified, color: Colors.green),
          ),

          const Divider(),

          ListTile(
            leading: Icon(
              Icons.location_on_outlined,
              color: ColorsManager.mainRed,
            ),
            title: const Text('Donation Location'),
            subtitle: Text(cubit.location),
          ),

          ListTile(
            leading: Icon(Icons.phone_outlined, color: ColorsManager.mainRed),
            title: const Text('Contact Number'),
            subtitle: Text(cubit.contactPhone),
          ),
        ],
      ),
    );
  }

  Widget _buildBloodTypeField(CreateBloodRequestCubit cubit, bool isLoading) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;
    final bloodTypes = CreateBloodRequestCubit.bloodTypes;

    return FormField<String>(
      validator: (value) {
        if (value == null || !bloodTypes.contains(value)) {
          return 'Please select a blood type';
        }

        return null;
      },
      builder: (field) {
        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('Blood Type *', style: theme.textTheme.titleSmall),

            verticalSpace(10.h),

            GridView.builder(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              itemCount: bloodTypes.length,
              gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 4,
                crossAxisSpacing: 8.w,
                mainAxisSpacing: 8.h,
                childAspectRatio: 1.25,
              ),
              itemBuilder: (context, index) {
                final value = bloodTypes[index];
                final isSelected = field.value == value;

                return InkWell(
                  borderRadius: BorderRadius.circular(12.r),
                  onTap:
                      isLoading
                          ? null
                          : () {
                            field.didChange(value);
                            cubit.selectBloodType(value);
                            field.validate();
                          },
                  child: Container(
                    alignment: Alignment.center,
                    decoration: BoxDecoration(
                      color:
                          isSelected
                              ? ColorsManager.mainRed
                              : colorScheme.surface,
                      borderRadius: BorderRadius.circular(12.r),
                      border: Border.all(
                        color:
                            isSelected
                                ? ColorsManager.mainRed
                                : colorScheme.outlineVariant,
                      ),
                    ),
                    child: Text(
                      value,
                      style: TextStyle(
                        fontSize: 18.sp,
                        fontWeight: FontWeight.w600,
                        color:
                            isSelected ? Colors.white : colorScheme.onSurface,
                      ),
                    ),
                  ),
                );
              },
            ),

            if (field.hasError) _buildFieldError(field.errorText!),
          ],
        );
      },
    );
  }

  // Urgency level selector.
  Widget _buildUrgencyField(CreateBloodRequestCubit cubit, bool isLoading) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;
    final isDark = theme.brightness == Brightness.dark;

    final urgencyColors = {
      'normal': isDark ? Colors.green.shade300 : Colors.green.shade700,
      'urgent': isDark ? Colors.orange.shade300 : Colors.orange.shade900,
      'critical': isDark ? Colors.red.shade300 : Colors.red.shade700,
    };

    const urgencyIcons = {
      'normal': Icons.access_time,
      'urgent': Icons.error_outline,
      'critical': Icons.warning_amber_rounded,
    };

    final levels = CreateBloodRequestCubit.urgencyLevels;

    return FormField<String>(
      validator: (value) {
        if (value == null || !levels.contains(value)) {
          return 'Please select an urgency level';
        }

        return null;
      },
      builder: (field) {
        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('Urgency Level *', style: theme.textTheme.titleSmall),

            verticalSpace(10.h),

            Row(
              children:
                  levels.map((level) {
                    final isSelected = field.value == level;

                    final color = urgencyColors[level] ?? colorScheme.primary;

                    return Expanded(
                      child: Padding(
                        padding: EdgeInsets.symmetric(horizontal: 4.w),
                        child: InkWell(
                          borderRadius: BorderRadius.circular(14.r),
                          onTap:
                              isLoading
                                  ? null
                                  : () {
                                    field.didChange(level);
                                    cubit.selectUrgency(level);
                                    field.validate();
                                  },
                          child: AnimatedContainer(
                            duration: const Duration(milliseconds: 200),
                            padding: EdgeInsets.symmetric(
                              vertical: 16.h,
                              horizontal: 8.w,
                            ),
                            decoration: BoxDecoration(
                              color:
                                  isSelected
                                      ? color.withAlpha(30)
                                      : colorScheme.surface,
                              borderRadius: BorderRadius.circular(14.r),
                              border: Border.all(
                                color:
                                    isSelected
                                        ? color
                                        : colorScheme.outlineVariant,
                                width: 1.2,
                              ),
                            ),
                            child: Column(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                Icon(
                                  urgencyIcons[level] ?? Icons.info_outline,
                                  color: color,
                                  size: 24.sp,
                                ),

                                verticalSpace(6.h),

                                FittedBox(
                                  fit: BoxFit.scaleDown,
                                  child: Text(
                                    level[0].toUpperCase() + level.substring(1),
                                    style: TextStyle(
                                      fontSize: 15.sp,
                                      fontWeight: FontWeight.w700,
                                      color:
                                          isSelected
                                              ? color
                                              : colorScheme.onSurface,
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                      ),
                    );
                  }).toList(),
            ),
            if (field.hasError) _buildFieldError(field.errorText!),
          ],
        );
      },
    );
  }

  // Needed by date and time.
  Widget _buildNeededByField(CreateBloodRequestCubit cubit, bool isLoading) {
    final theme = Theme.of(context);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text('Needed By (Optional)', style: theme.textTheme.titleSmall),

        verticalSpace(10.h),

        ValueListenableBuilder<TextEditingValue>(
          valueListenable: cubit.dateController,
          builder: (context, value, child) {
            return TextFormField(
              controller: cubit.dateController,
              enabled: !isLoading,
              readOnly: true,
              onTap: () {
                FocusScope.of(context).unfocus();
                cubit.pickDateTime(context);
              },
              decoration: _inputDecoration('Select date and time').copyWith(
                prefixIcon: Icon(
                  Icons.calendar_today_outlined,
                  color: theme.colorScheme.primary,
                ),
                suffixIcon:
                    value.text.isNotEmpty
                        ? IconButton(
                          onPressed: isLoading ? null : cubit.clearNeededBy,
                          icon: const Icon(Icons.close),
                          tooltip: 'Clear date and time',
                        )
                        : null,
              ),
              validator: (value) {
                final date = cubit.selectedDateTime;

                if (date != null && !date.isAfter(DateTime.now())) {
                  return 'Please select a future date';
                }

                return null;
              },
            );
          },
        ),

        verticalSpace(6.h),

        Text('When is the blood needed?', style: theme.textTheme.bodySmall),
      ],
    );
  }

  // Additional notes.
  Widget _buildNotesField(CreateBloodRequestCubit cubit, bool isLoading) {
    final theme = Theme.of(context);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text('Additional Notes (Optional)', style: theme.textTheme.titleSmall),

        verticalSpace(10.h),

        TextFormField(
          controller: cubit.notes,
          enabled: !isLoading,
          minLines: 3,
          maxLines: 5,
          maxLength: 500,
          keyboardType: TextInputType.multiline,
          textAlignVertical: TextAlignVertical.top,
          validator: _validateNotes,
          decoration: _inputDecoration(
            'Add any special donation instructions...',
          ),
        ),

        Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Icon(
              Icons.info_outline,
              size: 16.sp,
              color: theme.colorScheme.onSurfaceVariant,
            ),

            horizontalSpace(6.w),

            Expanded(
              child: Text(
                'Do not include private patient information.',
                style: theme.textTheme.bodySmall,
              ),
            ),
          ],
        ),
      ],
    );
  }

  // Shared input decoration.
  InputDecoration _inputDecoration(String hintText) {
    final colorScheme = Theme.of(context).colorScheme;

    final border = OutlineInputBorder(
      borderRadius: BorderRadius.circular(14.r),
      borderSide: BorderSide(color: colorScheme.outlineVariant),
    );

    return InputDecoration(
      hintText: hintText,
      filled: true,
      fillColor: colorScheme.surfaceContainerHighest,
      contentPadding: EdgeInsets.all(16.w),
      border: border,
      enabledBorder: border,
      focusedBorder: border.copyWith(
        borderSide: BorderSide(color: colorScheme.primary),
      ),
    );
  }

  // Display validation error.
  Widget _buildFieldError(String message) {
    return Padding(
      padding: EdgeInsets.only(top: 6.h),
      child: Text(
        message,
        style: TextStyle(
          color: Theme.of(context).colorScheme.error,
          fontSize: 12.sp,
        ),
      ),
    );
  }

  // Display institution loading error.
  Widget _buildInstitutionError(
    CreateBloodRequestCubit cubit,
    CreateBloodRequestState state,
  ) {
    final message =
        state is CreateBloodRequestFailure
            ? state.errMessage
            : 'Institution information is not available';

    return Column(
      children: [
        verticalSpace(30.h),

        Icon(Icons.error_outline, size: 60.sp, color: ColorsManager.mainRed),

        verticalSpace(16.h),

        Text(message, textAlign: TextAlign.center),

        verticalSpace(24.h),

        AppButton(
          onPressed: cubit.loadInstitution,
          buttonText: 'Try Again',
          textStyle: TextStyles.font16WhiteSemiBold,
        ),
      ],
    );
  }
}
