import 'package:equatable/equatable.dart';
import 'package:lifeflow/features/create_request/data/create_request_model.dart';

class HomeState extends Equatable {
  const HomeState();
  @override
  List<Object?> get props => [];
}

final class HomeInitial extends HomeState {}

final class HomeLoading extends HomeState {}

final class HomeSuccess extends HomeState {
  final List<BloodRequestModel> requests;
  const HomeSuccess(this.requests);

  @override
  List<Object?> get props => [requests];
}

final class HomeFailure extends HomeState {
  final String errMessage;

  const HomeFailure(this.errMessage);
  @override
  List<Object?> get props => [errMessage];
}
