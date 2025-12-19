import 'package:driver_app/src/core/common/bjeek_app.dart';
import 'package:driver_app/src/core/di/service_locator.dart';
import 'package:flutter/material.dart';

void main() async {
  initApp();
  runApp(BjeekApp.instance);
}

void initApp() async {
  WidgetsFlutterBinding.ensureInitialized();
  initDependencies();
}
