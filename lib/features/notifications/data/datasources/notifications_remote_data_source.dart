import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:lifeflow/features/notifications/data/model/notifications_model.dart';

class NotificationsRemoteDataSource {
  final FirebaseFirestore _firestore;
  NotificationsRemoteDataSource(this._firestore);

  CollectionReference<Map<String, dynamic>> get _notifications =>
      _firestore.collection('notifications');

  Stream<List<NotificationModel>> watchNotifications() {
    return _notifications
        .orderBy('createdAt', descending: true)
        .limit(50)
        .snapshots()
        .map((snapshot) {
          return snapshot.docs
              .map(NotificationModel.fromFirestore)
              .toList(growable: false);
        });
  }
}
