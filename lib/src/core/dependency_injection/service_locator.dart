import 'package:driver_app/src/features/driver/data/data_source/remote_data_source.dart';
import 'package:driver_app/src/features/driver/domain/repository/driver_repository.dart';
import 'package:driver_app/src/features/driver/domain/usecase/driver_usecase.dart';
import 'package:driver_app/src/features/payment/data/data_source/remote_data_source.dart';
import 'package:driver_app/src/features/payment/domain/repo/payment_repository.dart';
import 'package:driver_app/src/features/payment/domain/use_case/payment_usecase.dart';
import 'package:driver_app/src/features/vehicle/data/data_source/remote_data_source.dart';
import 'package:driver_app/src/features/vehicle/domain/repository/vehicle_repository.dart';
import 'package:driver_app/src/features/vehicle/domain/use_case/vehicle_usecase.dart';
import 'package:get_it/get_it.dart';
import 'package:dio/dio.dart';
import 'package:network/network/api/api.dart';
import 'package:network/network/api/api_call_manager.dart';
import 'package:network/network/app_dio.dart';
import '../../features/auth/data/data_source/local_data_source.dart';
import '../../features/auth/data/data_source/remote_data_source.dart';
import '../../features/auth/data/repo_impl/auth_repository_impl.dart';
import '../../features/auth/domain/repoaitory/auth_repository.dart';
import '../../features/auth/domain/usecase/auth_usecase.dart';
import '../../features/driver/data/repo_impl/driver_repository_impl.dart';
import '../../features/payment/data/repo_impl/payment_repository_impl.dart';
import '../../features/trip/data/data_source/remote_data_source.dart';
import '../../features/trip/data/repository_impl/repository_impl.dart';
import '../../features/trip/domain/repository.dart';
import '../../features/trip/domain/usecase.dart';
import '../../features/trip/presentation/bloc/trip_bloc.dart';
import '../../features/trip/presentation/service/signalr_service.dart';
import '../../features/vehicle/data/repository_impl/vehicle_repository_impl.dart';
import '../domain/api/domain_manager.dart';
import '../domain/local_data_source/secure_storage_service.dart';
import '../services/location_service/location_cubit.dart';
import '../services/location_service/location_service.dart';
import '../widgets/app_snackbar.dart';
final di = GetIt.instance;

Future<void> initDependencies() async {
  if (di.isRegistered<AppDio>()) return;

  di.registerLazySingleton<AppDio>(() => AppDio());
  di.registerLazySingleton<Dio>(() => di<AppDio>().instance);
  di.registerLazySingleton<API>(() => ApiImpl(di<Dio>()));
  di.registerLazySingleton<APICallManager>(() => APICallManagerImpl());
  di.registerLazySingleton<RepoDomainCaller>(() => RepoDomainCaller());
  di.registerLazySingleton<SecureStorageService>(() => SecureStorageService());



  di.registerLazySingleton<SignalRService>(() => SignalRService(locationService: di()));

  //>>>>>>>>>>>>>>>>>>>>location service <<<<<<<<<<<<<<<<<<<<<<

  di.registerLazySingleton<LocationService>(() => GeolocatorLocationService());
  di.registerFactory(() => LocationCubit(di<LocationService>()));



  //>>>>>>>>>>>>>>>>>>>>>auth<<<<<<<<<<<<<<<<<<<<<<<
  di.registerLazySingleton<AuthRemoteDataSource>(()=>AuthRemoteDataSourceImpl(api: di<API>(), callManager: di<APICallManager>()));

  di.registerLazySingleton<AuthLocalDataSource>(()=>AuthLocalDataSourceImpl(di<SecureStorageService>()));

  di.registerLazySingleton<AuthRepository>(()=>AuthRepositoryImpl(authRemoteDataSource:di<AuthRemoteDataSource>(),authLocalDataSource: di<AuthLocalDataSource>()));

  di.registerLazySingleton<AuthUseCase>(()=>AuthUseCase(authRepository: di<AuthRepository>()));



  //>>>>>>>>>>>>>>>>>>>>>vehicle<<<<<<<<<<<<<<<<<<<<<<<
  di.registerLazySingleton<VehicleRemoteDataSource>(()=>VehicleRemoteDataSourceImpl(api: di<API>(), callManager: di<APICallManager>()));

  di.registerLazySingleton<VehicleRepository>(()=>VehicleRepositoryImpl(vehicleRemoteDataSource:di<VehicleRemoteDataSource>()));

  di.registerLazySingleton<VehicleUseCase>(()=>VehicleUseCase(vehicleRepository: di<VehicleRepository>()));


  //>>>>>>>>>>>>>>>>>>>> Driver Availability <<<<<<<<<<<<<<<<<<<<<<
  di.registerLazySingleton<TripRemoteDataSource>(
      () => TripRemoteDataSourceImpl(api: di(), callManager: di()));
  di.registerLazySingleton<TripRepository>(
      () => TripRepositoryImpl(tripRemoteDataSource: di()));
  di.registerLazySingleton<TripUseCase>(
      () => TripUseCase(tripRepository: di()));

  di.registerLazySingleton(() => TripBloc(
      tripUseCase: di(),
      signalRService: di(),
      locationService: di(),
  ));

  //>>>>>>>>>>>>>>>>>>>> App Snackbar <<<<<<<<<<<<<<<<<<<<<<
  di.registerLazySingleton<AppSnackBar>(() => AppSnackBarImp());


  //>>>>>>>>>>>>>>>>>>>>>payment<<<<<<<<<<<<<<<<<<<<<<<

  di.registerLazySingleton<PaymentRemoteDataSource>(()=>PaymentRemoteDataSourceImpl(api: di<API>(), callManager: di<APICallManager>()));

  di.registerLazySingleton<PaymentRepository>(()=>PaymentRepositoryImpl(paymentRemoteDataSource:di<PaymentRemoteDataSource>()));

  di.registerLazySingleton<PaymentUseCase>(()=>PaymentUseCase(paymentRepository: di<PaymentRepository>()));

  //>>>>>>>>>>>>>>>>>>>>>driver<<<<<<<<<<<<<<<<<<<<<<<
  di.registerLazySingleton<DriverRemoteDataSource>(()=>DriverRemoteDataSourceImpl(api: di<API>(), callManager: di<APICallManager>()));

  di.registerLazySingleton<DriverRepository>(()=>DriverRepositoryImpl(driverRemoteDataSource: di<DriverRemoteDataSource>()));

  di.registerLazySingleton<DriverUsecase>(()=>DriverUsecase(driverRepository: di<DriverRepository>()));

}
