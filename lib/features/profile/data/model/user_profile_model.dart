import 'package:cloud_firestore/cloud_firestore.dart';

class UserProfileModel {
  final String uid;
  final String name;
  final String email;
  final String bloodType;
  final String phone;
  final String address;
  final DateTime? dateOfBirth;
  final String? photoUrl;
  final List<DonationHistoryModel> donationHistory;

  const UserProfileModel({
    required this.uid,
    required this.name,
    required this.email,
    required this.bloodType,
    required this.phone,
    required this.address,
    required this.dateOfBirth,
    required this.photoUrl,
    required this.donationHistory,
  });

  factory UserProfileModel.fromMap(Map<String, dynamic> map, String uid) {
    final history = map['donationHistory'] as List? ?? [];

    return UserProfileModel(
      uid: uid,
      name:
          (map['name'] ?? map['frist_name'] ?? map['first_name'] ?? '')
              .toString(),
      email: (map['email'] ?? '').toString(),
      bloodType: (map['bloodType'] ?? '').toString(),
      phone: (map['phone'] ?? '').toString(),
      address: (map['address'] ?? '').toString(),
      dateOfBirth: _parseDate(map['dateOfBirth']),
      photoUrl: map['photoUrl']?.toString(),
      donationHistory:
          history
              .whereType<Map>()
              .map(
                (item) => DonationHistoryModel.fromMap(
                  Map<String, dynamic>.from(item),
                ),
              )
              .toList(),
    );
  }

  static DateTime? _parseDate(dynamic value) {
    if (value == null) return null;

    if (value is Timestamp) {
      return value.toDate();
    }

    if (value is DateTime) {
      return value;
    }

    if (value is String && value.isNotEmpty) {
      return DateTime.tryParse(value);
    }

    return null;
  }
}

class DonationHistoryModel {
  final String date;
  final String bloodType;
  final String hospitalName;
  final String status;
  final int numberOfUnits;

  const DonationHistoryModel({
    required this.date,
    required this.bloodType,
    required this.hospitalName,
    required this.status,
    required this.numberOfUnits,
  });

  factory DonationHistoryModel.fromMap(Map<String, dynamic> map) {
    return DonationHistoryModel(
      date: map['date']?.toString() ?? '',
      bloodType: map['bloodType']?.toString() ?? '',
      hospitalName: map['hospitalName']?.toString() ?? '',
      status: map['status']?.toString() ?? '',
      numberOfUnits: (map['numberOfUnits'] as num?)?.toInt() ?? 0,
    );
  }
}
