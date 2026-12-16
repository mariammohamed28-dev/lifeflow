// ignore_for_file: non_constant_identifier_names, avoid_function_literals_in_foreach_calls

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:lifeflow/features/home/data/home_repo.dart';
import 'package:lifeflow/features/home/logic/cubit/home_state.dart';

class HomeCubit extends Cubit<HomeState> {
  final HomeRepo homeRepo;
  HomeCubit(this.homeRepo) : super(HomeInitial());
  Future<void> getBloodRequests({String? createdBy}) async {
    if (isClosed) return;

    emit(HomeLoading());

    try {
      final requests = await homeRepo.getBloodRequests(createdBy: createdBy);
      if (isClosed) return;

      emit(HomeSuccess(requests));
    } catch (e) {
      if (isClosed) return;

      emit(HomeFailure(e.toString()));
    }
  }
}
