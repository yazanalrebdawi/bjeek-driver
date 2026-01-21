import 'package:netwoek/mapper/base_model.dart';

class AcceptRequestModel extends Model {
  final String driverId;
  final String rideRequestId;
  final String id;
  final String encodedPolyline;

  AcceptRequestModel({
    required this.driverId,
    required this.rideRequestId,
    required this.id,
    required this.encodedPolyline
  });

  factory AcceptRequestModel.fromJson(Map<String, dynamic> json) {
    return AcceptRequestModel(
      driverId: json['driverId']?.toString() ?? '',
      rideRequestId: json['rideRequestId']?.toString() ?? '',
      id: json['id']?.toString() ?? '',
      encodedPolyline: json['encodedPolyline']?.toString() ?? '',
    );
  }

  @override
  Model fromJson(Map<String, dynamic> json) => fromJson(json);
}
