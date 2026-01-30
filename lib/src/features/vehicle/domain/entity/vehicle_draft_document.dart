import 'package:hive/hive.dart';

part 'vehicle_draft_document.g.dart';

@HiveType(typeId: 3)
class VehicleDraftDocument {
  @HiveField(0)
  final int documentType;
  @HiveField(1)
  final String localPath;

  VehicleDraftDocument({
    required this.documentType,
    required this.localPath,
  });
}