import 'dart:async';
import 'dart:io';
import 'package:driver_app/src/features/vehicle/data/models/vehicle_document.dart';
import 'package:driver_app/src/features/vehicle/domain/entity/vehicle_entity.dart';
import 'package:driver_app/src/features/vehicle/presentation/bloc/vehicle_bloc/vehicle_events.dart';
import 'package:driver_app/src/features/vehicle/presentation/bloc/vehicle_bloc/vehicle_states.dart';
import 'package:driver_app/src/features/vehicle/presentation/service/cashed_status.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:network/network_exception/network_exceptions.dart';
import '../../../../trip/presentation/service/signalr_service.dart';
import '../../../data/models/create_vehicle_inspection.dart';
import '../../../data/models/vehicle.dart';
import '../../../data/models/vehicle_document_state.dart';
import '../../../data/models/vehicle_inception_state.dart';
import '../../../data/models/vehicle_manufacturer.dart';
import '../../../data/models/vehicle_model.dart';
import '../../../data/models/vehicle_type.dart';
import '../../../domain/use_case/vehicle_usecase.dart';
import '../../service/cached_steps.dart';
import '../../service/mapper_helper.dart';
import '../../service/vehicle_service.dart';

class VehicleBloc extends Bloc<VehicleEvents, VehicleStates> {
  VehicleUseCase vehicleUseCase;
  final SignalRService signalRService;

  StreamSubscription? _inspectionCreatedSub;
  StreamSubscription? _inspectionApprovedSub;
  StreamSubscription? _inspectionRejectedSub;
  StreamSubscription? _documentRejectedSub;
  StreamSubscription? _documentApprovedSub;

  VehicleBloc({required this.vehicleUseCase, required this.signalRService})
    : super(InitVehicleState()) {

    _setupSignalRListeners();

    //////////////////////////////////
    on<ChangeStepEvent>(changeStep);
    on<GetAllBrandsEvent>(_getAllBrands);
    on<GetAllModelsEvent>(_getAllModels);
    on<GetAllTypesEvent>(_getAllTypes);
    on<CreateVehicleEvent>(_createVehicle);

    // on<ResetVehicleEvent>(_resetVehicleData);

    on<LockStepsEvent>(_lockStepEvent);
    on<GetCurrentDriverEvent>(_getCurrentDriver);

    on<VehicleInspectionCreatedEvent>(_onInspectionCreated);
    on<VehicleInspectionApprovedEvent>(_onInspectionApproved);
    on<VehicleInspectionRejectedEvent>(_onInspectionRejected);
    on<VehicleDocumentRejectedEvent>(_onDocumentRejected);
    on<VehicleDocumentApprovedEvent>(_onDocumentApproved);
    on<UpdateVehicleEvent>(_updateVehicleInfo);

    _getActiveStep();
    _getDriverStatus();
    _restoreDraft();

    monitorSignalRConnection();
  }

  static VehicleBloc get(context) => BlocProvider.of(context);

  VehicleEntity vehicle = VehicleDraftService.current;

  final totalStep = 4;
  int lastCompleteStep = -1;
  int activeStep = 0;
  bool isStepsLocked = false;
  int driverStatus = -1;
  DateTime? inceptionDate;

  String? vehicleManufacturer;
  String? vehicleType;
  String? vehicleModel;

  final TextEditingController vehicleColorController = TextEditingController();
  final TextEditingController vehicleNumberController = TextEditingController();
  final TextEditingController vehicleStructureNumController =
      TextEditingController();
  final TextEditingController manufactureYearController =
      TextEditingController();
  final TextEditingController vehicleFormNumber = TextEditingController();

  List<VehicleBrand> brandsList = [];
  List<VehicleModel> modelsList = [];
  List<VehicleType> typesList = [];

  VehicleDriverRequestModel? vehicleDriverRequest;

  VehicleDocumentState? vehicleDocumentState;
  VehicleInceptionState? vehicleInceptionState;

  void _getActiveStep() async {
    activeStep = StepsCache.getLastStep();
    lastCompleteStep = StepsCache.getLastStep() - 1;
  }

  void _getDriverStatus() {
    driverStatus = DriverCache.getStatus();
  }

  // ------------------- Fetch Brands -------------------
  Future<void> _getAllBrands(
    GetAllBrandsEvent event,
    Emitter<VehicleStates> emit,
  ) async {
    vehicleModel = null;
    emit(LoadingGetAllBrands());
    final result = await vehicleUseCase.getAllBrands();
    result.fold(
      (error) {
        emit(ErrorGetAllBrands(NetworkExceptions.getErrorMessage(error)));
      },
      (brandList) {
        brandsList = brandList;
        emit(SuccessGetAllBrands(brandList));
      },
    );
  }

  // ------------------- Fetch Models -------------------
  Future<void> _getAllModels(
    GetAllModelsEvent event,
    Emitter<VehicleStates> emit,
  ) async {
    emit(LoadingGetAllModels());
    final result = await vehicleUseCase.getAllVehicleModels(
      vehicleBrand: event.brandId,
    );
    result.fold(
      (error) {
        emit(ErrorGetAllModels(NetworkExceptions.getErrorMessage(error)));
      },
      (modelList) {
        modelsList = modelList;
        vehicleModel = VehicleDraftService.current.vehicleModelId;
        emit(SuccessGetAllModels(modelList));
      },
    );
  }

  // ------------------- Fetch Types -------------------
  Future<void> _getAllTypes(
    GetAllTypesEvent event,
    Emitter<VehicleStates> emit,
  ) async {
    emit(LoadingGetAllTypes());
    final result = await vehicleUseCase.getAllVehicleType();
    result.fold(
      (error) =>
          emit(ErrorGetAllTypes(NetworkExceptions.getErrorMessage(error))),
      (typeList) {
        typesList = typeList;
        emit(SuccessGetAllTypes(typeList));
      },
    );
  }

  Future<void> _createVehicle(
    CreateVehicleEvent event,
    Emitter<VehicleStates> emit,
  ) async {
    emit(LoadingCreateVehicle());

    final result = await vehicleUseCase.createVehicle(
      vehicle: Vehicle(
        vehicleModelId: vehicleModel!,
        vehicleTypeId: vehicleType!,
        color: vehicleColorController.text,
        vehicleNumber: vehicleNumberController.text,
        year: int.tryParse(manufactureYearController.text) ?? 0,
        vinNumber: vehicleStructureNumController.text,
        isTimaraNumber: vehicleFormNumber.text,
        documents: event.documents,
      ),
    );

    result.fold(
      (error) =>
          emit(ErrorCreateVehicle(NetworkExceptions.getErrorMessage(error))),
      (_) => emit(SuccessCreateVehicle()),
    );
  }

  changeStep(ChangeStepEvent event, Emitter<VehicleStates> emit) async {
    activeStep = event.index;
    StepsCache.saveLastStep(activeStep);

    emit(ChangeStepState());
  }

  Future<void> _getCurrentDriver(
    GetCurrentDriverEvent event,
    Emitter<VehicleStates> emit,
  ) async {
    emit(LoadingGetCurrentDriver());

    await ensureSignalRListeners();


    final result = await vehicleUseCase.getCurrentDriver();
    result.fold(
      (error) {
        emit(ErrorGetCurrentDriver(NetworkExceptions.getErrorMessage(error)));
      },
      (driver) async {

        signalRService.enableCreateVehicleInception();
        signalRService.enableVehicleApprovedInception();
        signalRService.enableVehicleRejectedInception();
        signalRService.enableVehicleDocumentApproved();
        signalRService.enableVehicleDocumentRejected();

        vehicle.vehicleId = driver.vehicleId;
        if (driver.status == 2 || driver.status == 8) {
          isStepsLocked = false;
          StepsCache.saveIsStepsLocked(isStepsLocked);
        } else {
          isStepsLocked = true;
          StepsCache.saveIsStepsLocked(isStepsLocked);
        }

        if (driver.status == 6 || driver.status == 7) {
          resetVehicleData();
        }

        driverStatus = driver.status;
        DriverCache.saveStatus(driver.status);

        inceptionDate = driver.inspectorDate;

        emit(SuccessGetCurrentDriver());
      },
    );
  }

  Future<void> _setupSignalRListeners() async {
    await signalRService.initSignalR();
    _inspectionCreatedSub = signalRService.onVehicleInspectionCreated.listen((inspection) {
      add(VehicleInspectionCreatedEvent(inspection));
    });
    _inspectionApprovedSub = signalRService.onVehicleInspectionApproved.listen((inspection) {
      add(VehicleInspectionApprovedEvent(inspection));
    });
    _inspectionRejectedSub = signalRService.onVehicleInspectionRejected.listen((inspection) {
      add(VehicleInspectionRejectedEvent(inspection));
    });
    _documentRejectedSub = signalRService.onVehicleDocumentRejected.listen((doc) {
      add(VehicleDocumentRejectedEvent(doc));
    });
    _documentApprovedSub = signalRService.onVehicleDocumentsApproved.listen((doc) {
      add(VehicleDocumentApprovedEvent(doc));
    });
  }

  Future<void> ensureSignalRListeners() async {
    // تأكد أن الاتصال موجود
    if (!signalRService.isConnected) {
      await signalRService.initSignalR();
    }

    await _cancelSignalRListeners();

    // Listen لكل الأحداث
    _inspectionCreatedSub = signalRService.onVehicleInspectionCreated.listen((inspection) {
      add(VehicleInspectionCreatedEvent(inspection));
    });

    _inspectionApprovedSub = signalRService.onVehicleInspectionApproved.listen((inspection) {
      add(VehicleInspectionApprovedEvent(inspection));
    });

    _inspectionRejectedSub = signalRService.onVehicleInspectionRejected.listen((inspection) {
      add(VehicleInspectionRejectedEvent(inspection));
    });

    _documentRejectedSub = signalRService.onVehicleDocumentRejected.listen((doc) {
      add(VehicleDocumentRejectedEvent(doc));
    });

    _documentApprovedSub = signalRService.onVehicleDocumentsApproved.listen((doc) {
      add(VehicleDocumentApprovedEvent(doc));
    });
  }

  Future<void> _cancelSignalRListeners() async {
    await _inspectionCreatedSub?.cancel();
    await _inspectionApprovedSub?.cancel();
    await _inspectionRejectedSub?.cancel();
    await _documentRejectedSub?.cancel();
    await _documentApprovedSub?.cancel();
  }

  void monitorSignalRConnection() {

    Timer.periodic(Duration(seconds: 10), (timer) async {
      if (!signalRService.isConnected) {
        await ensureSignalRListeners();
      } else {
        add(GetCurrentDriverEvent());
      }
    });
  }



  Future<void> resetVehicleData() async {
   // _cancelSignalRListeners();

    // Clear caches
    await VehicleDraftService.clear();
    StepsCache.clearAll();
    DriverCache.clear();

    vehicle = VehicleEntity.empty();

    vehicleManufacturer = null;
    vehicleType = null;
    vehicleModel = null;

    vehicleColorController.clear();
    vehicleNumberController.clear();
    vehicleStructureNumController.clear();
    manufactureYearController.clear();
    vehicleFormNumber.clear();
  }

  void _lockStepEvent(LockStepsEvent event, Emitter<VehicleStates> emit) {
    isStepsLocked = true;
    StepsCache.saveIsStepsLocked(isStepsLocked);
    emit(StepsLockedState());
  }

  void _updateVehicleInfo(
    UpdateVehicleEvent event,
    Emitter<VehicleStates> emit,
  ) async {
    vehicle = event.vehicle;
    await VehicleDraftService.update(vehicle);
    emit(VehicleUpdatedState());
  }

  Future<void> _restoreDraft() async {
    final draft = VehicleDraftService.current;

    vehicle = draft;

    vehicleManufacturer = draft.vehicleManufacturerId;
    if (vehicleManufacturer != null) {
      add(GetAllModelsEvent(vehicleManufacturer!));
    }

    vehicleType = draft.vehicleTypeId;

    vehicleColorController.text = draft.color ?? '';
    vehicleNumberController.text = draft.vehicleNumber ?? '';
    vehicleStructureNumController.text = draft.vinNumber ?? '';
    manufactureYearController.text = manufactureYearController.text = draft.year ?? '';
    vehicleFormNumber.text = draft.isTimaraNumber ?? '';

    activeStep = StepsCache.getLastStep();

    emit(VehicleDraftRestoredState());
  }

  //realTime Handlers

  void _onInspectionCreated(
    VehicleInspectionCreatedEvent event,
    Emitter<VehicleStates> emit,
  ) {
    vehicleDriverRequest = event.inspection;
    if(event.inspection.driverStatus!=null) {
      driverStatus = VehicleMapperHelper.mapDriverStatusStringToInt(
        event.inspection.driverStatus!,
      );
    }
    inceptionDate = event.inspection.inspectionDate;
    print('////////////////////////////////////');
    print(event.inspection.toJson());
    DriverCache.saveStatus(driverStatus);
    emit(VehicleInspectionCreatedState(event.inspection));
  }

  void _onInspectionApproved(
    VehicleInspectionApprovedEvent event,
    Emitter<VehicleStates> emit,
  ) {
    vehicleInceptionState = event.inspection;
    driverStatus = VehicleMapperHelper.mapDriverStatusStringToInt(
      event.inspection.driverStatus,
    );
    DriverCache.saveStatus(driverStatus);
    resetVehicleData();
    print('////////////////////////////////////');
    print(event.inspection.toJson());

    emit(VehicleInspectionApprovedState(event.inspection));
  }

  void _onInspectionRejected(
    VehicleInspectionRejectedEvent event,
    Emitter<VehicleStates> emit,
  ) {
    vehicleInceptionState = event.inspection;
    driverStatus = VehicleMapperHelper.mapDriverStatusStringToInt(
      event.inspection.driverStatus,
    );
    DriverCache.saveStatus(driverStatus);
    resetVehicleData();
    emit(VehicleInspectionRejectedState(event.inspection));
    print(event.inspection.toJson());

  }

  void _onDocumentRejected(
    VehicleDocumentRejectedEvent event,
    Emitter<VehicleStates> emit,
  ) {
    vehicleDocumentState = event.document;
    isStepsLocked = false;
    StepsCache.saveIsStepsLocked(isStepsLocked);
    driverStatus = VehicleMapperHelper.mapDriverStatusStringToInt(
      event.document.driverStatus,
    );
    DriverCache.saveStatus(driverStatus);
    print(event.document.toJson());

    emit(
      VehicleDocumentRejectedState(
        VehicleDocument(
          documentUrl: event.document.documentUrl ?? '',
          documentType: event.document.documentType,
          vehicleId:  event.document.vehicleId,
        ),
      ),
    );
  }

  void _onDocumentApproved(
    VehicleDocumentApprovedEvent event,
    Emitter<VehicleStates> emit,
  ) {
    vehicleDocumentState = event.document;
    driverStatus = VehicleMapperHelper.mapDriverStatusStringToInt(event.document.driverStatus,);
    print(event.document.toJson());
    DriverCache.saveStatus(driverStatus);
    emit(VehicleDocumentApprovedState(event.document));
  }

  @override
  Future<void> close() async {
    await _cancelSignalRListeners();
    await resetVehicleData();
    return super.close();
  }
}


