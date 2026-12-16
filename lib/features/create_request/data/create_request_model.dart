import 'package:cloud_firestore/cloud_firestore.dart';

class BloodRequestModel {
  final String hospitalName;
  final int numberOfUnits;
  final String bloodType;
  final String location;
  final String date;
  final String notes;
  final String id;
  final String status;
  final String urgency;
  final String institutionType;
  final String contactPhone;
  final String createdBy;
  final Timestamp? neededBy;
  final Timestamp? timestamp;
  final Timestamp? updatedAt;
  const BloodRequestModel({
    required this.id,
    required this.numberOfUnits,
    required this.hospitalName,
    required this.bloodType,
    required this.location,
    required this.date,
    required this.notes,
    required this.status,
    this.urgency = 'normal',
    this.institutionType = '',
    this.contactPhone = '',
    this.createdBy = '',
    this.neededBy,
    this.timestamp,
    this.updatedAt,
  });
  factory BloodRequestModel.fromJson(Map<String, dynamic> json, String docId) {
    String readString(String key) {
      final value = json[key];
      if (value is String) {
        return value;
      }
      throw FormatException('Invalid or Missing String Field: $key');
    }

    String readOptionalString(String key, {String defaultValue = ''}) {
      final value = json[key];

      if (value is String) {
        return value;
      }

      return defaultValue;
    }

    int readInt(String key) {
      final value = json[key];

      if (value is int) {
        return value;
      }

      if (value is num && value.isFinite && value == value.toInt()) {
        return value.toInt();
      }

      if (value is String) {
        final parsedValue = int.tryParse(value);

        if (parsedValue != null) {
          return parsedValue;
        }
      }
      throw FormatException('Invalid or missing integer field: $key');
    }

    Timestamp? readTimestamp(String key) {
      final value = json[key];

      if (value is Timestamp) {
        return value;
      }

      return null;
    }

    return BloodRequestModel(
      id: docId,
      hospitalName: readString('hospitalName'),
      bloodType: readString('bloodType'),
      location: readString('location'),
      date: readString('date'),
      notes: readString('notes'),
      numberOfUnits: readInt('numberOfUnits'),
      status: readString('status'),
      urgency: readOptionalString('urgency', defaultValue: 'normal'),
      institutionType: readOptionalString('institutionType'),
      contactPhone: readOptionalString('contactPhone'),
      createdBy: readOptionalString('createdBy'),
      neededBy: readTimestamp('neededBy'),
      timestamp: readTimestamp('timestamp'),
      updatedAt: readTimestamp('updatedAt'),
    );
  }
  Map<String, dynamic> toMap() {
    return {
      'hospitalName': hospitalName,
      'numberOfUnits': numberOfUnits,
      'bloodType': bloodType,
      'location': location,
      'date': date,
      'notes': notes,
      'status': status,
      'urgency': urgency,
      'institutionType': institutionType,
      'contactPhone': contactPhone,
      'createdBy': createdBy,
      'neededBy': neededBy,
      "timestamp": FieldValue.serverTimestamp(),
      'updatedAt': FieldValue.serverTimestamp(),
    };
  }
}
