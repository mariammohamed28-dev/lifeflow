// import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/foundation.dart';
import 'package:lifeflow/features/blood_request/presentation/data/blood_request_repo.dart';
import 'package:lifeflow/features/create_request/data/create_request_model.dart';

class BloodRequestRepoImpl implements BloodRequestRepo {
  final FirebaseFirestore firestore;

  BloodRequestRepoImpl(this.firestore);

  @override
  Future<List<BloodRequestModel>> getBloodRequests() async {
    final snapshot = await firestore.collection('requests').get();

    final List<BloodRequestModel> requests = [];

    for (final doc in snapshot.docs) {
      try {
        final request = BloodRequestModel.fromJson(doc.data(), doc.id);

        requests.add(request);

        if (kDebugMode) {
          debugPrint('Valid Request: ${doc.id}');
        }
      } on FormatException catch (error) {
        if (kDebugMode) {
          debugPrint('Invalid Request: ${doc.id}');
          debugPrint('Error: ${error.message}');

          doc.data().forEach((key, value) {
            debugPrint('$key: ${value.runtimeType}');
          });
        } else {
          rethrow;
        }
      }
    }

    return requests;
  }
}
