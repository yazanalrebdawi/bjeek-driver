import 'package:driver_app/src/features/driver/data/models/driver_model.dart';
import 'package:driver_app/src/features/splash/presentation/bloc/app_events.dart';
import 'package:driver_app/src/features/splash/presentation/bloc/app_states.dart';
import 'package:driver_app/src/features/vehicle/domain/entity/vehicle_entity.dart';
import 'package:driver_app/src/features/vehicle/domain/use_case/vehicle_usecase.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:network/network_exception/network_exceptions.dart';

import '../../../driver/domain/usecase/driver_usecase.dart';
import '../../../vehicle/presentation/service/cashed_status.dart';
import '../../../vehicle/presentation/service/vehicle_service.dart';

class AppBloc extends Bloc<AppEvents, AppStates> {
  VehicleUseCase vehicleUseCase;
  DriverUsecase driverUsecase;

  AppBloc({required this.vehicleUseCase, required this.driverUsecase})
    : super(InitAppState()) {
    on<GetCurrentDriverEvent>(_getCurrentDriver);
    on<UpdateDriverEvent>(_updateDriver);
  }

  static AppBloc get(context) => BlocProvider.of(context);


  DriverModel ? driverModel;

  Future<void> _getCurrentDriver(
    GetCurrentDriverEvent event,
    Emitter<AppStates> emit,
  ) async {
    emit(LoadingGetCurrentDriver());

    final result = await vehicleUseCase.getCurrentDriver();
    result.fold(
      (error) {
        emit(ErrorGetCurrentDriver(NetworkExceptions.getErrorMessage(error)));
      },
      (driver) async {
        driverModel = driver;
        DriverCache.saveStatus(driver.status);
        if (event.cashNewVales) {
          VehicleDraftService.update(
            VehicleEntity(
              vehicleId: driver.vehicleId,
              vehicleManufacturerId: driver.vehicleManufacturerId,
              vehicleModelId: driver.vehicleModelId,
              vehicleNumber: driver.vehicleNumber,
              color: driver.vehicleColor,
              year: driver.vehicleYear != null
                  ? driver.vehicleYear.toString()
                  : '',
              vinNumber: driver.vinNumber,
              isTimaraNumber: driver.vehicleIstimaraNumber,
              vehicleTypeId: driver.vehicleTypeId,
            ),
          );
        }
        emit(SuccessGetCurrentDriver(driverModel: driver, status: driver.status),);
      },
    );
  }

  Future<void> _updateDriver(
    UpdateDriverEvent event,
    Emitter<AppStates> emit,
  ) async {
    emit(UpdateDriverLoadingState());

    if(event.model!=null) {
      final result = await driverUsecase.updateDriver(model: event.model!);

      result.fold(
        (failure) {
          emit(UpdateDriverErrorState(
            NetworkExceptions.getErrorMessage(failure)
          ));
        },
        (driver) {
          emit(UpdateDriverSuccessState(driver));
        },
      );
    }
  }
}
