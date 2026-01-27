import 'package:driver_app/src/features/vehicle/domain/entity/vehicle_entity.dart';

import '../../../../core/domain/local_data_source/hive_service.dart';

class DriverCache {
  static const _driverStatusKey = 'driver_status';

  static void saveStatus(int status) {
    HiveService.appBox.put(_driverStatusKey, status);
  }

  static int getStatus() {
    return HiveService.appBox.get(_driverStatusKey,defaultValue: -1);
  }

  static void clear() {
    HiveService.appBox.delete(_driverStatusKey);
  }
}




