import 'package:get_it/get_it.dart';
import 'package:dio/dio.dart';
import 'package:netwoek/network.dart';
import 'package:netwoek/network/api/api_call_manager.dart';
import 'package:netwoek/network/app_dio.dart';
import '../../features/trip/presentation/bloc/trip_bloc.dart';
import '../../features/trip/presentation/service/signalr_service.dart';
import '../domain/api/domain_manager.dart';
import '../services/location_service/location_cubit.dart';
import '../services/location_service/location_service.dart';
import 'package:driver_app/src/features/trip/data/data_source/driver_availability_remote_data_source.dart';
import 'package:driver_app/src/features/trip/data/repository_impl/driver_availability_repository_impl.dart';
import 'package:driver_app/src/features/trip/domain/driver_availability_repository.dart';
import 'package:driver_app/src/features/trip/domain/driver_availability_usecase.dart';
final di = GetIt.instance;

Future<void> initDependencies() async {
  if (di.isRegistered<AppDio>()) return;

  di.registerLazySingleton<AppDio>(() => AppDio());
  di.registerLazySingleton<Dio>(() => di<AppDio>().instance);
  di.registerLazySingleton<API>(() => ApiImpl(di<Dio>()));
  di.registerLazySingleton<APICallManager>(() => APICallManagerImpl());
  di.registerLazySingleton<RepoDomainCaller>(() => RepoDomainCaller());


  di.registerLazySingleton<SignalRService>(() => SignalRService(locationService: di()));

  //>>>>>>>>>>>>>>>>>>>>location service <<<<<<<<<<<<<<<<<<<<<<

  di.registerLazySingleton<LocationService>(() => GeolocatorLocationService());
  di.registerFactory(() => LocationCubit(di<LocationService>()));

  //>>>>>>>>>>>>>>>>>>>> Driver Availability <<<<<<<<<<<<<<<<<<<<<<
  di.registerLazySingleton<DriverAvailabilityRemoteDataSource>(
      () => DriverAvailabilityRemoteDataSourceImpl(api: di(), callManager: di()));
  di.registerLazySingleton<DriverAvailabilityRepository>(
      () => DriverAvailabilityRepositoryImpl(remoteDataSource: di()));
  di.registerLazySingleton<DriverAvailabilityUseCase>(
      () => DriverAvailabilityUseCase(repository: di()));
      
  di.registerFactory(() => TripBloc(
    driverAvailabilityUseCase: di(), 
    signalRService: di()
  ));
}
