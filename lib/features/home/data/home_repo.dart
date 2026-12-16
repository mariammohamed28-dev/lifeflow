import 'package:lifeflow/features/create_request/data/create_request_model.dart';

abstract class HomeRepo {
  Future<List<BloodRequestModel>> getBloodRequests({String? createdBy});
}
