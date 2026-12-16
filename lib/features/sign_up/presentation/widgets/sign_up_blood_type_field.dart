import 'package:material_ui/material_ui.dart';
import 'package:lifeflow/features/sign_up/logic/cubit/sign_up_cubit.dart';

class SignUpBloodTypeField extends StatelessWidget {
  const SignUpBloodTypeField({super.key, required this.cubit});

  final SignUpCubit cubit;

  @override
  Widget build(BuildContext context) {
    return DropdownButtonFormField<String>(
      initialValue: cubit.bloodType,

      isExpanded: true,

      decoration: InputDecoration(
        hintText: 'Blood Type',

        prefixIcon: const Icon(Icons.bloodtype_outlined),

        border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),

        contentPadding: const EdgeInsets.symmetric(
          horizontal: 16,
          vertical: 16,
        ),
      ),

      items:
          SignUpCubit.bloodTypes
              .map(
                (bloodType) => DropdownMenuItem<String>(
                  value: bloodType,
                  child: Text(bloodType),
                ),
              )
              .toList(),

      onChanged: cubit.isBusy ? null : cubit.setBloodType,

      validator: (value) {
        if (value == null || value.isEmpty) {
          return 'Select your blood type or Unknown';
        }

        return null;
      },
    );
  }
}
