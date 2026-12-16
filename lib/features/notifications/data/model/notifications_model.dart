import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:lifeflow/features/notifications/domain/entities/notifications_entity.dart';

class NotificationModel extends NotificationEntity {
  const NotificationModel({
    required super.id,
    required super.title,
    required super.body,
    required super.requestId,
    super.bloodType,
    super.hospitalName,
    super.numberOfUnits,
    super.createdAt,
    super.expiresAt,
  });
  factory NotificationModel.fromFirestore(
    DocumentSnapshot<Map<String, dynamic>> document,
  ) {
    final data = document.data() ?? <String, dynamic>{};
    return NotificationModel(
      id: document.id,
      title: data['title'] as String? ?? 'LifeFlow Notification',
      body: data['body'] as String? ?? '',
      requestId: data['requestId'] as String? ?? document.id,
      bloodType: data['bloodType'] as String?,

      hospitalName: data['hospitalName'] as String?,

      numberOfUnits: (data['numberOfUnits'] as num?)?.toInt(),

      createdAt: _parseDate(data['createdAt']),

      expiresAt: _parseDate(data['expiresAt']),
    );
  }

  static DateTime? _parseDate(Object? value) {
    if (value is Timestamp) {
      return value.toDate();
    }

    if (value is DateTime) {
      return value;
    }

    return null;
  }
}
