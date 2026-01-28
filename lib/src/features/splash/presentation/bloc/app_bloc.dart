import 'package:driver_app/src/features/splash/presentation/bloc/app_events.dart';
import 'package:driver_app/src/features/splash/presentation/bloc/app_states.dart';
import 'package:driver_app/src/features/vehicle/domain/entity/vehicle_entity.dart';
import 'package:driver_app/src/features/vehicle/domain/use_case/vehicle_usecase.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:network/network_exception/network_exceptions.dart';

import '../../../vehicle/presentation/service/cashed_status.dart';
import '../../../vehicle/presentation/service/vehicle_service.dart';

class AppBloc extends Bloc<AppEvents, AppStates> {
  VehicleUseCase vehicleUseCase;

  AppBloc({required this.vehicleUseCase}) : super(InitAppState()) {
    on<GetCurrentDriverEvent>(_getCurrentDriver);
  }

  static AppBloc get(context) => BlocProvider.of(context);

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
        DriverCache.saveStatus(driver.status);
        if(event.cashNewVales) {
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
              vinNumber: driver.vehicleVinNumber,
              isTimaraNumber: driver.vehicleIstimaraNumber,
              vehicleTypeId: driver.vehicleTypeId,
            ),
          );
        }
        emit(
          SuccessGetCurrentDriver(driverModel: driver, status: driver.status),
        );
      },
    );
  }
}
