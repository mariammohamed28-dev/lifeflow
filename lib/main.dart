import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:lifeflow/core/logic/theme_cubit.dart';
import 'package:lifeflow/core/routing/app_router.dart';
import 'package:lifeflow/core/services/notification_handler.dart';
import 'package:material_ui/material_ui.dart';
import 'package:flutter/services.dart';
import 'package:lifeflow/core/database/cache/cache_helper.dart';
import 'package:lifeflow/core/services/service_locator.dart';
import 'package:lifeflow/core/widgets/startup_error_app.dart';
import 'package:lifeflow/firebase_options.dart';
import 'package:lifeflow/lifeflow.dart';

const bool useFirebaseEmulators =
    kDebugMode &&
    bool.fromEnvironment('USE_FIREBASE_EMULATORS', defaultValue: false);

@pragma('vm:entry-point')
Future<void> firebaseMessagingBackgroundHandler(RemoteMessage message) async {
  try {
    await Firebase.initializeApp(
      options: DefaultFirebaseOptions.currentPlatform,
    );
    if (kDebugMode) {
      debugPrint('Background notification received.');
    }
  } catch (error, stackTrace) {
    debugPrint('Background Firebase Initialization Failed: $error');

    debugPrintStack(stackTrace: stackTrace);
  }
}

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();

  String failedStep = '';

  Object? startupError;

  try {
    await SystemChrome.setEnabledSystemUIMode(SystemUiMode.immersiveSticky);
  } catch (error, stackTrace) {
    debugPrint('System UI Configuration Failed: $error');

    debugPrintStack(stackTrace: stackTrace);
  }

  try {
    failedStep = 'Firebase Initialization';

    await Firebase.initializeApp(
      options: DefaultFirebaseOptions.currentPlatform,
    );

    if (useFirebaseEmulators) {
      failedStep = 'Firebase Emulator Initialization';

      await FirebaseAuth.instance.useAuthEmulator(
        '127.0.0.1',
        9099,
        automaticHostMapping: false,
      );

      FirebaseFirestore.instance.settings = const Settings(
        persistenceEnabled: false,
      );

      FirebaseFirestore.instance.useFirestoreEmulator(
        '127.0.0.1',
        8080,
        automaticHostMapping: false,
      );

      debugPrint('Firebase Mode: EMULATOR');
    } else {
      debugPrint('Firebase Mode: PRODUCTION');
    }

    failedStep = 'Service Locator Initialization';

    setupServiceLocator();

    failedStep = 'Local Cache Initialization';

    await getIt<CacheHelper>().init();
  } catch (error, stackTrace) {
    startupError = error;

    debugPrint('$failedStep Failed: $error');

    debugPrintStack(stackTrace: stackTrace);
  }

  if (startupError != null) {
    runApp(StartupErrorApp(failedStep: failedStep));

    return;
  }

  if (!useFirebaseEmulators) {
    FirebaseMessaging.onBackgroundMessage(firebaseMessagingBackgroundHandler);

    try {
      await NotificationHandler.instance.initialize(
        onOpenRequest: (requestId) {
          router.push('/bloodRequestDetailsScreen', extra: requestId);
        },
      );
    } catch (error, stackTrace) {
      debugPrint('Notification Handler Failed: $error');

      debugPrintStack(stackTrace: stackTrace);
    }
  }

  runApp(
    BlocProvider<ThemeCubit>(
      create: (_) => ThemeCubit(),
      child: const Lifeflow(),
    ),
  );
}
