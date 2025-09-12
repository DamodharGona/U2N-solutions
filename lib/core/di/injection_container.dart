import 'package:get_it/get_it.dart';
import 'package:logger/logger.dart';

import '../../data/repositories/auth_repository_impl.dart';
import '../../domain/repositories/auth_repository.dart';
import '../../presentation/bloc/auth/auth_bloc.dart';
import '../../presentation/bloc/theme/theme_bloc.dart';
import '../network/dio_client.dart';

final sl = GetIt.instance;

Future<void> init() async {
  // External
  sl.registerLazySingleton(Logger.new);
  sl.registerLazySingleton(() => DioClient.instance);

  // Repositories
  sl.registerLazySingleton<AuthRepository>(AuthRepositoryImpl.new);

  // BLoCs
  sl.registerFactory<AuthBloc>(() => AuthBloc(authRepository: sl()));
  sl.registerLazySingleton<ThemeBloc>(ThemeBloc.new);
}
