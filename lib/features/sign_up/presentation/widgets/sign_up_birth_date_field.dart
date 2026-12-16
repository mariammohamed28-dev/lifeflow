import 'package:material_ui/material_ui.dart';
import 'package:lifeflow/features/sign_up/logic/cubit/sign_up_cubit.dart';

class SignUpBirthDateField extends StatelessWidget {
  const SignUpBirthDateField({super.key, required this.cubit});

  final SignUpCubit cubit;

  @override
  Widget build(BuildContext context) {
    return TextFormField(
      controller: cubit.birthDateController,

      readOnly: true,

      enabled: !cubit.isBusy,

      decoration: InputDecoration(
        hintText: 'Date of Birth',

        suffixIcon: const Icon(Icons.calendar_today_outlined),

        border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),

        contentPadding: const EdgeInsets.symmetric(
          horizontal: 16,
          vertical: 16,
        ),
      ),

      onTap: () async {
        final today = DateUtils.dateOnly(DateTime.now());

        final selectedDate = await showDatePicker(
          context: context,

          initialDate: cubit.birthDate ?? DateTime(today.year - 18, 1, 1),

          firstDate: DateTime(1900),

          lastDate: today,
        );

        if (!context.mounted || cubit.isClosed) {
          return;
        }

        if (selectedDate != null) {
          cubit.setBirthDate(selectedDate);
        }
      },

      validator: (value) {
        if (value == null || value.isEmpty) {
          return 'Please select your date of birth';
        }

        final date = cubit.birthDate;

        if (date == null || cubit.calculateAge(date) <= 0) {
          return 'Please select a valid date of birth';
        }

        return null;
      },
    );
  }
}
