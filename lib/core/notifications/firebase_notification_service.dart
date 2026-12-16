// ignore_for_file: unused_element

import 'dart:async';

import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter/widgets.dart';

class FirebaseNotificationService {
  FirebaseNotificationService({FirebaseMessaging? messaging})
    : _messaging = messaging ?? FirebaseMessaging.instance;
  final FirebaseMessaging _messaging;
  StreamSubscription<RemoteMessage>? _openedSubscription;

  StreamSubscription<RemoteMessage>? _foregroundSubscription;
  Future<AuthorizationStatus> requestPermission() async {
    final settings = await _messaging.requestPermission(
      alert: true,
      badge: true,
      sound: true,
    );
    return settings.authorizationStatus;
  }

  Future<void> subscribeToAllUsers() async {
    await _messaging.subscribeToTopic('all_users');
  }

  Future<void> unsubscribeFromAllUsers() async {
    await _messaging.unsubscribeFromTopic('all_users');
  }

  Future<void> initialize({
    required void Function(RemoteMessage message) onNotificationOpened,
  }) async {
    await _messaging.setForegroundNotificationPresentationOptions(
      alert: true,
      badge: true,
      sound: true,
    );

    _openedSubscription = FirebaseMessaging.onMessageOpenedApp.listen(
      onNotificationOpened,
    );
    final initialMessage = await _messaging.getInitialMessage();

    if (initialMessage != null) {
      onNotificationOpened(initialMessage);
    }

    _foregroundSubscription = FirebaseMessaging.onMessage.listen((message) {
      debugPrint('Foreground message: ${message.messageId}');
    });
  }

  Future<void> dispose() async {
    await _openedSubscription?.cancel();

    await _foregroundSubscription?.cancel();

    _openedSubscription = null;

    _foregroundSubscription = null;
  }
}

@pragma('vm:entry-point')
Future<void> firebaseMessagingBackgroundHandler(RemoteMessage message) async {
  debugPrint('Background message received: ${message.messageId}');
}
