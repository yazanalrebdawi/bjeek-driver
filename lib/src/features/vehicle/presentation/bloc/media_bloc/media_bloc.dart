import 'dart:io';
import 'package:driver_app/src/features/vehicle/domain/use_case/vehicle_usecase.dart';
import 'package:driver_app/src/features/vehicle/presentation/bloc/media_bloc/media_events.dart';
import 'package:driver_app/src/features/vehicle/presentation/bloc/media_bloc/media_states.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:image_picker/image_picker.dart';
import 'package:network/network_exception/network_exceptions.dart';
import 'package:path_provider/path_provider.dart';
import '../../../../../core/helpers/maps_helper.dart';
import '../../../data/models/vehicle_document.dart';
import '../../../domain/entity/vehicle_entity.dart';
import '../../service/mapper_helper.dart';
import '../../service/vehicle_service.dart';

class MediaBloc extends Bloc<MediaEvents, MediaStates> {
  VehicleUseCase vehicleUseCase;

  MediaBloc({required this.vehicleUseCase}) : super(InitMediaStates()) {
    on<UploadVehicleImageEvent>(_uploadVehicleImage);
    on<UploadVehicleImagesListEvent>(_uploadMultipleVehicleImages);
    on<GetFilteredDocuments>(_getFilteredDocs);
    on<GetRejectedDocuments>(_getRejectedDocs);
    on<AddRejectedDocsEvent>(_addRejectedDoc);

    _restoreImages();
  }

  static MediaBloc get(context) => BlocProvider.of(context);

  final ImagePicker picker = ImagePicker();

  List<VehicleDocument> documentsList = [];

  Map<VehicleDocumentType, File?> imageFiles = {};
  Map<VehicleDocumentType, String?> imageUrls = {};

  List<VehicleDocument> rejectedDocumentsList = [];


  ////---------------------Upload Image -------------------------

  Future<File?> pickImage() async {
    final pickedFile = await picker.pickImage(
      source: ImageSource.gallery,
      imageQuality: 85,
    );

    if (pickedFile == null) return null;

    final tempFile = File(pickedFile.path);
    final permanentFile = await saveImagePermanently(tempFile);

    return permanentFile;
  }

  Future<void> _uploadVehicleImage(
    UploadVehicleImageEvent event,
    Emitter<MediaStates> emit,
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
    Emitter<MediaStates> emit,
  ) async {
    final filesToUpload = imageFiles.entries
        .where((entry) => entry.value != null)
        .map((entry) => entry.value!)
        .toList();

    if (filesToUpload.isEmpty) return;

    emit(LoadingUploadImagesState());

    final result = await vehicleUseCase.uploadListOfMedia(
      files: filesToUpload,
      entityName: "vehicle_documents",
    );
    result.fold(
      (error) {
        emit(
          ErrorUploadImagesState(
            message: NetworkExceptions.getErrorMessage(error),
          ),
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

  Future<void> _restoreImages() async {
    final draft = VehicleDraftService.current;

    documentsList = List.from(draft.documents ?? []);

    imageFiles = VehicleMapperHelper.mapDocumentsToImageFiles(documentsList);

    emit(ImagesDraftRestoredState());
  }

  Future<File> saveImagePermanently(File image) async {
    final dir = await getApplicationDocumentsDirectory();
    final newPath = '${dir.path}/${DateTime.now().millisecondsSinceEpoch}.jpg';

    return image.copy(newPath);
  }

  void onUploadImage({required VehicleDocumentType type}) async {
    final file = await pickImage();
    if (file == null) return;

    imageFiles[type] = file;

    documentsList.removeWhere((d) => d.documentType == type.index);

    documentsList.add(
      VehicleDocument(documentUrl: file.path, documentType: type.index),
    );

    VehicleDraftService.update(
      VehicleDraftService.current.copyWith(documents: documentsList),
    );

    emit(RefreshImagesState());
  }

  void _getFilteredDocs(
    GetFilteredDocuments event,
    Emitter<MediaStates> emit,
  ) async {
    emit(LoadingGetFilteredDocsState());
    final result = await vehicleUseCase.getFilteredDocuments(
      documentState: event.documentState,
      vehicleId: event.vehicleId,
      pageSize: event.pageSize,
      pageNumber: event.pageNumber,
      keyword: event.keyword,
    );

    result.fold(
      (error) {
        emit(
          ErrorFilteredDocsState(
            message: NetworkExceptions.getErrorMessage(error),
          ),
        );
      },
      (list) {
        documentsList = list.items;
        if (documentsList.isNotEmpty) {
          imageUrls = VehicleMapperHelper.mapDocumentsToImageUrls(
            documentsList,
          );
        }
        emit(SuccessFilteredDocsState());
      },
    );
  }

  void _getRejectedDocs(
    GetRejectedDocuments event,
    Emitter<MediaStates> emit,
  ) async {
    emit(LoadingGetRejectedDocsState());
    final result = await vehicleUseCase.getFilteredDocuments(
      documentState: event.documentState,
      vehicleId: event.vehicleId,
      pageSize: event.pageSize,
      pageNumber: event.pageNumber,
      keyword: event.keyword,
    );
    result.fold(
      (error) {
        emit(
          ErrorGetRejectedDocsState(
            message: NetworkExceptions.getErrorMessage(error),
          ),
        );
      },
      (list) {
        rejectedDocumentsList=list.items;
        emit(SuccessGetRejectedDocsState());
      },
    );
  }

  void _addRejectedDoc(AddRejectedDocsEvent event, Emitter<MediaStates> emit)async{
    rejectedDocumentsList
        .removeWhere((d) => d.documentType == event.newDoc.documentType);

    rejectedDocumentsList.add(event.newDoc);
    emit(AddRejectedDocState());
  }

  void resetImages() {
    documentsList.clear();
    imageFiles.clear();
    imageUrls.clear();
    rejectedDocumentsList.clear();
  }

  @override
  Future<void> close() {
    resetImages();
    return super.close();
  }

  bool isDocumentRejected(VehicleDocumentType type) {
    return rejectedDocumentsList.any((d) => d.documentType == type.index);
  }

  VehicleDocument? rejectedDocumentByType(VehicleDocumentType type) {
    try {
      return rejectedDocumentsList
          .firstWhere((d) => d.documentType == type.index);
    } catch (_) {
      return null;
    }
  }




}


