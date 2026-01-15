import 'package:driver_app/src/features/vehicle/presentation/bloc/vehicle_events.dart';
import 'package:driver_app/src/features/vehicle/presentation/bloc/vehicle_states.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:netwoek/network_exception/network_exceptions.dart';
import '../../data/models/vehicle_manufacturer.dart';
import '../../data/models/vehicle_model.dart';
import '../../data/models/vehicle_type.dart';
import '../../domain/use_case/vehicle_usecase.dart';

class VehicleBloc extends Bloc<VehicleEvents, VehicleStates> {

  VehicleUseCase vehicleUseCase;

  VehicleBloc(this.vehicleUseCase) : super(InitVehicleState()){

    on<ChangeStepEvent>(changeStep);
    on<FetchBrandsEvent>(_fetchBrands);
    on<FetchModelsEvent>(_fetchModels);
    on<FetchTypesEvent>(_fetchTypes);
    on<CreateVehicleEvent>(_createVehicle);



  }

  static VehicleBloc get(context) => BlocProvider.of(context);


  int activeStep = 0;
  final totalStep = 4;


  String? manufacturer;
  String? type;
  String? model;

  List<VehicleBrand> brands = [];
  List<VehicleModel> models = [];
  List<VehicleType> types = [];


  // ------------------- Fetch Brands -------------------
  Future<void> _fetchBrands(FetchBrandsEvent event, Emitter<VehicleStates> emit) async {
    model=null;
    emit(VehicleBrandsLoading());
    final result = await vehicleUseCase.getAllBrands();
    result.fold(
          (error){
            emit(VehicleBrandsError(NetworkExceptions.getErrorMessage(error)));
          },
          (brandList) {
        brands = brandList;
        emit(VehicleBrandsSuccess(brandList));
      },
    );
  }

  // ------------------- Fetch Models -------------------
  Future<void> _fetchModels(FetchModelsEvent event, Emitter<VehicleStates> emit) async {
    emit(VehicleModelsLoading());
    final result = await vehicleUseCase.getAllVehicleModels(vehicleBrand: event.brandId);
    result.fold(
          (error) {
            print('////////////////////////////////////////');
            print(VehicleModelsError(NetworkExceptions.getErrorMessage(error)));
        emit(VehicleModelsError(NetworkExceptions.getErrorMessage(error).toString()));
      },
          (modelList) {
        models = modelList;
        emit(VehicleModelsSuccess(modelList));
      },
    );
  }

  // ------------------- Fetch Types -------------------
  Future<void> _fetchTypes(FetchTypesEvent event, Emitter<VehicleStates> emit) async {
    emit(VehicleTypesLoading());
    final result = await vehicleUseCase.getAllVehicleType();
    result.fold(
          (error) => emit(VehicleTypesError(error.toString())),
          (typeList) {
        types = typeList;
        emit(VehicleTypesSuccess(typeList));
      },
    );
  }

  Future<void> _createVehicle(CreateVehicleEvent event, Emitter<VehicleStates> emit) async {
    emit(CreateVehicleLoading());

    final result = await vehicleUseCase.createVehicle(vehicle: event.vehicle);

    result.fold(
          (error) => emit(CreateVehicleError(error.toString())),
          (_) => emit(CreateVehicleSuccess()),
    );
  }

  changeStep(ChangeStepEvent event,Emitter<VehicleStates>emit){
    activeStep=event.index;
    emit(ChangeStepState());
  }


}



