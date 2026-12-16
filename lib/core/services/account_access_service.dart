import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:lifeflow/core/models/account_access.dart';

class AccountAccessService {
  final FirebaseFirestore firestore;

  AccountAccessService({required this.firestore});

  Stream<AccountAccess?> watchAccess(String uid) {
    return firestore
        .collection('account_access')
        .doc(uid)
        .snapshots(includeMetadataChanges: true)
        .map((snapshot) {
          if (snapshot.metadata.isFromCache ||
              snapshot.metadata.hasPendingWrites) {
            return null;
          }

          final data = snapshot.data();

          if (data == null) {
            return const AccountAccess();
          }

          return AccountAccess.fromJson(data);
        });
  }
}
