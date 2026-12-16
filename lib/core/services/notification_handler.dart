import 'dart:async';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter/foundation.dart';
import 'package:lifeflow/core/services/firebase_messaging_service.dart';
import 'local_notification_service.dart';

class NotificationHandler {
  NotificationHandler._();

  static final NotificationHandler instance = NotificationHandler._();
  final FirebaseMessagingService _messagingService =
      FirebaseMessagingService.instance;
  final LocalNotificationService _localService =
      LocalNotificationService.instance;

  StreamSubscription<RemoteMessage>? _foregroundSubscription;
  StreamSubscription<RemoteMessage>? _openedSubscription;
  void Function(String requestId)? _onOpenRequest;

  String? _readyUserId;
  String? _pendingRequestId;

  bool _isInitialized = false;

  bool get _isUserReady =>
      _readyUserId != null &&
      FirebaseAuth.instance.currentUser?.uid == _readyUserId;

  Future<void> initialize({
    required void Function(String requestId) onOpenRequest,
  }) async {
    if (kIsWeb || defaultTargetPlatform != TargetPlatform.android) {
      return;
    }
    if (_isInitialized) return;

    _onOpenRequest = onOpenRequest;
    await _localService.initialize(onNotificationTap: _handleNotificationTap);

    _foregroundSubscription = _messagingService.foregroundMessages.listen(
      _handleForegroundMessage,
    );
    _openedSubscription = _messagingService.openedMessages.listen(
      _handleRemoteNotificationTap,
    );

    final initialMessage = await _messagingService.getInitialMessage();

    if (initialMessage != null) {
      _handleRemoteNotificationTap(initialMessage);
    }
    final localRequestId = await _localService.getInitialRequestId();

    if (localRequestId != null) {
      _handleNotificationTap(localRequestId);
    }

    _isInitialized = true;

    debugPrint('Notification Handler Initialized');
  }

  bool _isValidMessage(RemoteMessage message) {
    final requestId = message.data['requestId'];

    return message.data['type'] == 'blood_request_created' &&
        requestId is String &&
        requestId.trim().isNotEmpty &&
        !requestId.contains('/');
  }

  Future<void> _handleForegroundMessage(RemoteMessage message) async {
    if (kDebugMode) {
      debugPrint('========== FCM RECEIVED ==========');

      debugPrint('Custom Data: ${message.data}');

      debugPrint('User Ready: $_isUserReady');

      debugPrint('Valid Message: ${_isValidMessage(message)}');
    }

    if (!_isUserReady) return;

    if (!_isValidMessage(message)) return;

    try {
      await _localService.showNotification(message);

      debugPrint('Foreground Notification Displayed');
    } catch (error) {
      debugPrint('Notification Error: $error');
    }
  }

  void _handleRemoteNotificationTap(RemoteMessage message) {
    if (!_isValidMessage(message)) return;

    final requestId = message.data['requestId'] as String;

    _handleNotificationTap(requestId);
  }

  void _handleNotificationTap(String requestId) {
    if (requestId.trim().isEmpty || requestId.contains('/')) {
      return;
    }
    if (!_isUserReady) {
      _pendingRequestId = requestId;
      return;
    }
    unawaited(_openRequest(requestId));
  }

  Future<void> _openRequest(String requestId) async {
    final userId = _readyUserId;

    if (!_isUserReady || userId == null) return;

    try {
      final firestore = FirebaseFirestore.instance;

      final notification =
          await firestore.collection('notifications').doc(requestId).get();

      if (!_isUserReady || _readyUserId != userId) {
        return;
      }

      if (notification.exists) {
        await firestore
            .collection('users')
            .doc(userId)
            .collection('notification_reads')
            .doc(requestId)
            .set({'readAt': FieldValue.serverTimestamp()});
      }
    } catch (error) {
      debugPrint('Mark Notification Error: $error');
    }

    if (!_isUserReady || _readyUserId != userId) {
      return;
    }

    _onOpenRequest?.call(requestId);
  }

  void markSessionReady({required String role}) {
    if (role != 'user') {
      clearSession();
      return;
    }

    _readyUserId = FirebaseAuth.instance.currentUser?.uid;

    if (!_isUserReady) return;

    debugPrint('Notification Session Ready');

    final requestId = _pendingRequestId;

    _pendingRequestId = null;

    if (requestId != null) {
      unawaited(_openRequest(requestId));
    }
  }

  void clearSession() {
    _readyUserId = null;

    _pendingRequestId = null;
  }

  Future<void> dispose() async {
    await _foregroundSubscription?.cancel();

    await _openedSubscription?.cancel();

    _foregroundSubscription = null;

    _openedSubscription = null;

    _isInitialized = false;

    clearSession();
  }
}
