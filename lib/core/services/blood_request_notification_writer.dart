import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';

class BloodRequestNotificationWriter {
  BloodRequestNotificationWriter._();

  static final BloodRequestNotificationWriter instance =
      BloodRequestNotificationWriter._();

  final FirebaseFirestore _firestore = FirebaseFirestore.instance;

  final FirebaseAuth _auth = FirebaseAuth.instance;

  Future<String> createBloodRequest(
    Map<String, dynamic> requestData, {
    required String requestId,
  }) async {
    final user = _auth.currentUser;

    if (user == null) {
      throw StateError('User is not authenticated');
    }

    final requestRef = _firestore.collection('requests').doc(requestId);

    final notificationRef = _firestore
        .collection('notifications')
        .doc(requestId);

    final status = requestData['status'];

    final bloodType = requestData['bloodType'];

    final hospitalName = requestData['hospitalName'];

    final numberOfUnits = requestData['numberOfUnits'];

    const validBloodTypes = {'A+', 'A-', 'B+', 'B-', 'AB+', 'AB-', 'O+', 'O-'};

    if (bloodType is! String ||
        !validBloodTypes.contains(bloodType) ||
        hospitalName is! String ||
        hospitalName.trim().isEmpty ||
        numberOfUnits is! int ||
        numberOfUnits <= 0 ||
        status is! String) {
      throw ArgumentError('Invalid blood request data');
    }

    final batch = _firestore.batch();

    batch.set(requestRef, {
      ...requestData,
      'id': requestId,
      'createdBy': user.uid,
    });

    if (status == 'Active') {
      batch.set(notificationRef, {
        'type': 'blood_request_created',

        'title': 'New blood request',

        'body': 'A new blood request is available.',

        'requestId': requestId,

        'bloodType': bloodType,

        'hospitalName': hospitalName,

        'numberOfUnits': numberOfUnits,

        'createdAt': FieldValue.serverTimestamp(),

        'expiresAt': Timestamp.fromDate(
          DateTime.now().add(const Duration(days: 90)),
        ),
      });
    }

    await batch.commit();

    return requestId;
  }
}
