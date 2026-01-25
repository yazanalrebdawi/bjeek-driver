import 'package:driver_app/bjeek_app.dart';
import 'package:driver_app/src/core/dependency_injection/service_locator.dart';
import 'package:driver_app/src/core/domain/local_data_source/hive_service.dart';
import 'package:driver_app/src/core/observers/bloc_observer.dart';
import 'package:driver_app/src/core/utils/prints.dart';
import 'package:driver_app/src/features/auth/data/data_source/local_data_source.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:geolocator/geolocator.dart';
import 'package:hive/hive.dart';
import 'package:hive_flutter/hive_flutter.dart';
import '../notification_service.dart';

import 'firebase_options.dart';

void main() async {
  await initApp();
   runApp(BjeekApp.instance);
}

Future<void> initApp() async {
  WidgetsFlutterBinding.ensureInitialized();

  await Hive.initFlutter();
  await HiveService.init();

  await dotenv.load(fileName: '.env');
  await initDependencies();
  try {
    if (!await Geolocator.isLocationServiceEnabled()) {
      await Geolocator.openLocationSettings();
    }

    LocationPermission permission = await Geolocator.checkPermission();
    if (permission == LocationPermission.denied) {
      permission = await Geolocator.requestPermission();
    }

    if (permission == LocationPermission.denied ||
        permission == LocationPermission.deniedForever) {
      throw Exception('Location permission denied');
    }
  } catch (e) {
    printRed('========== error $e');
  }
  await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);
  FirebaseMessaging.onBackgroundMessage(firebaseMessagingBackgroundHandler);
  await NotificationService.instance.initialize();
  print(await NotificationService.instance.getFcmToken());
  Bloc.observer = MyBlocObserver();
}
