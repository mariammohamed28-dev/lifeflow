import 'dart:async';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter/foundation.dart';

class FirebaseMessagingService {
  FirebaseMessagingService._();

  static final FirebaseMessagingService instance = FirebaseMessagingService._();

  final FirebaseMessaging _messaging = FirebaseMessaging.instance;

  static const String _usersTopic = 'all_users';

  Future<bool> requestPermission() async {
    final settings = await _messaging.requestPermission(
      alert: true,
      badge: true,
      sound: true,
    );

    return settings.authorizationStatus == AuthorizationStatus.authorized ||
        settings.authorizationStatus == AuthorizationStatus.provisional;
  }

  Future<void> subscribeUser() async {
    if (kIsWeb || defaultTargetPlatform != TargetPlatform.android) {
      return;
    }
    final isAllowed = await requestPermission();

    if (!isAllowed) {
      await unsubscribeUser();
      return;
    }

    await _messaging.subscribeToTopic(_usersTopic);

    debugPrint('Subscribed to all_users');
  }

  Future<void> unsubscribeUser() async {
    if (kIsWeb || defaultTargetPlatform != TargetPlatform.android) {
      return;
    }

    await _messaging.unsubscribeFromTopic(_usersTopic);

    debugPrint('Unsubscribed from all_users');
  }

  Stream<RemoteMessage> get foregroundMessages => FirebaseMessaging.onMessage;

  Stream<RemoteMessage> get openedMessages =>
      FirebaseMessaging.onMessageOpenedApp;

  Future<RemoteMessage?> getInitialMessage() {
    return _messaging.getInitialMessage();
  }

  Future<void> printInstallationId() async {
    if (!kDebugMode) return;

    if (kIsWeb || defaultTargetPlatform != TargetPlatform.android) {
      return;
    }

    StreamSubscription<String>? subscription;

    try {
      final isAllowed = await requestPermission();

      if (!isAllowed) return;
      final completer = Completer<String>();
      subscription = _messaging.onRegistered.listen(
        (installationId) {
          if (!completer.isCompleted) {
            completer.complete(installationId);
          }
        },
        onError: (Object error, StackTrace stackTrace) {
          if (!completer.isCompleted) {
            completer.completeError(error, stackTrace);
          }
        },
      );
      final installationId = await Future.wait<Object?>([
            completer.future,

            _messaging.register().then<Object?>((_) => null),
          ], eagerError: true)
          .timeout(const Duration(seconds: 30))
          .then((results) => results.first as String);

      debugPrint('========== INSTALLATION ID ==========');

      debugPrint(installationId);

      debugPrint('=====================================');
    } catch (error) {
      debugPrint('FCM Registration Error: $error');
    } finally {
      await subscription?.cancel();
    }
  }
}
