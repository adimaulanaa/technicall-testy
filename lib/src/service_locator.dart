import 'package:connectivity_plus/connectivity_plus.dart';
import 'package:get_it/get_it.dart';
import 'package:technical_test/src/core/network_info.dart';
import 'package:technical_test/src/features/auth/data/datasources/auth_local_datasource.dart';
import 'package:technical_test/src/features/auth/data/datasources/auth_remote_datasource.dart';
import 'package:technical_test/src/features/auth/data/repositories/auth_repository_impl.dart';
import 'package:technical_test/src/features/auth/domain/repositories/auth_repository.dart';
import 'package:technical_test/src/features/auth/domain/usecases/auth_usecase.dart';
import 'package:technical_test/src/features/auth/presentation/bloc/auth_bloc.dart';
import 'package:technical_test/src/features/dashboard/data/datasources/dashboard_local_datasource.dart';
import 'package:technical_test/src/features/dashboard/data/datasources/dashboard_remote_datasource.dart';
import 'package:technical_test/src/features/dashboard/data/repositories/dashboard_repository_impl.dart';
import 'package:technical_test/src/features/dashboard/domain/repositories/dashboard_repository.dart';
import 'package:technical_test/src/features/dashboard/domain/usecases/checkin_usecase.dart';
import 'package:technical_test/src/features/dashboard/domain/usecases/checkout_usecase.dart';
import 'package:technical_test/src/features/dashboard/domain/usecases/get_dash_usecase.dart';
import 'package:technical_test/src/features/dashboard/presentation/bloc/dashboard_bloc.dart';

final sl = GetIt.instance;

Future<void> init() async {
  //! Core
  sl.registerLazySingleton<Connectivity>(() => Connectivity());
  sl.registerLazySingleton<NetworkInfo>(() => NetworkInfoImpl(sl()));

  //! Auth
  sl.registerFactory(() => AuthBloc(login: sl()));
  // UseCases
  sl.registerLazySingleton(() => LoginUseCase(sl()));
  // Repository
  sl.registerLazySingleton<AuthRepository>(
    () => AuthRepositoryImpl(
      sl<AuthRemoteDataSource>(),
      sl<AuthLocalDataSource>(),
      sl<NetworkInfo>(),
    ),
  );

  // Data Local
  sl.registerLazySingleton<AuthLocalDataSource>(
    () => AuthLocalDataSourceImpl(),
  );
  sl.registerLazySingleton<AuthRemoteDataSource>(
    () => AuthRemoteDataSourceImpl(),
  );

  //! Dashboard
  sl.registerFactory(
    () => DashboardBloc(get: sl(), checkin: sl(), checkout: sl()),
  );
  // UseCases
  sl.registerLazySingleton(() => GetDashUseCase(sl()));
  sl.registerLazySingleton(() => CheckinUseCase(sl()));
  sl.registerLazySingleton(() => CheckoutUseCase(sl()));
  // Repository
  sl.registerLazySingleton<DashboardRepository>(
    () => DashboardRepositoryImpl(
      sl<DashboardRemoteDataSource>(),
      sl<DashboardLocalDataSource>(),
      sl<NetworkInfo>(),
    ),
  );

  // Data Local
  sl.registerLazySingleton<DashboardLocalDataSource>(
    () => DashboardLocalDataSourceImpl(),
  );
  sl.registerLazySingleton<DashboardRemoteDataSource>(
    () => DashboardRemoteDataSourceImpl(),
  );
}
