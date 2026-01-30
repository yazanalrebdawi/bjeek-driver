import 'package:driver_app/src/core/extensions/num_extenstion.dart';
import 'package:driver_app/src/core/theme/app_colors.dart';
import 'package:driver_app/src/core/theme/typography.dart';
import 'package:driver_app/src/core/utils/app_assets.dart';
import 'package:driver_app/src/core/widgets/elevated_buttons/custom_elevated_button.dart';
import 'package:driver_app/src/features/trip/data/models/trip_request_model.dart';
import 'package:driver_app/src/features/trip/presentation/widgets/location_card.dart';
import 'package:driver_app/src/features/trip/presentation/widgets/expected_benefits.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import '../bloc/trip_bloc.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class TripDetailsBottomSheet extends StatelessWidget {
  final TripRequestModel request;
  final VoidCallback? onAccept;
  final VoidCallback? onClose;

  const TripDetailsBottomSheet({
    super.key,
    required this.request,
    this.onAccept,
    this.onClose,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.all(16.w),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          ExpectedBenefits(
            expectedProfit: request.estimatedFare,
            onClose: onClose,
          ),
          16.sizedH,
          LocationsCard(
            pickupLocation: request.pickupLocation.address,
            dropoffLocation: request.dropoffLocation.address,
            enableNavigation: false,
          ),
          16.sizedH,
          CustomElevatedButton(
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(
                  'accept_request'.tr(),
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
              if (onAccept != null) {
                onAccept!();
                return;
              }

              context.read<TripBloc>().add(
                RespondToRideRequestEvent(
                  rideRequestId: request.rideRequestId,
                  accepted: true,
                ),
              );
            },
          ),
        ],
      ),
    );
  }
}

//123456
/// Shows the trip details UI as a BottomSheet (not a dialog).
///
/// Note: the widget is kept separate so it can be reused inside other sheets.
void showTripDetailsBottomSheet(
  BuildContext context,
  TripRequestModel request, {
  VoidCallback? onAccept,
  VoidCallback? onClose,
}) {
  showModalBottomSheet(
    context: context,
    backgroundColor: AppColors.sugarWhite,
    builder: (dialogContext) {
      return TripDetailsBottomSheet(
        request: request,
        onAccept: onAccept,
        onClose: onClose,
      );
    },
  );
}
