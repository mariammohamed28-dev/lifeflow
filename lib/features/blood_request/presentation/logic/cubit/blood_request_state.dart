import 'package:equatable/equatable.dart';
import 'package:lifeflow/features/create_request/data/create_request_model.dart';

abstract class BloodRequestState extends Equatable {
  const BloodRequestState();

  @override
  List<Object?> get props => [];
}

final class BloodRequestInitial extends BloodRequestState {
  const BloodRequestInitial();
}

final class BloodRequestLoading extends BloodRequestState {
  const BloodRequestLoading();
}

final class BloodRequestSuccess extends BloodRequestState {
  final List<BloodRequestModel> requests;
  const BloodRequestSuccess(this.requests);
  @override
  List<Object?> get props => [requests];
}

final class BloodRequestFailure extends BloodRequestState {
  final String errMessage;
  const BloodRequestFailure(this.errMessage);
  @override
  List<Object?> get props => [errMessage];
}
