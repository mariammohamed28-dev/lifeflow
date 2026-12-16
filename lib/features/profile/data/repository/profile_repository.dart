import 'dart:async';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/foundation.dart';
import 'package:lifeflow/core/services/firebase_messaging_service.dart';
import 'package:lifeflow/core/services/local_notification_service.dart';
import 'package:lifeflow/core/services/notification_handler.dart';
import 'package:lifeflow/features/profile/data/model/user_profile_model.dart';
import 'package:rxdart/rxdart.dart';

class ProfileRepository {
  final FirebaseFirestore firestore;
  final FirebaseAuth firebaseAuth;

  ProfileRepository({FirebaseFirestore? firestore, FirebaseAuth? firebaseAuth})
    : firestore = firestore ?? FirebaseFirestore.instance,
      firebaseAuth = firebaseAuth ?? FirebaseAuth.instance;

  Stream<UserProfileModel> watchUserProfile() {
    final user = firebaseAuth.currentUser;

    if (user == null) {
      throw Exception('No authenticated user found.');
    }
    final userRef = firestore.collection('users').doc(user.uid);

    final privateProfileRef = userRef.collection('private').doc('profile');

    return Rx.combineLatest2<
      DocumentSnapshot<Map<String, dynamic>>,
      DocumentSnapshot<Map<String, dynamic>>,
      UserProfileModel
    >(userRef.snapshots(), privateProfileRef.snapshots(), (
      mainSnapshot,
      privateSnapshot,
    ) {
      final mainData = mainSnapshot.data();

      final privateData = privateSnapshot.data();

      if (mainData == null) {
        throw Exception('User profile not found.');
      }

      final Map<String, dynamic> profileData = {
        ...mainData,

        if (privateData != null) ...{
          'bloodType': privateData['bloodType'] ?? mainData['bloodType'],

          'address': privateData['address'] ?? mainData['address'],

          'dateOfBirth': privateData['birthDate'] ?? mainData['dateOfBirth'],
        },
      };

      return UserProfileModel.fromMap(profileData, mainSnapshot.id);
    });
  }

  Future<void> logout() async {
    NotificationHandler.instance.clearSession();
    try {
      await FirebaseMessagingService.instance.unsubscribeUser();
    } catch (error) {
      debugPrint('Unsubscribe Error: $error');
    }
    try {
      await LocalNotificationService.instance.cancelAll();
    } catch (error) {
      debugPrint('Cancel Notifications Error: $error');
    }

    await firebaseAuth.signOut();
  }
}
