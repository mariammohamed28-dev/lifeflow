// // ignore_for_file: sized_box_for_whitespace

// import 'package:flutter_bloc/flutter_bloc.dart';
// import 'package:flutter_screenutil/flutter_screenutil.dart';
// import 'package:lifeflow/core/functions/navigation.dart';
// import 'package:lifeflow/core/helpers/spacing.dart';
// import 'package:lifeflow/features/profile/data/repository/profile_repository.dart';
// import 'package:lifeflow/features/profile/logic/profile_cubit.dart';
// import 'package:lifeflow/features/profile/logic/profile_state.dart';
// import 'package:lifeflow/features/profile/presentation/widgets/logout_dialog.dart';
// import 'package:lifeflow/features/profile/presentation/widgets/profile_body.dart';
// import 'package:lifeflow/features/profile/presentation/widgets/profile_header.dart';
// import 'package:material_ui/material_ui.dart';

// class ProfileScreen extends StatelessWidget {
//   const ProfileScreen({super.key});
//   void _showLogoutDialog(BuildContext context, ProfileCubit cubit) {
//     showDialog(
//       context: context,
//       builder: (dialogContext) {
//         return BlocProvider.value(
//           value: cubit,
//           child: BlocListener<ProfileCubit, ProfileState>(
//             listener: (context, state) {
//               if (state is ProfileLogoutSuccess) {
//                 Navigator.of(dialogContext).pop();
//                 customReplacementNavigate(context, '/loginScreen');
//               }

//               if (state is ProfileLogoutFailure) {
//                 ScaffoldMessenger.of(
//                   context,
//                 ).showSnackBar(SnackBar(content: Text(state.message)));
//               }
//             },
//             child: BlocBuilder<ProfileCubit, ProfileState>(
//               builder: (context, state) {
//                 return ShowLogoutDialog(
//                   onConfirm:
//                       state is ProfileLogoutLoading
//                           ? () {}
//                           : () => cubit.logout(),
//                 );
//               },
//             ),
//           ),
//         );
//       },
//     );
//   }

//   void _showDonationHistory(BuildContext context, List history) {
//     showModalBottomSheet(
//       context: context,
//       isScrollControlled: true,
//       builder: (context) {
//         return SafeArea(
//           child: Padding(
//             padding: const EdgeInsets.all(20),
//             child: Column(
//               mainAxisSize: MainAxisSize.min,
//               children: [
//                 const Text(
//                   'Donation History',
//                   style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
//                 ),
//                 const SizedBox(height: 16),
//                 Flexible(
//                   child: SingleChildScrollView(
//                     // child: DonationHistorySection(
//                     //   history: history.cast(),
//                     // ),
//                   ),
//                 ),
//               ],
//             ),
//           ),
//         );
//       },
//     );
//   }

//   @override
//   Widget build(BuildContext context) {
//     return BlocProvider(
//       create: (_) => ProfileCubit(ProfileRepository())..loadProfile(),
//       child: Builder(
//         builder: (context) {
//           return Scaffold(
//             backgroundColor: Theme.of(context).scaffoldBackgroundColor,
//             body: SafeArea(
//               child: BlocConsumer<ProfileCubit, ProfileState>(
//                 listener: (context, state) {
//                   if (state is ProfileFailure) {
//                     ScaffoldMessenger.of(
//                       context,
//                     ).showSnackBar(SnackBar(content: Text(state.message)));
//                   }
//                 },
//                 builder: (context, state) {
//                   if (state is ProfileLoading || state is ProfileInitial) {
//                     return const Center(child: CircularProgressIndicator());
//                   }

//                   if (state is ProfileFailure) {
//                     return Center(
//                       child: Padding(
//                         padding: const EdgeInsets.all(24),
//                         child: Column(
//                           mainAxisSize: MainAxisSize.min,
//                           children: [
//                             const Icon(
//                               Icons.error_outline,
//                               size: 48,
//                               color: Colors.red,
//                             ),
//                             const SizedBox(height: 12),
//                             Text(state.message, textAlign: TextAlign.center),
//                             const SizedBox(height: 16),
//                             ElevatedButton(
//                               onPressed: () {
//                                 context.read<ProfileCubit>().loadProfile();
//                               },
//                               child: const Text('Retry'),
//                             ),
//                           ],
//                         ),
//                       ),
//                     );
//                   }

//                   if (state is ProfileSuccess) {
//                     final user = state.user;
//                     final cubit = context.read<ProfileCubit>();

//                     return SingleChildScrollView(
//                       child: Column(
//                         crossAxisAlignment: CrossAxisAlignment.start,
//                         children: [
//                           ProfileHeader(user: user),
//                           verticalSpace(12.h),
//                           ProfileBody(
//                             user: user,
//                             onLogout: () {
//                               _showLogoutDialog(context, cubit);
//                             },
//                             onDonationHistory: () {
//                               _showDonationHistory(
//                                 context,
//                                 user.donationHistory,
//                               );
//                             },
//                             onNotifications: () {
//                               // Connect to Notifications Screen.
//                             },
//                             onPrivacySecurity: () {
//                               // Connect to Privacy & Security Screen.
//                             },
//                             onHelpSupport: () {
//                               // Connect to Help & Support Screen.
//                             },
//                           ),
//                         ],
//                       ),
//                     );
//                   }

//                   return const SizedBox.shrink();
//                 },
//               ),
//             ),
//           );
//         },
//       ),
//     );
//   }
// }
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:lifeflow/core/helpers/extensions.dart';
import 'package:lifeflow/core/theming/theme_extension.dart';

import 'package:lifeflow/features/profile/data/model/user_profile_model.dart';
import 'package:lifeflow/features/profile/data/repository/profile_repository.dart';

import 'package:lifeflow/features/profile/logic/profile_cubit.dart';
import 'package:lifeflow/features/profile/logic/profile_state.dart';

import 'package:lifeflow/features/profile/presentation/widgets/profile_app_bar.dart';
import 'package:lifeflow/features/profile/presentation/widgets/profile_body.dart';
import 'package:lifeflow/features/profile/presentation/widgets/profile_error_view.dart';
import 'package:lifeflow/features/profile/presentation/widgets/profile_loading_view.dart';
import 'package:lifeflow/features/profile/presentation/widgets/logout_dialog.dart';
import 'package:material_ui/material_ui.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => ProfileCubit(ProfileRepository())..loadProfile(),
      child: const ProfileView(),
    );
  }
}

class ProfileView extends StatelessWidget {
  const ProfileView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: context.backgroundColor,

      appBar: const ProfileAppBar(),

      body: SafeArea(
        top: false,

        child: BlocConsumer<ProfileCubit, ProfileState>(
          listener: _handleState,

          builder: (context, state) {
            if (state is ProfileInitial || state is ProfileLoading) {
              return const ProfileLoadingView();
            }

            if (state is ProfileFailure) {
              return ProfileErrorView(
                message: state.message,
                onRetry: () {
                  context.read<ProfileCubit>().loadProfile();
                },
              );
            }

            if (state is ProfileSuccess) {
              return _buildProfileBody(context: context, user: state.user);
            }

            if (state is ProfileLogoutLoading) {
              return _buildProfileBody(
                context: context,
                user: state.user,
                isLoggingOut: true,
              );
            }

            if (state is ProfileLogoutFailure) {
              return _buildProfileBody(context: context, user: state.user);
            }

            if (state is ProfileLogoutSuccess) {
              return const Center(child: CircularProgressIndicator());
            }

            return const SizedBox.shrink();
          },
        ),
      ),
    );
  }

  // Handle side effects such as navigation and SnackBars.

  void _handleState(BuildContext context, ProfileState state) {
    if (state is ProfileLogoutSuccess) {
      customReplacementNavigate(context, "/loginScreen");
    }

    if (state is ProfileLogoutFailure) {
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text(state.message)));
    }
  }

  // Build profile content.

  Widget _buildProfileBody({
    required BuildContext context,
    required UserProfileModel user,
    bool isLoggingOut = false,
  }) {
    return ProfileBody(
      user: user,

      isLoggingOut: isLoggingOut,

      onLogout: () {
        _showLogoutDialog(context);
      },
      onDonationHistory: () {},
      onEditProfile: () {
        // Navigate to Edit Profile Screen
      },

      onBloodRequests: () {
        // Navigate to My Blood Requests Screen
      },

      onNotifications: () {
        // Navigate to Notifications Screen
      },

      onPrivacySecurity: () {
        // Navigate to Privacy & Security Screen
      },

      onHelpSupport: () {
        // Navigate to Help & Support Screen
      },
      // onHistory: () {
      //   _navigateToDonationHistory(
      //     context,
      //     user.donationHistory,
      //   );
      // },
    );
  }

  // Show logout confirmation dialog.

  Future<void> _showLogoutDialog(BuildContext context) async {
    final cubit = context.read<ProfileCubit>();
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (dialogContext) {
        return const ShowLogoutDialog();
      },
    );

    if (confirmed != true || !context.mounted) {
      return;
    }

    await cubit.logout();
  }

  // Navigate to donation history screen.

  // void _navigateToDonationHistory(
  //   BuildContext context,
  //   List<DonationHistoryModel> history,
  // ) {
  //   Navigator.of(context).push(
  //     MaterialPageRoute<void>(
  //       builder: (_) => DonationHistoryScreen(
  //         history: history,
  //       ),
  //   ),
  // );
  // }
}
