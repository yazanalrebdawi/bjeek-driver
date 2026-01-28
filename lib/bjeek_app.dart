import 'package:bot_toast/bot_toast.dart';
import 'package:driver_app/src/core/dependency_injection/service_locator.dart';
import 'package:driver_app/src/core/routes/routes_config.dart';
import 'package:driver_app/src/core/theme/theme.dart';
import 'package:driver_app/src/core/utils/translation_loader.dart';
import 'package:driver_app/src/features/splash/presentation/bloc/app_bloc.dart';
import 'package:driver_app/src/features/vehicle/domain/use_case/vehicle_usecase.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class BjeekApp extends StatelessWidget {
  static const instance = BjeekApp._();
  const BjeekApp._();
  @override
  Widget build(BuildContext context) {
    return  MultiBlocProvider(
      providers: [
        BlocProvider(create: (context) => AppBloc(vehicleUseCase: di<VehicleUseCase>()))
      ],
      child: EasyLocalization(
        startLocale: Locale('ar'),
        supportedLocales: [Locale('en', 'US'),Locale('ar')],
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
                    theme:   AppTheme.lightTheme(),
                    debugShowCheckedModeBanner: false,
                    title: 'Bjeek App',
                    routerConfig: AppRoutes.configs,
                    localizationsDelegates: context.localizationDelegates,
                    supportedLocales: context.supportedLocales,
                    locale: context.locale,
                  );
                })),
      ),
    );
  }
}
