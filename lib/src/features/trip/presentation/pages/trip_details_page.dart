import 'package:driver_app/src/core/extensions/num_extenstion.dart';

import 'package:driver_app/src/core/helpers/date_helper.dart';

import 'package:driver_app/src/core/theme/app_colors.dart';

import 'package:driver_app/src/core/theme/typography.dart';

import 'package:driver_app/src/core/widgets/empty_data_widget.dart';

import 'package:driver_app/src/features/trip/data/models/trip_details_model.dart';

import 'package:driver_app/src/features/trip/presentation/bloc/trip_bloc.dart';

import 'package:driver_app/src/features/trip/presentation/widgets/driver_info_card_trip_details.dart';

import 'package:driver_app/src/features/trip/presentation/widgets/payment_details_card.dart';

import 'package:driver_app/src/features/trip/presentation/widgets/trip_header_card.dart';

import 'package:driver_app/src/features/trip/presentation/widgets/trip_route_card.dart';

import 'package:easy_localization/easy_localization.dart';

import 'package:flutter/cupertino.dart';

import 'package:flutter/material.dart';

import 'package:flutter_bloc/flutter_bloc.dart';

import 'package:flutter_screenutil/flutter_screenutil.dart';

import 'package:go_router/go_router.dart';

import 'package:google_maps_flutter/google_maps_flutter.dart';

/// Page displaying detailed information about a trip including route,

/// driver details, payment information, and an interactive map.

class TripDetailsPage extends StatefulWidget {

  final String tripId;

  const TripDetailsPage({super.key, required this.tripId});

  @override
  State<TripDetailsPage> createState() => _TripDetailsPageState();
}

class _TripDetailsPageState extends State<TripDetailsPage> {

  // Constants

  static const double _defaultRating = 0.0;

  static const double _defaultFare = 0.0;

  @override
  void initState() {
    super.initState();
    context.read<TripBloc>().add(GetTripDetailsEvent(tripId: widget.tripId));
  }

  @override

  Widget build(BuildContext context) {

    return Scaffold(

      backgroundColor: AppColors.backgroundColor,

      appBar: _buildAppBar(context),

      body: BlocConsumer<TripBloc, TripState>(

        listener: _handleStateChanges,

        builder: (context, state) => _buildBody(context, state),

      ),

    );

  }

  /// Builds the app bar with back button and title

  PreferredSizeWidget _buildAppBar(BuildContext context) {

    return AppBar(

      centerTitle: true,

      leading: IconButton(

        onPressed: () => context.pop(),

        icon: Icon(

          CupertinoIcons.arrow_right,

          color: AppColors.black500,

          weight: 25.w,

        ),

      ),

      title: Text(

        'trip_details'.tr(),

        style: AppTextStyles.getBoldStyle(fontSize: 27.sp),

      ),

    );

  }

  /// Handles state changes and shows error messages

  void _handleStateChanges(BuildContext context, TripState state) {

    if (state is ErrorGetTripDetails) {

      ScaffoldMessenger.of(context).showSnackBar(

        SnackBar(content: Text(state.message), backgroundColor: AppColors.red),

      );

    }

  }

  /// Builds the body based on the current state

  Widget _buildBody(BuildContext context, TripState state) {

    if (state is LoadingGetTripDetails) {

      return const _LoadingView();

    }

    if (state is ErrorGetTripDetails) {

      return Center(child: EmptyDataWidget(title: state.message));

    }

    if (state is SuccessGetTripDetails) {

      return _buildTripDetailsContent(state.tripDetails);

    }

    return Center(child: EmptyDataWidget(title: 'no_data'.tr()));

  }

  /// Builds the content when trip details are successfully loaded

  Widget _buildTripDetailsContent(TripDetailsModel tripDetails) {

    return SingleChildScrollView(

      child: Column(

        children: [

          24.sizedH,

          TripHeaderCard(

            tripDate: _formatTripDate(tripDetails.startedAt),

            tripStatus: tripDetails.status ?? 'not_available'.tr(),

            profit: tripDetails.driverEarnings ?? _defaultFare,

            cost: tripDetails.totalFare ?? _defaultFare,

          ),

         16.sizedH,

          if (tripDetails.driver != null)

            DriverInfoCardTripDetails(

              driverImagePath: tripDetails.driver!.picturePath,

              driverName: tripDetails.driver!.fullName,

              rating: tripDetails.driverRating ?? _defaultRating,

            vehicleModel: 'not_available'.tr(),

            vehicleColor: 'not_available'.tr(),

            vehiclePlateNumber: 'not_available'.tr(),

            ),

          if (tripDetails.driver != null) 16.sizedH,

          TripRouteCard(

            pickupLocation: tripDetails.pickupLocationName ?? 'not_available'.tr(),

            dropoffLocation:

                tripDetails.dropoffLocationName ?? 'not_available'.tr(),

            duration: _formatDuration(tripDetails.totalDurationMinutes),

            distance: _formatDistance(tripDetails.totalDistance),

            waitingTime: _formatWaitingTime(tripDetails.arrivedAtPickupAt, tripDetails.startedAt),

            pickupLatLng: _createLatLng(

              tripDetails.pickupLatitude,

              tripDetails.pickupLongitude,

            ),

            dropoffLatLng: _createLatLng(

              tripDetails.dropoffLatitude,

              tripDetails.dropoffLongitude,

            ),

            encodedPolyline:

                tripDetails.encodedPolyline ??

                tripDetails.encodedDriverPolyline,

            mapCenter: _createLatLng(

              tripDetails.pickupLatitude,

              tripDetails.pickupLongitude,

            ),

          ),

          16.sizedH,

          PaymentDetailsCard(

            tripFare: tripDetails.baseFare ?? _defaultFare,

            tollFees: tripDetails.waitingCharges ?? _defaultFare,

            discount: tripDetails.bonusAmount ?? _defaultFare,

            paymentMethod: tripDetails.paymentMethod ?? 'not_available'.tr(),

          ),

          24.sizedH,

          _buildReportIssueSection(),

          24.sizedH,

        ],

      ),

    );

  }

  /// Builds the report issue section at the bottom

  Widget _buildReportIssueSection() {

    return Container(

      width: 1.sw,

      margin: EdgeInsets.symmetric(horizontal: 16.w),

      padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 12.h),

      decoration: BoxDecoration(

        color: AppColors.gray50,

        borderRadius: BorderRadius.circular(12.r),

      ),

      child: Row(

        mainAxisAlignment: MainAxisAlignment.center,

        children: [

          Icon(

            Icons.info_outline,

            size: 18.sp,

            color: AppColors.grayText,

          ),

          SizedBox(width: 8.w),

          Text(

            'report_issue'.tr(),

            style: AppTextStyles.getRegularStyle(

              fontSize: 14.sp,

              color: AppColors.grayText,

            ),

          ),

        ],

      ),

    );

  }

  /// Formats the trip date for display

  String _formatTripDate(DateTime? dateTime) {

    if (dateTime == null) return 'not_available'.tr();

    return DateHelper.formatArabicDate(dateTime);

  }

  /// Formats the trip duration for display

  String _formatDuration(int? totalMinutes) {

    if (totalMinutes == null) return 'not_available_duration'.tr();

    return '$totalMinutes ${'minutes'.tr()}';

  }

  /// Formats the trip distance for display

  String _formatDistance(double? totalDistance) {

    if (totalDistance == null) return 'not_available_duration'.tr();

    return '${totalDistance.toStringAsFixed(1)} ${'km'.tr()}';

  }

  /// Formats the waiting time for display

  String _formatWaitingTime(DateTime? arrivedAt, DateTime? startedAt) {

    if (arrivedAt == null || startedAt == null) return '0 ${'minutes'.tr()}';

    final difference = startedAt.difference(arrivedAt);

    final minutes = difference.inMinutes;

    return '$minutes ${'minutes'.tr()}';

  }

  /// Creates a LatLng from latitude and longitude if both are available

  LatLng? _createLatLng(double? latitude, double? longitude) {

    if (latitude == null || longitude == null) return null;

    return LatLng(latitude, longitude);

  }

}

/// Loading view widget

class _LoadingView extends StatelessWidget {

  const _LoadingView();

  @override

  Widget build(BuildContext context) {

    return const Center(

      child: CircularProgressIndicator(color: AppColors.primary500),

    );

  }

}

