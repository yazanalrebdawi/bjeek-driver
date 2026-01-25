import '../../../../../core/helpers/maps_helper.dart';

abstract class MediaStates {}


class InitMediaStates extends MediaStates {}



//--------------------- Upload Image --------------------

class LoadingUploadImageState extends MediaStates {
  final VehicleDocumentType type;
  LoadingUploadImageState(this.type);
}

class SuccessUploadImageState extends MediaStates {
  final VehicleDocumentType type;
  final String url;
  SuccessUploadImageState({required this.type, required this.url});
}

class ErrorUploadImageState extends MediaStates {
  final VehicleDocumentType type;
  final String message;
  ErrorUploadImageState({required this.type, required this.message});
}

class RefreshImagesState extends MediaStates {}


class LoadingUploadImagesState extends MediaStates {}

class ErrorUploadImagesState extends MediaStates {
  final String message;
  ErrorUploadImagesState({ required this.message});
}

class SuccessUploadImagesState extends MediaStates {}


class ImagesDraftRestoredState extends MediaStates {}


class ResetImagesState extends MediaStates {}

