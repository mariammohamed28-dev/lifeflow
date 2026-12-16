import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:lifeflow/features/create_request/data/create_request_model.dart';
import 'package:lifeflow/features/home/data/home_repo.dart';

class HomeRepoImpl implements HomeRepo {
  final FirebaseFirestore firestore;

  HomeRepoImpl(this.firestore);
  @override
  Future<List<BloodRequestModel>> getBloodRequests({String? createdBy}) async {
    final collection = firestore.collection('requests');
    final query =
        createdBy == null
            ? collection.where('status', isEqualTo: 'Active')
            : collection.where('createdBy', isEqualTo: createdBy);
    final snapshot = await query
        .orderBy('timestamp', descending: true)
        .get(const GetOptions(source: Source.server));
    return snapshot.docs
        .map((doc) => BloodRequestModel.fromJson(doc.data(), doc.id))
        .toList();
  }
}
