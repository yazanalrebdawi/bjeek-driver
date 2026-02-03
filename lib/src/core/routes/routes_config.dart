import 'package:driver_app/src/features/auth/domain/entity/signup_entity.dart';
import 'package:driver_app/src/features/auth/presentation/bloc/auth_events.dart';
import 'package:driver_app/src/features/driver/presentation/screen/driver_profile.dart';
import 'package:driver_app/src/features/splash/presentation/pages/splash_screen.dart';
import 'package:driver_app/src/features/trip/presentation/pages/all_trips_page.dart';
import 'package:driver_app/src/features/trip/presentation/pages/trip_details_page.dart';
import 'package:driver_app/src/features/vehicle/presentation/bloc/vehicle_bloc/vehicle_bloc.dart';
import 'package:driver_app/src/features/vehicle/presentation/screens/add_vehicle_info_screen.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:driver_app/src/core/routes/routes_path.dart';
import '../../features/auth/data/data_source/local_data_source.dart';
import '../../features/auth/domain/usecase/auth_usecase.dart';
import '../../features/auth/presentation/bloc/auth_bloc.dart';
import '../../features/auth/presentation/screens/login_otp_screen.dart';
import '../../features/auth/presentation/screens/login_screen.dart';
import '../../features/auth/presentation/screens/sign_up_screen.dart';
import '../../features/auth/presentation/screens/signup_otp_screen.dart';
import '../../features/trip/presentation/bloc/trip_bloc.dart';
import '../../features/trip/presentation/service/signalr_service.dart';
import '../../features/vehicle/domain/use_case/vehicle_usecase.dart';
import '../../features/vehicle/presentation/bloc/media_bloc/media_bloc.dart';
import '../../features/vehicle/presentation/bloc/vehicle_bloc/vehicle_events.dart';
import '../../features/driver/data/models/driver_model.dart';
import '../../features/trip/presentation/pages/map_page.dart';
import '../../features/trip/presentation/pages/payment_page.dart';
import '../../features/vehicle/presentation/screens/my_vehicles.dart';
import '../dependency_injection/service_locator.dart';

class AppRoutes {
  AppRoutes._();

  static GoRouter configs = GoRouter(

    redirect: (BuildContext context, GoRouterState state) async {
      if (state.matchedLocation == RoutesPath.splashPage) {
        return null;
      }

      final authLocalDataSource = di<AuthLocalDataSource>();
      final accessToken = await authLocalDataSource.getAccessToken();
      final isLoggedIn = accessToken != null && accessToken.isNotEmpty;

      final isAuthRoute =
          state.matchedLocation == RoutesPath.loginPage ||
          state.matchedLocation == RoutesPath.signUpPage ||
          state.matchedLocation == RoutesPath.loginOtpPage ||
          state.matchedLocation == RoutesPath.signupOtpPage;

      if (!isLoggedIn && !isAuthRoute) {
        return RoutesPath.loginPage;
      }

      if (isLoggedIn && isAuthRoute) {
        return RoutesPath.splashPage;
      }

      return null;
    },

    routes: <RouteBase>[
      GoRoute(
        path: RoutesPath.splashPage,
        builder: (BuildContext context, GoRouterState state) {
          return const SplashScreen();
        },
      ),

      GoRoute(
        path: RoutesPath.mapPage,
        builder: (BuildContext context, GoRouterState state) {
          final driverModel = state.extra as DriverModel?;
          return MapPage(driverModel: driverModel);
        },
      ),

      GoRoute(
        path: RoutesPath.paymentPage,
        builder: (BuildContext context, GoRouterState state) {
          return const PaymentScreen();
        },
      ),

      //>>>>>>>>>>>>>>>>>Auth<<<<<<<<<<<<<<<<<<<<
      ShellRoute(
        builder: (context, state, child) {
          return BlocProvider(
            create: (_) =>
                AuthBloc(authUseCase: di<AuthUseCase>())
                  ..add(GetAllCityEvent()),
            child: child,
          );
        },
        routes: [
          GoRoute(
            path: RoutesPath.signUpPage,
            builder: (BuildContext context, GoRouterState state) {
              return SignUpScreen();
            },
          ),
          GoRoute(
            path: RoutesPath.loginPage,
            builder: (BuildContext context, GoRouterState state) {
              return LoginScreen();
            },
          ),
          GoRoute(
            path: RoutesPath.loginOtpPage,
            builder: (BuildContext context, GoRouterState state) {
              String phoneNumber = state.extra as String;
              return LoginOtpScreen(phoneNumber: phoneNumber);
            },
          ),
          GoRoute(
            path: RoutesPath.signupOtpPage,
            builder: (BuildContext context, GoRouterState state) {
              SignupEntity entity = state.extra as SignupEntity;
              return SignupOtpScreen(signupEntity: entity);
            },
          ),
        ],
      ),

      //>>>>>>>>>>>>>>>>Vehicle<<<<<<<<<<<<<<<<<<<
      ShellRoute(
        builder: (context, state, child) {
          return MultiBlocProvider(
            providers: [
              BlocProvider(
                create: (_) =>
                    VehicleBloc(
                        vehicleUseCase: di<VehicleUseCase>(),
                        signalRService: di<SignalRService>(),
                      )
                      ..add(GetAllBrandsEvent())
                      ..add(GetAllTypesEvent()),
              ),
              BlocProvider(
                create: (_) => MediaBloc(vehicleUseCase: di<VehicleUseCase>()),
              ),
            ],
            child: child,
          );
        },
        routes: [
          GoRoute(
            path: RoutesPath.addVehicleInfoScreen,
            builder: (BuildContext context, GoRouterState state) {
              return AddVehicleInfoScreen(from: state.extra as String);
            },
          ),
          GoRoute(
            path: RoutesPath.driverVehiclesScreen,
            builder: (BuildContext context, GoRouterState state) {
            return DriverVehicles();
            },
          ),
        ],
      ),

      GoRoute(
        path: RoutesPath.allTripPage,
        builder: (BuildContext context, GoRouterState state) {
          return const AllTripPage();
        },
      ),

      GoRoute(
        path: '${RoutesPath.tripDetailsPage}/:tripId',
        builder: (BuildContext context, GoRouterState state) {
          final tripId = state.pathParameters['tripId'] ?? '';
          return BlocProvider.value(
            value: di<TripBloc>(),
            child: TripDetailsPage(tripId: tripId),
          );
        },
      ),

      GoRoute(
        path: RoutesPath.driverProfile,
        builder: (BuildContext context, GoRouterState state) {
          return  DriverProfile();
        },
      ),
    ],
  );
}
