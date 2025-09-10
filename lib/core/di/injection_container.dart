import 'package:get_it/get_it.dart';
import 'package:go_router/go_router.dart';
import 'package:logger/logger.dart';

import '../../app/router/app_router.dart';
import '../../data/repositories/todo_repository.dart';
import '../../data/sources/local/todo_local_datasource.dart';
import '../../data/sources/remote/todo_remote_datasource.dart';
import '../../domain/repositories/todo_repository.dart';
import '../network/dio_client.dart';

final sl = GetIt.instance;

Future<void> init() async {
  // External
  sl.registerLazySingleton(Logger.new);
  sl.registerLazySingleton(() => DioClient.instance);

  // Router
  sl.registerLazySingleton<GoRouter>(() => AppRouter.router);

  // Data sources
  sl.registerLazySingleton<TodoLocalDatasource>(TodoLocalDatasourceImpl.new);
  sl.registerLazySingleton<TodoRemoteDatasource>(
    () => TodoRemoteDatasourceImpl(dioClient: sl()),
  );

  // Repository
  sl.registerLazySingleton<TodoRepository>(
    () => TodoRepositoryImpl(remoteDatasource: sl(), localDatasource: sl()),
  );
}
