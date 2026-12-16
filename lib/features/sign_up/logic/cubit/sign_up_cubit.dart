import 'dart:typed_data';

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:firebase_storage/firebase_storage.dart';
import 'package:image_picker/image_picker.dart';
import 'package:material_ui/material_ui.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:lifeflow/features/sign_up/logic/cubit/sign_up_state.dart';

class SignUpCubit extends Cubit<SignUpState> {
  SignUpCubit() : super(const SignUpInitial());

  final TextEditingController nameController = TextEditingController();
  final TextEditingController emailController = TextEditingController();
  final TextEditingController genderController = TextEditingController();
  final TextEditingController phoneController = TextEditingController();
  final TextEditingController passwordController = TextEditingController();
  final TextEditingController passwordConfirmationController =
      TextEditingController();
  final TextEditingController birthDateController = TextEditingController();
  final TextEditingController addressController = TextEditingController();

  final GlobalKey<FormState> signupFormKey = GlobalKey<FormState>();
  static const bool enablePhotoUpload = false;
  bool termsAndConditionsCheckBoxValue = false;

  DateTime? birthDate;

  String? bloodType;

  Uint8List? photoBytes;

  String? _photoContentType;

  bool _isPickingPhoto = false;

  final ImagePicker _imagePicker = ImagePicker();

  static const int maxPhotoBytes = 5 * 1024 * 1024;

  static const List<String> bloodTypes = [
    'A+',
    'A-',
    'B+',
    'B-',
    'AB+',
    'AB-',
    'O+',
    'O-',
    'Unknown',
  ];

  bool get isLoading => state is SignupLoadingState;

  bool get isPickingPhoto => _isPickingPhoto;

  bool get isBusy => isLoading || isPickingPhoto;

  // Sign Up
  Future<void> signUpWithEmailAndPassword() async {
    if (isClosed || isBusy) return;

    if (!termsAndConditionsCheckBoxValue) {
      emit(
        const SignupFailureState(
          errMessage: 'Please accept the Terms and Conditions.',
        ),
      );
      return;
    }

    if (!(signupFormKey.currentState?.validate() ?? false)) {
      return;
    }

    final selectedBirthDate = birthDate;

    final selectedBloodType = bloodType;

    final today = DateUtils.dateOnly(DateTime.now());

    if (selectedBirthDate == null ||
        selectedBirthDate.isAfter(today) ||
        selectedBirthDate.isBefore(DateTime(1900)) ||
        calculateAge(selectedBirthDate) <= 0) {
      emit(
        const SignupFailureState(
          errMessage: 'Please select a valid date of birth.',
        ),
      );
      return;
    }

    if (selectedBloodType == null || !bloodTypes.contains(selectedBloodType)) {
      emit(
        const SignupFailureState(
          errMessage: 'Please select a valid blood type.',
        ),
      );
      return;
    }

    final email = emailController.text.trim();

    final password = passwordController.text;

    final mainData = <String, dynamic>{
      'email': email,
      'frist_name': nameController.text.trim(),
      'phone': phoneController.text.trim(),
      'age': calculateAge(selectedBirthDate).toString(),
      'gender': genderController.text.trim(),
      'role': 'donor',
      'createdAt': FieldValue.serverTimestamp(),
    };

    final privateData = <String, dynamic>{
      'birthDate': birthDateController.text,
      'address': addressController.text.trim(),
      'bloodType': selectedBloodType,
      'photoPath': null,
    };

    final selectedPhoto = photoBytes;

    final contentType = _photoContentType;

    emit(const SignupLoadingState());

    User? user;

    bool profileSaved = false;

    try {
      final UserCredential userCredential = await FirebaseAuth.instance
          .createUserWithEmailAndPassword(email: email, password: password);

      user = userCredential.user;

      if (user == null) {
        throw StateError('Unable to create user account.');
      }

      await addUserProfile(
        user: user,
        mainData: mainData,
        privateData: privateData,
      );

      profileSaved = true;

      bool photoUploadFailed = false;

      if (enablePhotoUpload && selectedPhoto != null && contentType != null) {
        try {
          await uploadProfilePhoto(
            uid: user.uid,
            bytes: selectedPhoto,
            contentType: contentType,
          );
        } catch (_) {
          photoUploadFailed = true;
        }
      }

      bool verificationSent = false;

      try {
        await verifyEmail(user);

        verificationSent = true;
      } catch (_) {
        verificationSent = false;
      }

      await FirebaseAuth.instance.signOut();

      String message = 'Account created successfully.';

      if (verificationSent) {
        message += ' Please verify your email.';
      } else {
        message +=
            ' Verification email could not be sent.'
            ' Please contact support or resend it from Login if available.';
      }

      if (photoUploadFailed) {
        message += ' Profile photo could not be saved.';
      }

      if (!isClosed) {
        emit(SignupSuccessState(message: message));
      }
    } catch (e) {
      if (user != null && !profileSaved) {
        bool accountDeleted = false;

        if (e is FirebaseException && e.code == 'permission-denied') {
          try {
            await user.delete();

            accountDeleted = true;
          } catch (_) {
            debugPrint('Account cleanup failed.');
          }
        }

        await _safeSignOut();

        _emitFailure(
          accountDeleted
              ? 'Unable to save profile. Please try again.'
              : 'Account setup was interrupted. '
                  'Please contact support before retrying.',
        );

        return;
      }

      if (profileSaved) {
        await _safeSignOut();

        _emitFailure(
          'Account was created, but sign out could not be confirmed. '
          'Please return to Login.',
        );

        return;
      }

      if (e is FirebaseAuthException) {
        _signUpHandleExpection(e);
      } else if (e is FirebaseException) {
        _emitFailure('Unable to complete registration (${e.code}).');
      } else {
        _emitFailure('Something went wrong. Please try again.');
      }
    }
  }

  // Handle Firebase Auth Exceptions
  void _signUpHandleExpection(FirebaseAuthException e) {
    if (e.code == 'weak-password') {
      _emitFailure('The password provided is too weak.');
    } else if (e.code == 'email-already-in-use') {
      _emitFailure('The account already exists for that email.');
    } else if (e.code == 'invalid-email') {
      _emitFailure('The email is invalid.');
    } else if (e.code == 'network-request-failed') {
      _emitFailure('Please check your internet connection.');
    } else if (e.code == 'too-many-requests') {
      _emitFailure('Too many attempts. Please try again later.');
    } else if (e.code == 'operation-not-allowed') {
      _emitFailure('Email and password registration is disabled.');
    } else {
      _emitFailure('Unable to create account (${e.code}).');
    }
  }

  // Emit Failure State
  void _emitFailure(String message) {
    if (isClosed) return;

    emit(SignupFailureState(errMessage: message));
  }

  // Verify Email
  Future<void> verifyEmail(User user) async {
    await user.sendEmailVerification();
  }

  // Safe Sign Out
  Future<void> _safeSignOut() async {
    try {
      await FirebaseAuth.instance.signOut();
    } catch (_) {
      debugPrint('Sign out could not be confirmed.');
    }
  }

  // Add User Profile
  Future<void> addUserProfile({
    required User user,
    required Map<String, dynamic> mainData,
    required Map<String, dynamic> privateData,
  }) async {
    final firestore = FirebaseFirestore.instance;

    final userRef = firestore.collection('users').doc(user.uid);

    final privateRef = userRef.collection('private').doc('profile');

    final batch = firestore.batch();

    batch.set(userRef, {...mainData, 'uid': user.uid});

    batch.set(privateRef, privateData);

    await batch.commit();
  }

  // Upload Profile Photo
  Future<void> uploadProfilePhoto({
    required String uid,
    required Uint8List bytes,
    required String contentType,
  }) async {
    final photoRef = FirebaseStorage.instance.ref('profile_photos/$uid/avatar');

    await photoRef.putData(bytes, SettableMetadata(contentType: contentType));

    await FirebaseFirestore.instance
        .collection('users')
        .doc(uid)
        .collection('private')
        .doc('profile')
        .update({'photoPath': photoRef.fullPath});
  }

  // Update Terms And Conditions
  void updateTermsAndConditionCheckBox({required bool newValue}) {
    if (isClosed || isBusy) return;

    termsAndConditionsCheckBoxValue = newValue;

    emit(TermsAndConditionUpdateState(newValue));
  }

  // Set Birth Date
  void setBirthDate(DateTime value) {
    if (isClosed || isBusy) return;

    birthDate = DateUtils.dateOnly(value);

    birthDateController.text =
        '${value.year.toString().padLeft(4, '0')}-'
        '${value.month.toString().padLeft(2, '0')}-'
        '${value.day.toString().padLeft(2, '0')}';
  }

  // Calculate Age
  int calculateAge(DateTime date) {
    final today = DateTime.now();

    int age = today.year - date.year;

    if (today.month < date.month ||
        (today.month == date.month && today.day < date.day)) {
      age--;
    }

    return age;
  }

  // Set Blood Type
  void setBloodType(String? value) {
    if (isClosed || isBusy) return;

    bloodType = bloodTypes.contains(value) ? value : null;
  }

  // Emit Photo State
  void _emitPhotoState() {
    if (isClosed) return;

    emit(
      SignupPhotoUpdatedState(
        photoBytes: photoBytes,
        isPicking: _isPickingPhoto,
      ),
    );
  }

  // Pick Profile Photo
  Future<void> pickProfilePhoto() async {
    if (isClosed || isBusy) return;

    _isPickingPhoto = true;

    _emitPhotoState();

    String? errorMessage;

    try {
      final XFile? image = await _imagePicker.pickImage(
        source: ImageSource.gallery,
        imageQuality: 80,
        maxWidth: 1024,
        maxHeight: 1024,
      );

      if (image == null || isClosed) return;

      if (await image.length() > maxPhotoBytes) {
        errorMessage = 'Image size must not exceed 5 MB.';
        return;
      }

      final bytes = await image.readAsBytes();

      if (isClosed) return;

      if (bytes.length > maxPhotoBytes) {
        errorMessage = 'Image size must not exceed 5 MB.';
        return;
      }

      final contentType = _getImageContentType(bytes);

      if (contentType == null) {
        errorMessage = 'Please select a JPG or PNG image.';
        return;
      }

      photoBytes = bytes;

      _photoContentType = contentType;
    } catch (_) {
      errorMessage = 'Unable to select image. Please try again.';
    } finally {
      _isPickingPhoto = false;

      _emitPhotoState();

      if (errorMessage != null) {
        _emitFailure(errorMessage);
      }
    }
  }

  // Get Image Content Type
  String? _getImageContentType(Uint8List bytes) {
    final isJpeg =
        bytes.length >= 3 &&
        bytes[0] == 255 &&
        bytes[1] == 216 &&
        bytes[2] == 255;

    if (isJpeg) {
      return 'image/jpeg';
    }

    const pngHeader = [137, 80, 78, 71, 13, 10, 26, 10];

    final isPng =
        bytes.length >= pngHeader.length &&
        List.generate(
          pngHeader.length,
          (index) => bytes[index] == pngHeader[index],
        ).every((value) => value);

    if (isPng) {
      return 'image/png';
    }

    return null;
  }

  // Remove Profile Photo
  void removeProfilePhoto() {
    if (isClosed || isBusy) return;

    photoBytes = null;

    _photoContentType = null;

    _emitPhotoState();
  }

  @override
  Future<void> close() {
    nameController.dispose();
    emailController.dispose();
    genderController.dispose();
    phoneController.dispose();
    passwordController.dispose();
    passwordConfirmationController.dispose();
    birthDateController.dispose();
    addressController.dispose();

    return super.close();
  }
}
