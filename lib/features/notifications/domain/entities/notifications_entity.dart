class NotificationEntity {
  final String id;
  final String title;
  final String body;
  final String requestId;
  final String? bloodType;
  final String? hospitalName;
  final int? numberOfUnits;
  final DateTime? createdAt;
  final DateTime? expiresAt;

  const NotificationEntity({
    required this.id,
    required this.title,
    required this.body,
    required this.requestId,
    this.bloodType,
    this.hospitalName,
    this.numberOfUnits,
    this.createdAt,
    this.expiresAt,
  });
}
