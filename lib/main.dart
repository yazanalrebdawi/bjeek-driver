import 'package:driver_app/src/core/common/bjeek_app.dart';
import 'package:driver_app/src/core/di/service_locator.dart';
import 'package:flutter/material.dart';

void main() async {
  await initApp();
  runApp(BjeekApp.instance);
}

Future<void> initApp() async {
  WidgetsFlutterBinding.ensureInitialized();
  await initDependencies();
}
