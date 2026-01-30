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


//--------------------- Upload Multiple Images --------------------


class LoadingUploadImagesState extends MediaStates {}

class ErrorUploadImagesState extends MediaStates {
  final String message;
  ErrorUploadImagesState({ required this.message});
}

class SuccessUploadImagesState extends MediaStates {}


class ImagesDraftRestoredState extends MediaStates {}

class RefreshImagesState extends MediaStates {}

class ResetImagesState extends MediaStates {}


//--------------------- GetFilter Document Images ----------------

class LoadingGetFilteredDocsState extends MediaStates {}

class ErrorFilteredDocsState extends MediaStates {
  final String message;
  ErrorFilteredDocsState({ required this.message});
}

class SuccessFilteredDocsState extends MediaStates {}



//--------------------- Get Rejected Document Images ----------------

class LoadingGetRejectedDocsState extends MediaStates {}

class ErrorGetRejectedDocsState extends MediaStates {
  final String message;
  ErrorGetRejectedDocsState({ required this.message});
}

class SuccessGetRejectedDocsState extends MediaStates {}

class AddRejectedDocState extends MediaStates {}




//--------------------- Resubmit Document  ----------------

class LoadingResubmitDocsState extends MediaStates {}

class ErrorResubmitDocsState extends MediaStates {
  final String message;
  ErrorResubmitDocsState({ required this.message});
}

class SuccessResubmitDocsState extends MediaStates {}





