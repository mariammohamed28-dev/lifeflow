import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:lifeflow/core/widgets/account_access_gate.dart';
import 'package:lifeflow/features/ambulance/presentation/ambulance_screen.dart';
import 'package:lifeflow/features/blood_donate_organization/presentation/blood_donate_organization_screen.dart';
import 'package:lifeflow/features/blood_request/presentation/blood_request_screen.dart';
import 'package:lifeflow/features/blood_request_details/presentation/blood_request_details_loader.dart';
import 'package:lifeflow/features/compatibility/presentation/compatibility_screen.dart';
import 'package:lifeflow/features/create_request/logic/cubit/create_blood_request_cubit.dart';
import 'package:lifeflow/features/create_request/presentation/create_request_screen.dart';
import 'package:lifeflow/features/faq/presentation/faq_screen.dart';
import 'package:lifeflow/features/forgot_password/logic/cubit/reset_password_cubit.dart';
import 'package:lifeflow/features/forgot_password/presentation/forgot_password_screen.dart';
import 'package:lifeflow/features/home/presentation/widgets/main_navigation.dart';
import 'package:lifeflow/features/login/logic/login_cubit.dart';
import 'package:lifeflow/features/login/presentation/login_screen.dart';
import 'package:lifeflow/features/notifications/data/datasources/notifications_remote_data_source.dart';
import 'package:lifeflow/features/notifications/data/repositories/notifications_repository_impl.dart';
import 'package:lifeflow/features/notifications/logic/notifications_cubit.dart';
import 'package:lifeflow/features/notifications/presentation/notifications_screen.dart';
import 'package:lifeflow/features/on_boarding/on_boarding_screen.dart';
import 'package:lifeflow/features/sign_up/logic/cubit/sign_up_cubit.dart';
import 'package:lifeflow/features/sign_up/sign_up_screen.dart';
import 'package:lifeflow/features/splash/presentation/splash_screen.dart';
import 'package:material_ui/material_ui.dart';

final GoRouter router = GoRouter(
  routes: [
    GoRoute(path: "/", builder: (context, state) => const SplashScreen()),

    GoRoute(
      path: "/onBoardingScreen",
      builder: (context, state) => const OnBoardingScreen(),
    ),
    GoRoute(
      path: "/signUpScreen",
      builder:
          (context, state) => BlocProvider(
            create: (context) => SignUpCubit(),
            child: const SignUpScreen(),
          ),
    ),
    GoRoute(
      path: "/loginScreen",
      builder:
          (context, state) => BlocProvider(
            create: (context) => LoginCubit(),
            child: const LoginScreen(),
          ),
    ),
    GoRoute(
      path: "/forgotPassword",
      builder:
          (context, state) => BlocProvider(
            create: (context) => ResetPasswordCubit(),
            child: const ForgotPasswordScreen(),
          ),
    ),
    GoRoute(
      path: '/homeScreen',
      redirect: (context, state) => '/mainNavigationScreen',
    ),
    // GoRoute(
    //   path: "/homeScreen",
    //   builder: (context, state) => const HomeScreen(),
    // ),
    // GoRoute(
    //   path: "/mainNavigationScreen",
    //   builder: (context, state) => const MainNavigationScreen(),
    // ),
    GoRoute(
      path: '/mainNavigationScreen',

      redirect: (context, state) {
        final user = FirebaseAuth.instance.currentUser;

        if (user == null) {
          return '/loginScreen';
        }

        return null;
      },

      builder: (context, state) {
        final uid = FirebaseAuth.instance.currentUser!.uid;

        return AccountAccessGate(
          uid: uid,

          builder: (context, access) {
            return MainNavigationScreen(
              key: ValueKey(
                '${uid}_${access.role.name}_${access.isVerified}_${access.organizationName}',
              ),
              access: access,
            );
          },
        );
      },
    ),
    GoRoute(
      path: '/bloodRequestDetailsScreen',
      builder:
          (context, state) =>
              BloodRequestDetailsLoader(requestId: state.extra as String),
    ),
    GoRoute(
      path: '/createRequest',
      redirect: (context, state) => '/createRequestScreen',
    ),
    GoRoute(
      path: "/createRequestScreen",

      redirect: (context, state) {
        return FirebaseAuth.instance.currentUser == null
            ? '/loginScreen'
            : null;
      },

      builder: (context, state) {
        return _buildCreateRequest();
      },
    ),
    GoRoute(
      path: "/bloodRequestScreen",
      builder: (context, state) => const BloodRequestScreen(),
    ),

    GoRoute(
      path: '/notificationsScreen',

      builder: (context, state) {
        return BlocProvider(
          create:
              (_) => NotificationsCubit(
                NotificationsRepositoryImpl(
                  NotificationsRemoteDataSource(FirebaseFirestore.instance),
                ),
              )..watchNotifications(),

          child: const NotificationsScreen(),
        );
      },
    ),

    GoRoute(
      path: "/ambulanceScreen",
      builder: (context, state) => AmbulanceScreen(),
    ),
    GoRoute(
      path: "/bloodDonateOrganizationScreen",
      builder: (context, state) => const BloodDonateOrganizationScreen(),
    ),
    GoRoute(path: "/faqScreen", builder: (context, state) => const FaqScreen()),

    GoRoute(
      path: "/compatibilityScreen",
      builder: (context, state) => const CompatibilityScreen(),
    ),
  ],
);

Widget _buildCreateRequest() {
  final user = FirebaseAuth.instance.currentUser;

  if (user == null) {
    return const Scaffold(body: Center(child: Text('Please sign in')));
  }

  return AccountAccessGate(
    uid: user.uid,

    builder: (context, access) {
      if (!access.canCreateRequest) {
        return Scaffold(
          appBar: AppBar(title: const Text('Access denied')),

          body: const Center(child: Text('Verified institutions only')),
        );
      }

      return BlocProvider(
        create: (_) => CreateBloodRequestCubit(),

        child: const CreateRequestScreen(),
      );
    },
  );
}
