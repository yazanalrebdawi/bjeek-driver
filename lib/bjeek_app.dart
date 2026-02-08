import 'package:bot_toast/bot_toast.dart';
import 'package:driver_app/src/core/dependency_injection/service_locator.dart';
import 'package:driver_app/src/core/routes/routes_config.dart';
import 'package:driver_app/src/core/theme/theme.dart';
import 'package:driver_app/src/core/utils/translation_loader.dart';
import 'package:driver_app/src/core/utils/prints.dart';
import 'package:driver_app/src/features/auth/data/data_source/local_data_source.dart';
import 'package:driver_app/src/features/driver/domain/usecase/driver_usecase.dart';
import 'package:driver_app/src/features/trip/presentation/service/signalr_service.dart';
import 'package:driver_app/src/features/splash/presentation/bloc/app_bloc.dart';
import 'package:driver_app/src/features/vehicle/domain/use_case/vehicle_usecase.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class BjeekApp extends StatefulWidget {
  const BjeekApp._();
  static const instance = BjeekApp._();

  @override
  State<BjeekApp> createState() => _BjeekAppState();
}

class _BjeekAppState extends State<BjeekApp> with WidgetsBindingObserver {
  SignalRService? _signalRService;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this);
    // Initialize SignalR as soon as the app starts (if token exists)
    _initializeSignalR();
  }

  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);
    super.dispose();
  }

  Future<void> _initializeSignalR() async {
    try {
      _signalRService = di<SignalRService>();

      final authLocalDataSource = di<AuthLocalDataSource>();
      final token = await authLocalDataSource.getAccessToken();

      if (token == null || token.isEmpty) {
        printBlue('BjeekApp: No auth token found. SignalR waiting for login.');
        return;
      }

      // The service now handles its own state checks and locking.
      // We can safely call this without complex if/else checks.
      await _signalRService!.initSignalR();

      // Ensure listeners are active
      _signalRService!.enableRequestListening();

      printGreen('BjeekApp: SignalR initialization requested');
    } catch (e) {
      printRed('BjeekApp: Error initializing SignalR: $e');
    }
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    super.didChangeAppLifecycleState(state);

    // Safety check: ensure we have the service instance
    _signalRService ??= di<SignalRService>();

    switch (state) {
      case AppLifecycleState.resumed:
        printGreen('BjeekApp: App resumed - verifying connection health...');
        // Safety net: Reconnect if the OS killed the socket
        _ensureSignalRConnected();
        break;
      case AppLifecycleState.paused:
        printBlue(
          'BjeekApp: App paused - SignalR staying ALIVE for navigation',
        );
        // CRITICAL: Do NOT stop SignalR here for a driver app.
        break;
      case AppLifecycleState.detached:
        printBlue('BjeekApp: App detached - SignalR will effectively die now');
        break;
      default:
        break;
    }
  }

  Future<void> _ensureSignalRConnected() async {
    try {
      if (_signalRService == null) {
        await _initializeSignalR();
        return;
      }
      // Uses the new safe connection check
      await _signalRService!.ensureConnected();
    } catch (e) {
      printRed('BjeekApp: Error ensuring SignalR connection: $e');
    }
  }

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider(
          create: (context) => AppBloc(
            vehicleUseCase: di<VehicleUseCase>(),
            driverUsecase: di<DriverUsecase>(),
          ),
        ),
      ],
      child: EasyLocalization(
        startLocale: const Locale('ar'),
        supportedLocales: const [Locale('en', 'US'), Locale('ar')],
        path: 'assets/translations',
        fallbackLocale: const Locale('ar'),
        assetLoader: TranslationAssetLoader(),
        child: ScreenUtilInit(
          designSize: const Size(390, 911),
          minTextAdapt: true,
          splitScreenMode: true,
          builder: (context, child) {
            return MaterialApp.router(
              builder: BotToastInit(),
              theme: AppTheme.lightTheme(),
              debugShowCheckedModeBanner: false,
              title: 'Bjeek App',
              routerConfig: AppRoutes.configs,
              localizationsDelegates: context.localizationDelegates,
              supportedLocales: context.supportedLocales,
              locale: context.locale,
            );
          },
        ),
      ),
    );
  }
}
