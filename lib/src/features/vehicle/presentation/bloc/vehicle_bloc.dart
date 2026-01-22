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
import '../../data/models/bank_model.dart';
import '../../data/models/vehicle.dart';
import '../../data/models/vehicle_manufacturer.dart';
import '../../data/models/vehicle_model.dart';
import '../../data/models/vehicle_type.dart';
import '../../domain/use_case/vehicle_usecase.dart';

class VehicleBloc extends Bloc<VehicleEvents, VehicleStates> {
  VehicleUseCase vehicleUseCase;

  VehicleBloc(this.vehicleUseCase) : super(InitVehicleState()) {
    on<ChangeStepEvent>(changeStep);
    on<GetAllBrandsEvent>(_getAllBrands);
    on<GetAllModelsEvent>(_getAllModels);
    on<GetAllTypesEvent>(_getAllTypes);
    on<CreateVehicleEvent>(_createVehicle);
    on<UploadVehicleImageEvent>(_uploadVehicleImage);

    on<GetAllBanksEvent>(_getAllBanks);
    on<CreatePaymentAccountEvent>(_createPaymentAccount);
    on<ResetVehicleEvent>(_resetVehicleData);

    on<LockStepsEvent>(_lockStepEvent);
  }

  static VehicleBloc get(context) => BlocProvider.of(context);

  Vehicle? vehicle;

  int lastCompleteStep = -1;
  int activeStep = 0;
  final totalStep = 4;
  bool isStepsLocked  = false;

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

  final ImagePicker picker = ImagePicker();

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

  changeStep(ChangeStepEvent event, Emitter<VehicleStates> emit) {
    activeStep = event.index;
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


      },
    );
  }

  void _resetVehicleData(ResetVehicleEvent event, Emitter<VehicleStates> emit) {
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
    isStepsLocked=true;
    emit(StepsLockedState());
  }

}
