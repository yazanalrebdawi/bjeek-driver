import 'dart:async';
import 'package:driver_app/src/core/extensions/num_extenstion.dart';
import 'package:driver_app/src/core/theme/app_colors.dart';
import 'package:driver_app/src/core/theme/app_fonts.dart';
import 'package:driver_app/src/core/theme/app_paddings.dart';
import 'package:driver_app/src/core/theme/typography.dart';
import 'package:driver_app/src/core/utils/app_assets.dart';
import 'package:driver_app/src/core/utils/prints.dart';
import 'package:driver_app/src/core/widgets/elevated_buttons/custom_elevated_button.dart';
import 'package:driver_app/src/features/trip/presentation/widgets/trip_info_card.dart';
import 'package:driver_app/src/features/trip/data/models/trip_payment_data.dart';
import 'package:driver_app/src/features/trip/presentation/service/signalr_service.dart';
import 'package:driver_app/src/core/dependency_injection/service_locator.dart';
import 'package:driver_app/src/features/trip/presentation/bloc/trip_bloc.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:driver_app/src/core/routes/routes_path.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';

class PaymentScreen extends StatefulWidget {
  const PaymentScreen({super.key});

  @override
  State<PaymentScreen> createState() => _PaymentScreenState();
}

class _PaymentScreenState extends State<PaymentScreen> {
  double finalFare = 0.0;
  double time = 0.0;
  double distance = 0.0;
  StreamSubscription? _tripCompletedSubscription;

  @override
  void initState() {
    super.initState();
    printBlue('PaymentScreen: initState called');
    _checkExistingBlocState();
    _listenToTripCompleted();
  }

  void _checkExistingBlocState() {
    // Check if payment data is already available in bloc state
    final bloc = di<TripBloc>();
    final currentState = bloc.state;
    
    printBlue('PaymentScreen: Current bloc state: ${currentState.runtimeType}');
    
    if (currentState is TripCompleted) {
      printGreen('PaymentScreen: Found existing TripCompleted state in bloc');
      setState(() {
        finalFare = currentState.paymentData.finalFare;
        distance = currentState.paymentData.distance;
        time = currentState.paymentData.time;
      });
      printGreen('PaymentScreen: UI initialized with bloc data - finalFare=$finalFare, distance=$distance, time=$time');
    } else {
      printBlue('PaymentScreen: No existing TripCompleted state, waiting for SignalR event');
    }
  }

  void _listenToTripCompleted() {
    printBlue('PaymentScreen: Setting up TripCompleted listener');
    final signalRService = di<SignalRService>();
    
    _tripCompletedSubscription = signalRService.onTripCompleted.listen(
      (data) {
        printBlue('PaymentScreen: Received raw TripCompleted data: $data');
        printBlue('PaymentScreen: Data type: ${data.runtimeType}');
        
        try {
          // Ensure data is a Map<String, dynamic>
          Map<String, dynamic> dataMap;
          if (data is Map<String, dynamic>) {
            dataMap = data;
          } else if (data is Map) {
            dataMap = Map<String, dynamic>.from(data as Map<dynamic, dynamic>);
          } else {
            printRed('PaymentScreen: Invalid data type, expected Map but got ${data.runtimeType}');
            return;
          }
          
          printGreen('PaymentScreen: Raw data map: $dataMap');
          
          final paymentData = TripPaymentData.fromJson(dataMap);
          printBlue('PaymentScreen: Parsed payment data:');
          printBlue('  - finalFare: ${paymentData.finalFare}');
          printBlue('  - distance: ${paymentData.distance}');
          printBlue('  - time: ${paymentData.time}');
          
          if (mounted) {
            setState(() {
              finalFare = paymentData.finalFare;
              distance = paymentData.distance;
              time = paymentData.time;
            });
            printGreen('PaymentScreen: ✅ UI updated successfully!');
            printGreen('  - Displaying finalFare: $finalFare');
            printGreen('  - Displaying distance: $distance');
            printGreen('  - Displaying time: $time');
          } else {
            printWarning('PaymentScreen: Widget not mounted, skipping UI update');
          }
        } catch (e, stackTrace) {
          printRed('PaymentScreen: ❌ Error parsing TripCompleted data: $e');
          printRed('PaymentScreen: Stack trace: $stackTrace');
        }
      },
      onError: (error) {
        printRed('PaymentScreen: ❌ Error in TripCompleted stream: $error');
      },
      onDone: () {
        printWarning('PaymentScreen: TripCompleted stream closed');
      },
    );
    
    printBlue('PaymentScreen: Listener setup complete');
  }

  @override
  void dispose() {
    _tripCompletedSubscription?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {

    return Scaffold(
      backgroundColor: AppColors.backgroundColor,
      body: SafeArea(
        child: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Spacer(),
              Container(
                width: 96.w,
                height: 96.h,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(12.r),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withOpacity(0.1),
                      blurRadius: 15,
                      offset: const Offset(0, 10),
                    ),
                  ],
                ),
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(12.r),
                  child: Image.asset(
                    AppAssets
                        .greenLogo, // Placeholder - replace with rider image
                    width: 96.w,
                    height: 96.h,
                    fit: BoxFit.cover,
                  ),
                ),
              ),
              24.sizedH,
              Text(
                'يرجى تحصيل النقود من الراكب',
                style: AppTextStyles.getRegularStyle(
                  fontSize: FontSize.s18,
                  color: const Color(0xFF475569), // #475569
                ).copyWith(height: 1.5555555555555556),
                textAlign: TextAlign.center,
                textDirection: TextDirection.rtl,
              ),
              16.sizedH,
              // Price Display
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  Text(
                    finalFare.toStringAsFixed(2),
                    style: AppTextStyles.getBoldStyle(
                      fontSize: 60.sp,
                      color: const Color(0xFF0F172A), // #0F172A
                    ).copyWith(
                      fontWeight: FontWeight.w800,
                      height: 1.1160001118977865,
                    ),
                    textAlign: TextAlign.right,
                    textDirection: TextDirection.rtl,
                  ),
                  SizedBox(width: 4.w),
                  SvgPicture.asset(
                    AppAssets.priceIcon,
                    width: 29.w,
                    height: 32.h,
                    colorFilter: const ColorFilter.mode(
                      AppColors.primary500,
                      BlendMode.srcIn,
                    ),
                  ),
                ],
              ),
              24.sizedH,
              TripInfoCard(
                distance: distance.toStringAsFixed(2),
                time: time.toStringAsFixed(0),
              ),
              Spacer(),
              Padding(
                padding: AppPaddings.defaultScreen,
                child: CustomElevatedButton(
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text(
                        'تأكيد إستلام المبلغ',
                        style: AppTextStyles.getRegularStyle(
                          color: AppColors.white,
                          fontSize: 16.sp,
                        ),
                      ),
                      12.sizedW,
                      SvgPicture.asset(
                        AppAssets.trueArrow,
                        width: 20.w,
                        height: 20.h,
                        fit: BoxFit.contain,
                      ),
                    ],
                  ),
                  onPressed: () {
                    printBlue('PaymentScreen: Confirming payment and resetting app state');
                    
                    // Reset trip state to online
                    // This will:
                    // - Clear all trip-specific data
                    // - Stop trip-specific location updates
                    // - Re-enable request listening
                    // - Start general location updates
                    // - Emit DriverOnline state
                    di<TripBloc>().add(const ResetToOnlineEvent());
                    
                    // Navigate back to map page
                    context.go(RoutesPath.mapPage);
                  },
                ),
              ),
              16.sizedH,
            ],
          ),
        ),
      ),
    );
  }
}
