import 'package:lifeflow/core/database/cache/cache_helper.dart';
import 'package:lifeflow/core/services/service_locator.dart';

Future<bool> onBoardingVisited() {
  return getIt<CacheHelper>().saveData(key: "isOnBoardingVisited", value: true);
}
