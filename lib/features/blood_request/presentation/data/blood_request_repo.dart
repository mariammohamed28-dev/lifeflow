import 'package:lifeflow/features/create_request/data/create_request_model.dart';

abstract class BloodRequestRepo {
  Future<List<BloodRequestModel>> getBloodRequests();
}
