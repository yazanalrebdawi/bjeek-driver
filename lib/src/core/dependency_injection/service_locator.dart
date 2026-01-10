import 'package:get_it/get_it.dart';
import 'package:dio/dio.dart';
import 'package:netwoek/network.dart';
import 'package:netwoek/network/api/api_call_manager.dart';
import 'package:netwoek/network/app_dio.dart';
import '../domain/api/domain_manager.dart';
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

  //>>>>>>>>>>>>>>>>>>>>location service <<<<<<<<<<<<<<<<<<<<<<

  di.registerLazySingleton<LocationService>(() => GeolocatorLocationService());
  di.registerFactory(() => LocationCubit(di<LocationService>()));
}
