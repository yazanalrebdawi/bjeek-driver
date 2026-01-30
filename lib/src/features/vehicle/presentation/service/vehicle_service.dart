import '../../../../core/domain/local_data_source/hive_service.dart';
import '../../domain/entity/vehicle_entity.dart';

class VehicleDraftService {
  static const _key = 'vehicle_draft';

  static VehicleEntity? _cached;

  static VehicleEntity get initial => VehicleEntity(
    vehicleId: null,
    vehicleModelId: null,
    vehicleTypeId: null,
    year: null,
    color: null,
    vehicleNumber: null,
    vinNumber: null,
    isTimaraNumber: null,
    draftDocuments: [],
    vehicleManufacturerId: null
  );

  static VehicleEntity get current => _cached ?? HiveService.vehicleBox.get(_key) ?? initial;

  static Future<void> update(VehicleEntity vehicle) async {
    _cached = vehicle;
    await HiveService.vehicleBox.put(_key, vehicle);
  }

  static Future<void> clear() async {
    _cached = null;
    await HiveService.vehicleBox.delete(_key);
  }
}
