import 'package:get_it/get_it.dart';
import 'package:dio/dio.dart';
import 'package:netwoek/network.dart';
import 'package:netwoek/network/api/api_call_manager.dart';
import 'package:netwoek/network/app_dio.dart';
import '../../features/auth/data/data_source/local_data_source.dart';
import '../../features/auth/data/data_source/remote_data_source.dart';
import '../../features/auth/data/repo_impl/auth_repository_impl.dart';
import '../../features/auth/domain/repoaitory/auth_repository.dart';
import '../../features/auth/domain/usecase/auth_usecase.dart';
import '../domain/api/domain_manager.dart';
import '../domain/local_data_source/secure_storage_service.dart';
import '../services/location_service/location_cubit.dart';
import '../services/location_service/location_service.dart';

final di = GetIt.instance;

Future<void> initDependencies() async {
  if (di.isRegistered<AppDio>()) return;

  di.registerLazySingleton<AppDio>(() => AppDio());
  di.registerLazySingleton<Dio>(() => di<AppDio>().instance);
  di.registerLazySingleton<API>(() => ApiImpl(di<Dio>()));
  di.registerLazySingleton<APICallManager>(() => APICallManagerImpl());
  di.registerLazySingleton<RepoDomainCaller>(() => RepoDomainCaller());
  di.registerLazySingleton<SecureStorageService>(() => SecureStorageService());


  //>>>>>>>>>>>>>>>>>>>>location service <<<<<<<<<<<<<<<<<<<<<<

  di.registerLazySingleton<LocationService>(() => GeolocatorLocationService());
  di.registerFactory(() => LocationCubit(di<LocationService>()));



  //>>>>>>>>>>>>>>>>>>>>>auth<<<<<<<<<<<<<<<<<<<<<<<
  di.registerLazySingleton<AuthRemoteDataSource>(()=>AuthRemoteDataSourceImpl(api: di<API>(), callManager: di<APICallManager>()));

  di.registerLazySingleton<AuthLocalDataSource>(()=>AuthLocalDataSourceImpl(di<SecureStorageService>()));

  di.registerLazySingleton<AuthRepository>(()=>AuthRepositoryImpl(authRemoteDataSource:di<AuthRemoteDataSource>(),authLocalDataSource: di<AuthLocalDataSource>()));

  di.registerLazySingleton<AuthUseCase>(()=>AuthUseCase(authRepository: di<AuthRepository>()));

}
