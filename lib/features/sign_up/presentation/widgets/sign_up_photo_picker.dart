import 'package:material_ui/material_ui.dart';
import 'package:lifeflow/core/theming/colors.dart';
import 'package:lifeflow/features/sign_up/logic/cubit/sign_up_cubit.dart';

class SignUpPhotoPicker extends StatelessWidget {
  const SignUpPhotoPicker({super.key, required this.cubit});

  final SignUpCubit cubit;

  @override
  Widget build(BuildContext context) {
    final photo = cubit.photoBytes;

    return Column(
      children: [
        Stack(
          clipBehavior: Clip.none,
          children: [
            CircleAvatar(
              radius: 45,

              backgroundColor:
                  Theme.of(context).colorScheme.surfaceContainerHighest,

              child: ClipOval(
                child:
                    photo == null
                        ? const Icon(Icons.person_outline, size: 45)
                        : Image.memory(
                          photo,
                          width: 90,
                          height: 90,
                          fit: BoxFit.cover,
                          errorBuilder: (_, __, ___) {
                            return const Icon(Icons.broken_image);
                          },
                        ),
              ),
            ),

            Positioned(
              bottom: 0,
              right: -5,

              child: InkWell(
                onTap: cubit.isBusy ? null : cubit.pickProfilePhoto,

                borderRadius: BorderRadius.circular(30),

                child: CircleAvatar(
                  radius: 17,

                  backgroundColor: ColorsManager.mainRed,

                  child:
                      cubit.isPickingPhoto
                          ? const SizedBox(
                            height: 15,
                            width: 15,

                            child: CircularProgressIndicator(
                              strokeWidth: 2,
                              color: Colors.white,
                            ),
                          )
                          : const Icon(
                            Icons.camera_alt_outlined,
                            color: Colors.white,
                            size: 18,
                          ),
                ),
              ),
            ),
          ],
        ),

        const SizedBox(height: 10),

        Text(
          photo == null ? 'Add Profile Photo (Optional)' : 'Profile Photo',

          style: Theme.of(context).textTheme.bodySmall,
        ),

        if (photo != null)
          TextButton(
            onPressed: cubit.isBusy ? null : cubit.removeProfilePhoto,

            child: const Text('Remove Photo'),
          ),
      ],
    );
  }
}
