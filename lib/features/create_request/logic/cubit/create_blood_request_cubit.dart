import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:material_ui/material_ui.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:intl/intl.dart';
import 'package:lifeflow/features/create_request/data/create_request_model.dart';
import 'package:lifeflow/features/create_request/logic/cubit/create_blood_request_state.dart';
import 'package:lifeflow/core/services/blood_request_notification_writer.dart';

class CreateBloodRequestCubit extends Cubit<CreateBloodRequestState> {
  CreateBloodRequestCubit() : super(const CreateBloodRequestInitial());
  final TextEditingController numberOfUnits = TextEditingController();
  final TextEditingController notes = TextEditingController();
  final TextEditingController dateController = TextEditingController();

  final GlobalKey<FormState> formKey = GlobalKey<FormState>();

  static const List<String> bloodTypes = [
    'A+',
    'A-',
    'B+',
    'B-',
    'AB+',
    'AB-',
    'O+',
    'O-',
  ];

  static const List<String> urgencyLevels = ['normal', 'urgent', 'critical'];
  String bloodType = '';
  String urgency = '';
  String hospitalName = '';
  String location = '';
  String contactPhone = '';
  String institutionType = '';
  DateTime? selectedDateTime;
  String? _institutionUid;
  bool hasInstitution = false;

  Future<void> loadInstitution() async {
    if (isClosed || state is CreateBloodRequestLoading) {
      return;
    }

    hasInstitution = false;
    _institutionUid = null;
    hospitalName = '';
    location = '';
    contactPhone = '';
    institutionType = '';

    clearForm();

    emit(const CreateBloodRequestLoading());

    try {
      final user = FirebaseAuth.instance.currentUser;

      if (user == null) {
        emit(
          const CreateBloodRequestFailure(
            errMessage: 'Please sign in and try again.',
          ),
        );

        return;
      }

      final document =
          await FirebaseFirestore.instance
              .collection('account_access')
              .doc(user.uid)
              .get();

      if (isClosed) return;

      final data = document.data();

      if (!document.exists || data == null) {
        emit(
          const CreateBloodRequestFailure(
            errMessage: 'Institution information was not found.',
          ),
        );

        return;
      }

      final role = data['role'];
      final isVerified = data['isVerified'];

      if ((role != 'hospital' && role != 'bloodBank') || isVerified != true) {
        emit(
          const CreateBloodRequestFailure(
            errMessage: 'Only verified institutions can create blood requests.',
          ),
        );

        return;
      }

      String readString(String key) {
        final value = data[key];

        if (value is String) {
          return value;
        }

        return '';
      }

      final organizationName = readString('organizationName');

      final organizationLocation = readString('location');

      final organizationPhone = readString('contactPhone');

      if (organizationName.trim().isEmpty ||
          organizationLocation.trim().isEmpty ||
          organizationPhone.trim().isEmpty) {
        emit(
          const CreateBloodRequestFailure(
            errMessage:
                'Institution information is incomplete. Please contact the administrator.',
          ),
        );

        return;
      }

      if (FirebaseAuth.instance.currentUser?.uid != user.uid) {
        emit(
          const CreateBloodRequestFailure(
            errMessage: 'Your account has changed. Please try again.',
          ),
        );

        return;
      }

      hospitalName = organizationName;

      location = organizationLocation;

      contactPhone = organizationPhone;

      institutionType = role == 'hospital' ? 'hospital' : 'bloodBank';

      _institutionUid = user.uid;

      hasInstitution = true;

      emit(const CreateBloodRequestInitial());
    } on FirebaseException catch (e) {
      if (isClosed) return;

      emit(CreateBloodRequestFailure(errMessage: _getFirebaseErrorMessage(e)));
    } catch (e, stackTrace) {
      debugPrint('Load institution error: $e');
      debugPrintStack(stackTrace: stackTrace);

      if (isClosed) return;

      emit(
        const CreateBloodRequestFailure(
          errMessage:
              'Could not load institution information. Please try again.',
        ),
      );
    }
  }

  void selectBloodType(String value) {
    if (isClosed || state is CreateBloodRequestLoading) {
      return;
    }

    if (bloodTypes.contains(value)) {
      bloodType = value;
    }
  }

  // Select urgency level.
  void selectUrgency(String value) {
    if (isClosed || state is CreateBloodRequestLoading) {
      return;
    }

    if (urgencyLevels.contains(value)) {
      urgency = value;
    }
  }

  Future<void> pickDateTime(BuildContext context) async {
    if (isClosed || state is CreateBloodRequestLoading) {
      return;
    }

    final now = DateTime.now();

    final initialDateTime =
        selectedDateTime != null && selectedDateTime!.isAfter(now)
            ? selectedDateTime!
            : now.add(const Duration(hours: 1));

    final DateTime? selectedDate = await showDatePicker(
      context: context,
      initialDate: initialDateTime,
      firstDate: DateTime(now.year, now.month, now.day),
      lastDate: DateTime(2100, 12, 31),
    );
    if (isClosed || !context.mounted || selectedDate == null) {
      return;
    }

    final TimeOfDay? selectedTime = await showTimePicker(
      context: context,
      initialTime: TimeOfDay.fromDateTime(initialDateTime),
    );
    if (isClosed ||
        !context.mounted ||
        selectedTime == null ||
        state is CreateBloodRequestLoading) {
      return;
    }
    final dateTime = DateTime(
      selectedDate.year,
      selectedDate.month,
      selectedDate.day,
      selectedTime.hour,
      selectedTime.minute,
    );
    if (!dateTime.isAfter(DateTime.now())) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Please select a future date and time.')),
      );
      return;
    }
    selectedDateTime = dateTime;

    dateController.text = DateFormat('yyyy-MM-dd HH:mm').format(dateTime);
  }

  void clearNeededBy() {
    selectedDateTime = null;

    dateController.clear();
  }

  void clearForm() {
    formKey.currentState?.reset();

    bloodType = '';

    urgency = '';

    numberOfUnits.clear();

    notes.clear();

    clearNeededBy();
  }

  Future<void> createBloodRequest() async {
    if (isClosed || state is CreateBloodRequestLoading) {
      return;
    }
    if (!hasInstitution || _institutionUid == null) {
      emit(
        const CreateBloodRequestFailure(
          errMessage: 'Institution information is not available.',
        ),
      );

      return;
    }
    final user = FirebaseAuth.instance.currentUser;

    if (user == null || user.uid != _institutionUid) {
      emit(
        const CreateBloodRequestFailure(
          errMessage: 'Please sign in and try again.',
        ),
      );

      return;
    }
    final isValid = formKey.currentState?.validate() ?? false;

    if (!isValid) {
      return;
    }

    emit(const CreateBloodRequestLoading());

    try {
      final units = int.tryParse(numberOfUnits.text.trim());
      if (units == null || units <= 0) {
        emit(
          const CreateBloodRequestFailure(
            errMessage: 'Please enter a valid number of units.',
          ),
        );

        return;
      }
      if (!bloodTypes.contains(bloodType)) {
        emit(
          const CreateBloodRequestFailure(
            errMessage: 'Please select a valid blood type.',
          ),
        );

        return;
      }

      if (!urgencyLevels.contains(urgency)) {
        emit(
          const CreateBloodRequestFailure(
            errMessage: 'Please select an urgency level.',
          ),
        );

        return;
      }
      if (notes.text.trim().length > 500) {
        emit(
          const CreateBloodRequestFailure(
            errMessage: 'Notes must not exceed 500 characters.',
          ),
        );

        return;
      }

      final deadline = selectedDateTime;

      if (deadline != null && !deadline.isAfter(DateTime.now())) {
        emit(
          const CreateBloodRequestFailure(
            errMessage: 'Please select a future date and time.',
          ),
        );

        return;
      }
      final docRef = FirebaseFirestore.instance.collection("requests").doc();
      final request = BloodRequestModel(
        id: docRef.id,
        numberOfUnits: units,
        bloodType: bloodType,
        hospitalName: hospitalName,
        location: location,
        date: DateFormat('yyyy-MM-dd HH:mm').format(DateTime.now()),
        notes: notes.text.trim(),
        status: 'Active',
        urgency: urgency,
        institutionType: institutionType,
        contactPhone: contactPhone,
        createdBy: user.uid,
        neededBy: deadline == null ? null : Timestamp.fromDate(deadline),
      );
      await BloodRequestNotificationWriter.instance.createBloodRequest(
        request.toMap(),
        requestId: docRef.id,
      );

      if (isClosed) return;

      clearForm();
      emit(const CreateBloodRequestSuccess());
    } on FirebaseException catch (e) {
      if (isClosed) return;

      emit(CreateBloodRequestFailure(errMessage: _getFirebaseErrorMessage(e)));
    } on StateError {
      if (isClosed) return;
      emit(
        const CreateBloodRequestFailure(
          errMessage: 'Please sign in and try again.',
        ),
      );
    } catch (e, stackTrace) {
      debugPrint('Create request error: $e');
      debugPrintStack(stackTrace: stackTrace);
      if (isClosed) return;

      emit(
        const CreateBloodRequestFailure(
          errMessage: 'Something went wrong. Please try again.',
        ),
      );
    }
  }

  String _getFirebaseErrorMessage(FirebaseException exception) {
    switch (exception.code) {
      case 'permission-denied':
        return 'You do not have permission to create this request.';

      case 'unavailable':
        return 'Service is temporarily unavailable. Please try again.';

      case 'network-request-failed':
        return 'Please check your internet connection.';

      default:
        return 'Could not create the request. Please try again.';
    }
  }

  // Dispose controllers when Cubit is closed.
  @override
  Future<void> close() {
    numberOfUnits.dispose();
    notes.dispose();
    dateController.dispose();

    return super.close();
  }
}
