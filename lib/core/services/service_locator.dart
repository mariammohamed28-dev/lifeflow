import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:get_it/get_it.dart';
import 'package:lifeflow/core/database/cache/cache_helper.dart';
import 'package:lifeflow/features/home/data/home_repo_impl.dart';
import 'package:lifeflow/features/home/logic/cubit/home_cubit.dart';
import 'package:lifeflow/features/notifications/data/datasources/notifications_remote_data_source.dart';
import 'package:lifeflow/features/notifications/data/repositories/notifications_repository_impl.dart';
import 'package:lifeflow/features/notifications/domain/repositories/notifications_repository.dart';
import 'package:lifeflow/features/search/data/search_repository.dart';
import 'package:lifeflow/features/search/data/search_repository_impl.dart';
import 'package:lifeflow/features/search/logic/cubit/search_cubit.dart';
import 'package:lifeflow/features/sign_up/logic/cubit/sign_up_cubit.dart';

final getIt = GetIt.instance;
void setupServiceLocator() {
  if (!getIt.isRegistered<CacheHelper>()) {
    getIt.registerSingleton<CacheHelper>(CacheHelper());
  }

  if (!getIt.isRegistered<SignUpCubit>()) {
    getIt.registerFactory<SignUpCubit>(() => SignUpCubit());
  }

  if (!getIt.isRegistered<HomeCubit>()) {
    getIt.registerFactory<HomeCubit>(
      () => HomeCubit(HomeRepoImpl(FirebaseFirestore.instance)),
    );
  }
  if (!getIt.isRegistered<SearchRepository>()) {
    getIt.registerLazySingleton<SearchRepository>(
      () => SearchRepositoryImpl(FirebaseFirestore.instance),
    );
  }
  if (!getIt.isRegistered<SearchCubit>()) {
    getIt.registerFactory<SearchCubit>(
      () => SearchCubit(getIt<SearchRepository>()),
    );
  }
  if (!getIt.isRegistered<NotificationsRemoteDataSource>()) {
    getIt.registerLazySingleton<NotificationsRemoteDataSource>(
      () => NotificationsRemoteDataSource(FirebaseFirestore.instance),
    );
  }

  if (!getIt.isRegistered<NotificationsRepository>()) {
    getIt.registerLazySingleton<NotificationsRepository>(
      () => NotificationsRepositoryImpl(getIt<NotificationsRemoteDataSource>()),
    );
  }
}
