import 'package:lifeflow/features/notifications/data/datasources/notifications_remote_data_source.dart';
import 'package:lifeflow/features/notifications/domain/entities/notifications_entity.dart';
import 'package:lifeflow/features/notifications/domain/repositories/notifications_repository.dart';

class NotificationsRepositoryImpl implements NotificationsRepository {
  final NotificationsRemoteDataSource _remoteDataSource;
  NotificationsRepositoryImpl(this._remoteDataSource);
  @override
  Stream<List<NotificationEntity>> watchNotifications() {
    return _remoteDataSource.watchNotifications();
  }
}
