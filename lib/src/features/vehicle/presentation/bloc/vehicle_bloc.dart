import 'dart:async';
import 'dart:io';
import 'package:driver_app/src/features/vehicle/data/models/payment_account.dart';
import 'package:driver_app/src/features/vehicle/data/models/vehicle_document.dart';
import 'package:driver_app/src/features/vehicle/presentation/bloc/vehicle_events.dart';
import 'package:driver_app/src/features/vehicle/presentation/bloc/vehicle_states.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:image_picker/image_picker.dart';
import 'package:network/network_exception/network_exceptions.dart';
import '../../../../core/helpers/maps_helper.dart';
import '../../../trip/presentation/service/signalr_service.dart';
import '../../data/models/bank_model.dart';
import '../../data/models/create_vehicle_inspection.dart';
import '../../data/models/vehicle.dart';
import '../../data/models/vehicle_document_state.dart';
import '../../data/models/vehicle_inception_state.dart';
import '../../data/models/vehicle_manufacturer.dart';
import '../../data/models/vehicle_model.dart';
import '../../data/models/vehicle_type.dart';
import '../../domain/use_case/vehicle_usecase.dart';
import '../service/cached_steps.dart';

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
    _inspectionCreatedSub = signalRService.onVehicleInspectionCreated.listen((
      inspection,
    ) {
      add(VehicleInspectionCreatedEvent(inspection));
    });

    _inspectionApprovedSub = signalRService.onVehicleInspectionApproved.listen((
      inspection,
    ) {
      add(VehicleInspectionApprovedEvent(inspection));
    });

    _inspectionRejectedSub = signalRService.onVehicleInspectionRejected.listen((
      inspection,
    ) {
      add(VehicleInspectionRejectedEvent(inspection));
    });

    _documentRejectedSub = signalRService.onVehicleDocumentRejected.listen((
      doc,
    ) {
      add(VehicleDocumentRejectedEvent(doc));
    });

    _documentApprovedSub = signalRService.onVehicleDocumentsApproved.listen((
      doc,
    ) {
      add(VehicleDocumentApprovedEvent(doc));
    });

    //////////////////////////////////
    on<ChangeStepEvent>(changeStep);
    on<GetAllBrandsEvent>(_getAllBrands);
    on<GetAllModelsEvent>(_getAllModels);
    on<GetAllTypesEvent>(_getAllTypes);
    on<CreateVehicleEvent>(_createVehicle);
    on<UploadVehicleImageEvent>(_uploadVehicleImage);
    on<UploadVehicleImagesListEvent>(_uploadMultipleVehicleImages);

    on<GetAllBanksEvent>(_getAllBanks);
    on<CreatePaymentAccountEvent>(_createPaymentAccount);
    on<ResetVehicleEvent>(_resetVehicleData);

    on<LockStepsEvent>(_lockStepEvent);
    on<GetCurrentDriverEvent>(_getCurrentDriver);

    on<VehicleInspectionCreatedEvent>(_onInspectionCreated);
    on<VehicleInspectionApprovedEvent>(_onInspectionApproved);
    on<VehicleInspectionRejectedEvent>(_onInspectionRejected);
    on<VehicleDocumentRejectedEvent>(_onDocumentRejected);
    on<VehicleDocumentApprovedEvent>(_onDocumentApproved);

    _setActiveStep();
  }

  static VehicleBloc get(context) => BlocProvider.of(context);

  Vehicle? vehicle;

  int lastCompleteStep = -1;
  int activeStep = 0;
  final totalStep = 4;
  bool isStepsLocked = false;
  int driverStatus = -1;
  DateTime ? inceptionDate;


  String? vehicleManufacturer;
  String? vehicleType;
  String? vehicleModel;
  String? bankName;

  final TextEditingController vehicleColorController = TextEditingController();
  final TextEditingController vehicleNumberController = TextEditingController();
  final TextEditingController vehicleStructureNumController =
  TextEditingController();
  final TextEditingController manufactureYearController =
      TextEditingController();
  final TextEditingController vehicleFormNumber = TextEditingController();
  final TextEditingController accountHolderNameController =
      TextEditingController();
  final TextEditingController ibanNumberController = TextEditingController();

  List<VehicleBrand> brandsList = [];
  List<VehicleModel> modelsList = [];
  List<VehicleType> typesList = [];
  List<VehicleDocument> documentsList = [];
  List<BankModel> banksList = [];

  Map<VehicleDocumentType, File?> imageFiles = {};

  VehicleDriverRequestModel? vehicleDriverRequest;

  VehicleDocumentState? vehicleDocumentState;
  VehicleInceptionState? vehicleInceptionState;

  final ImagePicker picker = ImagePicker();

  void _setActiveStep() async {
    activeStep = await StepsCache.getLastStep();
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
        documents: documentsList,
      ),
    );

    result.fold(
      (error) =>
          emit(ErrorCreateVehicle(NetworkExceptions.getErrorMessage(error))),
      (_) => emit(SuccessCreateVehicle()),
    );
  }

  changeStep(ChangeStepEvent event, Emitter<VehicleStates> emit)async {
    activeStep = event.index;
    await StepsCache.saveLastStep(activeStep);

    emit(ChangeStepState());
  }

  ////---------------------Upload Image -------------------------

  Future<File?> pickImage() async {
    final pickedFile = await picker.pickImage(
      source: ImageSource.gallery,
      imageQuality: 85,
    );

    if (pickedFile == null) return null;

    final file = File(pickedFile.path);

    return file;
  }

  Future<void> _uploadVehicleImage(
    UploadVehicleImageEvent event,
    Emitter<VehicleStates> emit,
  ) async {
    final file = await pickImage();
    if (file == null) return;

    imageFiles[event.type] = file;
    emit(RefreshImagesState());

    emit(LoadingUploadImageState(event.type));

    final result = await vehicleUseCase.uploadImage(
      file: file,
      entityName: file.path.split('/').last,
    );

    result.fold(
      (error) {
        emit(
          ErrorUploadImageState(
            type: event.type,
            message: NetworkExceptions.getErrorMessage(error),
          ),
        );
      },
      (media) {
        documentsList.removeWhere((d) => d.documentType == event.type.index);

        documentsList.add(
          VehicleDocument(
            documentUrl: media.path,
            documentType: event.type.index,
          ),
        );

        emit(SuccessUploadImageState(type: event.type, url: media.path));
      },
    );
  }

  Future<void> _uploadMultipleVehicleImages(
    UploadVehicleImagesListEvent event,
    Emitter<VehicleStates> emit,
  ) async {
    final filesToUpload = imageFiles.entries
        .where((entry) => entry.value != null)
        .map((entry) => entry.value!)
        .toList();

    if (filesToUpload.isEmpty) return;

    emit(LoadingUploadImagesState());

    final result = await vehicleUseCase.uploadListOfMedia(files: filesToUpload, entityName: "vehicle_documents",);

    result.fold(
      (error) {
        emit(
          ErrorUploadImagesState(message: NetworkExceptions.getErrorMessage(error),),
        );
      },
      (mediaResponse) {
        int i = 0;
        imageFiles.forEach((docType, file) {
          if (file != null && i < mediaResponse.length) {
            final mediaItem = mediaResponse[i];
            documentsList.removeWhere((d) => d.documentType == docType.index);
            documentsList.add(
              VehicleDocument(
                documentUrl: mediaItem.path,
                documentType: docType.index,
              ),
            );
            i++;
          }
        });

        emit(SuccessUploadImagesState());
      },
    );
  }

  //------------------get all banks-------------

  Future<void> _getAllBanks(
    GetAllBanksEvent event,
    Emitter<VehicleStates> emit,
  ) async {
    emit(LoadingGetAllBanks());

    final result = await vehicleUseCase.getALlBanks(keyword: event.keyword);

    result.fold(
      (error) {
        emit(ErrorGetAllBanks(NetworkExceptions.getErrorMessage(error)));
      },
      (banks) {
        banksList = banks;
        emit(SuccessGetAllBanks(banks));
      },
    );
  }

  Future<void> _createPaymentAccount(
    CreatePaymentAccountEvent event,
    Emitter<VehicleStates> emit,
  ) async {
    emit(LoadingCreatePaymentAccount());

    final result = await vehicleUseCase.createPaymentAccount(
      model: PaymentAccountModel(
        iban: ibanNumberController.text,
        accountHolderName: accountHolderNameController.text,
        bankId: bankName!,
      ),
    );

    result.fold(
      (error) {
        emit(
          ErrorCreatePaymentAccount(NetworkExceptions.getErrorMessage(error)),
        );
      },
      (_) {
        emit(SuccessCreatePaymentAccount());
        add(LockStepsEvent());
        add(GetCurrentDriverEvent());
      },
    );
  }

  Future<void> _getCurrentDriver(
    GetCurrentDriverEvent event,
    Emitter<VehicleStates> emit,
  ) async {
    await signalRService.initSignalR();

    emit(LoadingGetCurrentDriver());

    final result = await vehicleUseCase.getCurrentDriver();
    result.fold(
      (error) {
        emit(ErrorGetCurrentDriver(NetworkExceptions.getErrorMessage(error)));
      },
      (driver) async {
        if (driver.status == 2 || driver.status == 8) {
          isStepsLocked = false;
          StepsCache.saveIsStepsLocked(isStepsLocked);
        } else {
          isStepsLocked = true;
          StepsCache.saveIsStepsLocked(isStepsLocked);
        }

        driverStatus = driver.status;
        inceptionDate = driver.inspectorDate;

        signalRService.enableCreateVehicleInception();
        signalRService.enableVehicleApprovedInception();
        signalRService.enableVehicleRejectedInception();

        signalRService.enableVehicleDocumentApproved();
        signalRService.enableVehicleDocumentRejected();

        emit(SuccessGetCurrentDriver());
      },
    );
  }

  void _resetVehicleData(ResetVehicleEvent event, Emitter<VehicleStates> emit) async{
    vehicleManufacturer = null;
    vehicleType = null;
    vehicleModel = null;
    bankName = null;

    vehicleColorController.clear();
    vehicleNumberController.clear();
    vehicleStructureNumController.clear();
    manufactureYearController.clear();
    vehicleFormNumber.clear();
    ibanNumberController.clear();
    accountHolderNameController.clear();

    documentsList.clear();
    imageFiles.clear();
  }

  void _lockStepEvent(LockStepsEvent event, Emitter<VehicleStates> emit) {
    isStepsLocked = true;
    StepsCache.saveIsStepsLocked(isStepsLocked);
    emit(StepsLockedState());
  }

  //realTime Handlers

  void _onInspectionCreated(
    VehicleInspectionCreatedEvent event,
    Emitter<VehicleStates> emit,
  ) {
    vehicleDriverRequest = event.inspection;
    driverStatus = mapDriverStatusStringToInt(event.inspection.driverStatus);
    inceptionDate = event.inspection.inspectionDate;
    emit(VehicleInspectionCreatedState(event.inspection));
  }

  void _onInspectionApproved(
    VehicleInspectionApprovedEvent event,
    Emitter<VehicleStates> emit,
  ) {
    vehicleInceptionState = event.inspection;
    driverStatus = mapDriverStatusStringToInt(event.inspection.driverStatus);
    emit(VehicleInspectionApprovedState(event.inspection));
  }

  void _onInspectionRejected(
    VehicleInspectionRejectedEvent event,
    Emitter<VehicleStates> emit,
  ) {
    vehicleInceptionState = event.inspection;
    driverStatus = mapDriverStatusStringToInt(event.inspection.driverStatus);
    emit(VehicleInspectionRejectedState(event.inspection));
  }

  void _onDocumentRejected(
    VehicleDocumentRejectedEvent event,
    Emitter<VehicleStates> emit,
  ) {
    vehicleDocumentState = event.document;
    isStepsLocked = false;
    StepsCache.saveIsStepsLocked(isStepsLocked);
    driverStatus = mapDriverStatusStringToInt(event.document.driverStatus);
    emit(VehicleDocumentRejectedState(event.document));
  }

  void _onDocumentApproved(
    VehicleDocumentApprovedEvent event,
    Emitter<VehicleStates> emit,
  ) {
    vehicleDocumentState = event.document;
    driverStatus = mapDriverStatusStringToInt(event.document.driverStatus);
    emit(VehicleDocumentApprovedState(event.document));
  }
}

int mapDriverStatusStringToInt(String status) {
  final entry = MapsHelper.driverStatusMap.entries.firstWhere(
    (element) => element.value.toLowerCase() == status.toLowerCase(),
    orElse: () => MapEntry(-1, 'Unknown'),
  );
  return entry.key;
}
