import 'package:equatable/equatable.dart';

class CreateBloodRequestState extends Equatable {
  const CreateBloodRequestState();
  @override
  List<Object?> get props => [];
}

final class CreateBloodRequestInitial extends CreateBloodRequestState {
  const CreateBloodRequestInitial();
}

final class CreateBloodRequestLoading extends CreateBloodRequestState {
  const CreateBloodRequestLoading();
}

final class CreateBloodRequestSuccess extends CreateBloodRequestState {
  const CreateBloodRequestSuccess();
}

final class CreateBloodRequestFailure extends CreateBloodRequestState {
  final String errMessage;

  const CreateBloodRequestFailure({required this.errMessage});
  @override
  List<Object?> get props => [errMessage];
}
