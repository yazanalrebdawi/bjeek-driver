import 'package:netwoek/mapper/base_model.dart';

class AcceptRequestModel extends Model {
  final String driverId;
  final String rideRequestId;
  final String id;

  AcceptRequestModel({
    required this.driverId,
    required this.rideRequestId,
    required this.id,
  });

  factory AcceptRequestModel.fromJson(Map<String, dynamic> json) {
    return AcceptRequestModel(
      driverId: json['driverId']?.toString() ?? '',
      rideRequestId: json['rideRequestId']?.toString() ?? '',
      id: json['id']?.toString() ?? '',
    );
  }

  @override
  Model fromJson(Map<String, dynamic> json) => fromJson(json);
}
