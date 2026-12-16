// ignore_for_file: unused_field

import 'dart:async';
import 'package:lifeflow/features/search/data/search_repository.dart';
import 'package:lifeflow/features/search/logic/cubit/search_state.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class SearchCubit extends Cubit<SearchState> {
  final SearchRepository searchRepository;
  SearchCubit(this.searchRepository) : super(const SearchInitial());
  Timer? _debounceTimer;

  int _requestId = 0;
  static const Set<String> supportedBloodTypes = {
    'A+',
    'A-',
    'B+',
    'B-',
    'AB+',
    'AB-',
    'O+',
    'O-',
  };
  void searchBloodType(String rawQuery) {
    _debounceTimer?.cancel();
    final query = rawQuery.trim().toUpperCase();
    if (query.isEmpty) {
      clearSearch();
      return;
    }
    final currentRequestId = ++_requestId;
    _debounceTimer = Timer(const Duration(milliseconds: 350), () {
      if (isClosed || currentRequestId != _requestId) {
        return;
      }
      if (!supportedBloodTypes.contains(query)) {
        emit(const SearchInvalidQueryState());
        return;
      }

      _performSearch(query, currentRequestId);
    });
  }

  Future<void> _performSearch(String bloodType, int requestId) async {
    emit(SearchLoadingState());
    try {
      final results = await searchRepository.searchByBloodType(bloodType);
      if (isClosed || requestId != _requestId) {
        return;
      }
      emit(SearchSuccessState(results));
    } catch (e) {
      if (isClosed || requestId != _requestId) {
        return;
      }

      emit(
        SearchFailureState(
          errMessage: 'Unable to search blood requests. Please try again.',
        ),
      );
    }
  }

  void clearSearch() {
    _debounceTimer?.cancel();

    // Invalidate any pending response.
    _requestId++;

    emit(const SearchInitial());
  }

  @override
  Future<void> close() {
    _debounceTimer?.cancel();

    return super.close();
  }
}
