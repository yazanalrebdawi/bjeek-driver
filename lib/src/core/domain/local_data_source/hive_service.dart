import 'package:driver_app/src/features/vehicle/domain/entity/vehicle_entity.dart';
import 'package:hive_flutter/adapters.dart';

import '../../../features/vehicle/data/models/vehicle.dart';
import '../../../features/vehicle/data/models/vehicle_document.dart';
import '../../../features/vehicle/domain/entity/vehicle_draft_document.dart';


class HiveService{

  static late Box appBox;
  static late Box stepsBox;
  static late Box<VehicleEntity> vehicleBox;



  static Future<void> init() async {


    Hive.registerAdapter(VehicleEntityAdapter());
    Hive.registerAdapter(VehicleDocumentAdapter());
    Hive.registerAdapter(VehicleDraftDocumentAdapter());

    appBox   = await Hive.openBox('appBox');
    stepsBox = await Hive.openBox('stepsBox');
    vehicleBox= await Hive.openBox('vehicleBox');



  }

  static Future<void> delete() async {
    await appBox.clear();
    await stepsBox.clear();
  }






}