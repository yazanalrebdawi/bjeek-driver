import 'package:driver_app/src/core/theme/app_colors.dart';
import 'package:driver_app/src/core/utils/app_assets.dart';
import 'package:driver_app/src/features/splash/presentation/bloc/app_bloc.dart';
import 'package:driver_app/src/features/splash/presentation/bloc/app_events.dart';
import 'package:driver_app/src/features/splash/presentation/bloc/app_states.dart';
import 'package:driver_app/src/features/vehicle/domain/use_case/vehicle_usecase.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import '../../../../core/dependency_injection/service_locator.dart';
import '../../../../core/routes/routes_path.dart';
import '../../../auth/data/data_source/local_data_source.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {

  @override
  void initState() {
    AppBloc.get(context).add(GetCurrentDriverEvent());
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<AppBloc,AppStates>(
      listener: (context, state) async{
        if (state is SuccessGetCurrentDriver) {
          if (state.status == 5) { //active
            context.go(RoutesPath.mapPage, extra: state.driverModel);
          }
          else if(state.status==6 || state.status==7){ //blocked
            context.go(RoutesPath.loginPage);
          }
          else{
            context.go(RoutesPath.addVehicleInfoScreen,extra: 'splash');
          }
        }
        if(state is ErrorGetCurrentDriver){
          await di<AuthLocalDataSource>().clearToken();
          context.go(RoutesPath.loginPage);
        }
      },
      builder: (context, state) {
        return Scaffold(
          backgroundColor: AppColors.primary500,
          body: Center(
            child: Image.asset(AppAssets.logo, width: 250.w, height: 250.h),
          ),
        );
      },
    );
  }
}
