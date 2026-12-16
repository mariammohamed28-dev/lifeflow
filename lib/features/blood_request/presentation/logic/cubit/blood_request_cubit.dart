import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:lifeflow/features/blood_request/presentation/data/blood_request_repo.dart';
import 'package:lifeflow/features/blood_request/presentation/logic/cubit/blood_request_state.dart';

class BloodRequestCubit extends Cubit<BloodRequestState> {
  final BloodRequestRepo bloodRequestRepo;
  BloodRequestCubit(this.bloodRequestRepo) : super(const BloodRequestInitial());

  Future<void> getBloodRequests() async {
    if (state is BloodRequestLoading) {
      return;
    }
    emit(const BloodRequestLoading());
    try {
      final requests = await bloodRequestRepo.getBloodRequests();
      emit(BloodRequestSuccess(requests));
    } on FirebaseException catch (e) {
      emit(BloodRequestFailure(_getFirebaseErrorMessage(e)));
    } on FormatException {
      emit(
        const BloodRequestFailure('Some blood requests contain invalid data.'),
      );
    } catch (e, stackTrace) {
      addError(e, stackTrace);
      emit(const BloodRequestFailure('Something went wrong. Please try again'));
    }
  }

  String _getFirebaseErrorMessage(FirebaseException exception) {
    switch (exception.code) {
      case 'permission-denied':
        return 'You do not have permission to view blood requests.';

      case 'unavailable':
        return 'Service is temporarily unavailable. Please try again.';

      default:
        return 'Could not load blood requests. Please try again.';
    }
  }
}
