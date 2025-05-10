import 'package:dio/dio.dart';
import 'package:get_it/get_it.dart';
import 'package:gym_subscriptions/gym_plans/data/datasources/datasources.dart';
import 'package:gym_subscriptions/gym_plans/data/repositories/repositories.dart';
import 'package:gym_subscriptions/gym_plans/domain/repositories/repositories.dart';
import 'package:gym_subscriptions/gym_plans/domain/usecases/usecases.dart';
import 'package:shared/shared.dart';

final getIt = GetIt.instance;

Future<void> init() async {
  // External
  getIt.registerLazySingleton(() => Dio());
  getIt.registerLazySingleton(() => ApiClient(dio: getIt()));

  // Data sources
  getIt.registerLazySingleton<GymPlansDataSource>(
    () => GymPlansDataSource(getIt()),
  );

  // Repositories
  getIt.registerLazySingleton<GymPlanRepository>(
    () => GymPlanRepositoryImpl(gymPlansDataSource: getIt()),
  );

  // Use cases
  getIt.registerLazySingleton(() => GymPlansUseCases(getIt()));
}
