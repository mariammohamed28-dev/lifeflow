import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/foundation.dart';
import 'package:material_ui/material_ui.dart';
import 'package:lifeflow/core/functions/custom_toast.dart';
import 'package:lifeflow/core/helpers/extensions.dart';

void checkstatechanges(BuildContext context) {
  FirebaseAuth.instance.authStateChanges().listen((User? user) {
    if (user == null) {
      showToast('User is currently signed out!');
      if (kDebugMode) {
        // ignore: use_build_context_synchronously
        customReplacementNavigate(context, "/loginScreen");
      }
    } else {
      showToast('User is signed in!');
      if (kDebugMode) {
        // ignore: use_build_context_synchronously
        customReplacementNavigate(context, "/homeScreen");
      }
    }
  });
}
