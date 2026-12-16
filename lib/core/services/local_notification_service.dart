import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';

class LocalNotificationService {
  LocalNotificationService._();

  static final LocalNotificationService instance = LocalNotificationService._();

  final FlutterLocalNotificationsPlugin _plugin =
      FlutterLocalNotificationsPlugin();

  static const String channelId = 'blood_requests';

  static const String channelName = 'Blood Requests';

  static const String channelDescription =
      'Notifications for new blood requests';
  bool _isInitialized = false;
  Future<void> initialize({
    required void Function(String requestId) onNotificationTap,
  }) async {
    if (kIsWeb || defaultTargetPlatform != TargetPlatform.android) {
      return;
    }

    if (_isInitialized) return;
    const androidSettings = AndroidInitializationSettings('ic_notification');

    const initializationSettings = InitializationSettings(
      android: androidSettings,
    );
    await _plugin.initialize(
      settings: initializationSettings,

      onDidReceiveNotificationResponse: (response) {
        final requestId = response.payload;

        if (requestId == null || requestId.trim().isEmpty) {
          return;
        }

        onNotificationTap(requestId);
      },
    );

    const channel = AndroidNotificationChannel(
      channelId,
      channelName,

      description: channelDescription,

      importance: Importance.high,

      playSound: true,

      enableVibration: true,
    );
    await _plugin
        .resolvePlatformSpecificImplementation<
          AndroidFlutterLocalNotificationsPlugin
        >()
        ?.createNotificationChannel(channel);

    _isInitialized = true;

    debugPrint('Local Notifications Initialized');
  }

  // Notification Channel
  NotificationDetails get _notificationDetails {
    return const NotificationDetails(
      android: AndroidNotificationDetails(
        channelId,
        channelName,

        channelDescription: channelDescription,

        importance: Importance.high,

        priority: Priority.high,

        playSound: true,

        enableVibration: true,

        icon: 'ic_notification',
      ),
    );
  }

  Future<void> showNotification(RemoteMessage message) async {
    if (!_isInitialized) return;

    final requestId = message.data['requestId'];

    if (requestId is! String || requestId.trim().isEmpty) {
      return;
    }

    await _plugin.show(
      id: requestId.hashCode & 0x7FFFFFFF,

      title: message.notification?.title ?? 'New blood request',

      body: message.notification?.body ?? 'A new blood request is available.',

      notificationDetails: _notificationDetails,

      payload: requestId,
    );
  }

  Future<String?> getInitialRequestId() async {
    if (!_isInitialized) return null;

    final details = await _plugin.getNotificationAppLaunchDetails();

    if (details?.didNotificationLaunchApp != true) {
      return null;
    }

    return details?.notificationResponse?.payload;
  }

  Future<void> cancelAll() async {
    if (!_isInitialized) return;

    await _plugin.cancelAll();
  }

  Future<void> showTestNotification() async {
    if (!_isInitialized || !kDebugMode) return;

    await _plugin.show(
      id: 100,

      title: 'LifeFlow Test',

      body: 'Local notification is working.',

      notificationDetails: _notificationDetails,
    );
  }
}
