import 'package:equatable/equatable.dart';

abstract class SearchState extends Equatable {
  const SearchState();
  @override
  List<Object?> get props => [];
}

final class SearchInitial extends SearchState {
  const SearchInitial();
}

final class SearchLoadingState extends SearchState {
  const SearchLoadingState();
}

final class SearchSuccessState extends SearchState {
  final List<Map<String, dynamic>> results;
  const SearchSuccessState(this.results);
  @override
  List<Object?> get props => [results];
}

final class SearchFailureState extends SearchState {
  final String errMessage;

  const SearchFailureState({required this.errMessage});

  @override
  List<Object?> get props => [errMessage];
}

final class SearchInvalidQueryState extends SearchState {
  const SearchInvalidQueryState();
}
