import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:lifeflow/features/search/data/search_repository.dart';

class SearchRepositoryImpl implements SearchRepository {
  final FirebaseFirestore firestore;

  SearchRepositoryImpl(this.firestore);

  @override
  Future<List<Map<String, dynamic>>> searchByBloodType(String bloodType) async {
    final snapshot =
        await firestore
            .collection('requests')
            .where('bloodType', isEqualTo: bloodType)
            .get();

    return snapshot.docs.map((doc) {
      return {...doc.data(), 'id': doc.id};
    }).toList();
  }
}
