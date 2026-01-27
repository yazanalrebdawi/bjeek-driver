import 'package:bot_toast/bot_toast.dart';
import 'package:driver_app/src/core/dependency_injection/service_locator.dart';
import 'package:driver_app/src/core/routes/routes_config.dart';
import 'package:driver_app/src/core/theme/theme.dart';
import 'package:driver_app/src/core/utils/translation_loader.dart';
import 'package:driver_app/src/core/utils/prints.dart';
import 'package:driver_app/src/features/auth/data/data_source/local_data_source.dart';
import 'package:driver_app/src/features/trip/presentation/service/signalr_service.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:signalr_netcore/signalr_client.dart';

class BjeekApp extends StatefulWidget {
  static const instance = BjeekApp._();
  const BjeekApp._();
  
  @override
  State<BjeekApp> createState() => _BjeekAppState();
}

class _BjeekAppState extends State<BjeekApp> with WidgetsBindingObserver {
  SignalRService? _signalRService;
  bool _isInitialized = false;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this);
    _initializeSignalR();
  }

  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);
    super.dispose();
  }

  Future<void> _initializeSignalR() async {
    try {
      printBlue('BjeekApp: Getting SignalR service instance...');
      _signalRService = di<SignalRService>();
      
      // Check if user is authenticated before initializing
      final authLocalDataSource = di<AuthLocalDataSource>();
      final token = await authLocalDataSource.getAccessToken();
      
      if (token == null || token.isEmpty) {
        printBlue('BjeekApp: No auth token found, SignalR will be initialized when user goes online');
        return;
      }
      
      // Only initialize if not already initialized and connected
      if (!_signalRService!.hasConnection || !_signalRService!.isConnected) {
        printBlue('BjeekApp: Initializing SignalR connection...');
        await _signalRService!.initSignalR();
        _signalRService!.enableRequestListening();
        _isInitialized = true;
        printGreen('BjeekApp: SignalR initialized and running');
      } else {
        printGreen('BjeekApp: SignalR already initialized and connected');
        _isInitialized = true;
      }
    } catch (e) {
      printRed('BjeekApp: Error initializing SignalR: $e');
    }
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    super.didChangeAppLifecycleState(state);
    
    if (_signalRService == null) {
      _signalRService = di<SignalRService>();
    }
    
    switch (state) {
      case AppLifecycleState.resumed:
        printGreen('BjeekApp: App resumed - ensuring SignalR is connected');
        _ensureSignalRConnected();
        break;
      case AppLifecycleState.paused:
        printBlue('BjeekApp: App paused - keeping SignalR connected in background');
        // Keep SignalR connected - don't disconnect
        // Ensure it stays connected even in background
        _ensureSignalRConnected();
        break;
      case AppLifecycleState.inactive:
        printBlue('BjeekApp: App inactive - keeping SignalR connected');
        // Keep SignalR connected
        _ensureSignalRConnected();
        break;
      case AppLifecycleState.detached:
        printBlue('BjeekApp: App detached - SignalR will be cleaned up');
        // App is being closed, SignalR will be disposed naturally
        // Don't stop SignalR here - let it be cleaned up naturally
        break;
      case AppLifecycleState.hidden:
        printBlue('BjeekApp: App hidden - keeping SignalR connected');
        // Keep SignalR connected
        _ensureSignalRConnected();
        break;
    }
  }

  Future<void> _ensureSignalRConnected() async {
    try {
      if (_signalRService == null) {
        await _initializeSignalR();
        return;
      }
      
      // Use the ensureConnected method from SignalRService
      await _signalRService!.ensureConnected();
      _signalRService!.enableRequestListening();
    } catch (e) {
      printRed('BjeekApp: Error ensuring SignalR connection: $e');
    }
  }

  @override
  Widget build(BuildContext context) {
    return EasyLocalization(
      startLocale: Locale('ar'),
      supportedLocales: [Locale('en', 'US'), Locale('ar')],
      path: 'assets/translations',
      fallbackLocale: Locale('ar'),
      assetLoader: TranslationAssetLoader(),
      child: ScreenUtilInit(
        designSize: const Size(390, 911),
        minTextAdapt: true,
        splitScreenMode: true,
        child: Builder(
          builder: (context) {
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
