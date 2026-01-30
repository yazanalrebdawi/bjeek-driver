import 'dart:async';
import 'package:driver_app/src/core/theme/app_colors.dart';
import 'package:driver_app/src/core/theme/app_fonts.dart';
import 'package:driver_app/src/core/theme/typography.dart';
import 'package:driver_app/src/core/utils/prints.dart';
import 'package:driver_app/src/features/trip/presentation/widgets/count_down_timer_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:go_router/go_router.dart';
import 'package:driver_app/src/core/dependency_injection/service_locator.dart';
import 'package:driver_app/src/core/routes/routes_path.dart';
import 'package:driver_app/src/features/trip/presentation/bloc/trip_bloc.dart';
import 'package:driver_app/src/features/trip/data/models/trip_request_model.dart';
import 'package:driver_app/src/core/services/location_service/location_service.dart';

import '../dialogs/map_dialogs.dart';
import '../service/polyline_decoder.dart';
import '../service/signalr_service.dart';
import '../widgets/main_drawer.dart';
import '../widgets/waiting_for_customer.dart';
import '../widgets/trip_in_progress.dart';
import 'package:driver_app/src/features/driver/data/models/driver_model.dart';
import 'package:easy_localization/easy_localization.dart';

class MapPage extends StatefulWidget {
  final DriverModel? driverModel;

  const MapPage({Key? key, this.driverModel}) : super(key: key);

  @override
  State<MapPage> createState() => _MapPageState();
}

class _MapPageState extends State<MapPage> {
  GoogleMapController? _mapController;
  final Set<Polyline> _polylines = {};
  final Set<Marker> _markers = {};
  StreamSubscription? _driverLocationSub;
  LatLng? _driverLatLng;
  final GlobalKey<ScaffoldState> _scaffoldKey = GlobalKey();


  String? _currentTripId;

  static const CameraPosition _kDefaultPosition = CameraPosition(
    target: LatLng(33.5138, 36.2765),
    zoom: 14.0,
  );

  @override
  void initState() {
    super.initState();
    _initializeDriverLocation();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      final bloc = di<TripBloc>();
      bloc.add(SyncDriverStatusFromGetCurrentDriverEvent(
        isOnline: widget.driverModel?.isOnline ?? false,
      ));
      bloc.add(const GetCurrentTripEvent());
    });
  }

  Future<void> _initializeDriverLocation() async {
    try {
      final locationService = di<LocationService>();
      final currentLocation = await locationService.getCurrentLocation();
      final latLng = LatLng(
        currentLocation.latitude,
        currentLocation.longitude,
      );
      _driverLatLng = latLng;

      _updateDriverMarker(latLng);

      if (_mapController != null) {
        _zoomToDriverLocation();
      }
    } catch (e) {
      printWarning('Error getting initial driver location: $e');
    }
  }

  @override
  Widget build(BuildContext context) {
    return BlocProvider.value(
      value: di<TripBloc>(),
      child: WillPopScope(
        onWillPop: () async => false,
        child: Scaffold(
          key: _scaffoldKey,
          drawer: MainDrawer(),
          body: Stack(
            children: [
              GoogleMap(
                mapType: MapType.normal,
                initialCameraPosition: _kDefaultPosition,
                onMapCreated: (GoogleMapController controller) {
                  _mapController = controller;
                  if (_driverLatLng != null) {
                    Future.delayed(const Duration(milliseconds: 300), () {
                      _zoomToDriverLocation();
                    });
                  } else {
                    _initializeDriverLocation();
                  }
                },
                myLocationEnabled: true,
                myLocationButtonEnabled: false,
                zoomControlsEnabled: false,
                polylines: _polylines,
                markers: _markers,
              ),

              Positioned(
                top: 50,
                left: 20,
                right: 20,
                child: BlocConsumer<TripBloc, TripState>(
                  listener: (context, state) {
                    if (state is TripError) {
                      ScaffoldMessenger.of(
                        context,
                      ).showSnackBar(SnackBar(content: Text(state.message)));
                    } else if (state is TripRequestReceived) {
                      _renderRequestOnMap(state.requestData);
                      showTripRequestDialog(
                        context,
                        state.requestData,
                        onCancel: () {
                          _clearMap();
                        },
                        onClose: () {
                          _clearMap();
                        },
                      );
                    } else if (state is TripCancelled) {
                      if (Navigator.of(context).canPop()) {
                        Navigator.of(context).pop();
                      }
                      _clearMap();
                      ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(content: Text('trip_cancelled'.tr())),
                      );
                    } else if (state is CurrentTripLoaded) {
                      printWarning(
                        'MapPage: CurrentTripLoaded - status: ${state.tripModel.status}',
                      );
                      _currentTripId = state.tripModel.id;

                      _startDriverTracking();

                      if (state.tripModel.encodedPolyline != null &&
                          state.tripModel.encodedPolyline!.isNotEmpty) {
                        _renderTripPolyline(state.tripModel.encodedPolyline!);
                      }

                      if (state.tripModel.encodedDriverPolyline != null &&
                          state.tripModel.encodedDriverPolyline!.isNotEmpty) {
                        _renderDriverPolyline(
                          state.tripModel.encodedDriverPolyline!,
                        );
                      }

                      _addPickupMarker(
                        LatLng(
                          state.tripModel.pickupLatitude!,
                          state.tripModel.pickupLongitude!,
                        ),
                        state.tripModel.pickupLocationName!,
                      );
                    } else if (state is TripRequestResponded) {
                      ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(
                          content: Text(
                            state.accepted
                                ? 'request_accepted'.tr()
                                : 'request_declined'.tr(),
                          ),
                        ),
                      );
                      if (state.accepted) {
                        _currentTripId = state.acceptRequestModel.id;
                        _startDriverTracking();
                        if (state.acceptRequestModel.encodedDriverPolyline !=
                                null &&
                            state
                                .acceptRequestModel
                                .encodedDriverPolyline!
                                .isNotEmpty) {
                          _renderDriverPolyline(
                            state.acceptRequestModel.encodedDriverPolyline!,
                          );
                        }
                      } else {
                        _currentTripId = null;
                        _clearMap();
                      }
                    }
                    // else if (state is ArrivedAtPickupPoint) {
                    //   ScaffoldMessenger.of(context).showSnackBar(
                    //     const SnackBar(content: Text('Arrived at pickup point!')),
                    //   );
                    // }
                    // else if (state is TripStarted) {
                    //   ScaffoldMessenger.of(context).showSnackBar(
                    //     const SnackBar(content: Text('Trip started!')),
                    //   );
                    // }
                    else if (state is TripCompleted) {
                      context.push(RoutesPath.paymentPage);
                    } else if (state is DriverOnline) {
                      _clearMap();
                      _driverLocationSub?.cancel();
                      _driverLocationSub = null;
                      _zoomToDriverLocation();
                      printBlue('MapPage: Driver is online - starting location updates');
                      final signalRService = di<SignalRService>();
                      signalRService.startLocationUpdates(tripId: null);
                    }
                  },
                  builder: (context, state) {
                    _checkAndStartLocationUpdates(state);
                    return _buildTopStatusBar(context, state);
                  },
                ),
              ),

              BlocBuilder<TripBloc, TripState>(
                builder: (context, state) {
                  if (state is TripLoading) {
                    return Container(
                      color: Colors.black45,
                      child: const Center(child: CircularProgressIndicator()),
                    );
                  }
                  return const SizedBox.shrink();
                },
              ),

              BlocBuilder<TripBloc, TripState>(
                builder: (context, state) {
                  if (state is TripRequestResponded && state.accepted) {
                    return Positioned(
                      bottom: 30,
                      left: 20,
                      right: 20,
                      child: _buildArriveToUserButton(context, state),
                    );
                  }
                  return const SizedBox.shrink();
                },
              ),

              BlocBuilder<TripBloc, TripState>(
                buildWhen: (previous, current) {
                  return current is ArrivedAtPickupPoint ||
                      current is TripStarted ||
                      current is TripCompleted ||
                      current is TripCancelled ||
                      current is DriverOnline ||
                      current is TripLoading;
                },
                builder: (context, state) {
                  if (state is ArrivedAtPickupPoint) {
                    _currentTripId = state.tripId;
                  }
                  if (state is TripCompleted ||
                      state is TripCancelled ||
                      state is DriverOnline) {
                    _currentTripId = null;
                  }

                  if (state is ArrivedAtPickupPoint) {
                    return WaitingForCustomer(
                      onSwipeCallback: () {
                        context.read<TripBloc>().add(
                          StartTripEvent(tripId: state.tripId),
                        );
                      },
                    );
                  }
                  return const SizedBox.shrink();
                },
              ),

              BlocBuilder<TripBloc, TripState>(
                buildWhen: (previous, current) {
                  return current is TripStarted ||
                      current is TripCompleted ||
                      current is TripCancelled ||
                      current is DriverOnline ||
                      current is TripLoading;
                },
                builder: (context, state) {
                  if (state is TripStarted) {
                    _currentTripId = state.tripId;
                  }
                  if (state is TripCompleted ||
                      state is TripCancelled ||
                      state is DriverOnline) {
                    _currentTripId = null;
                  }

                  if (state is TripStarted) {
                    return TripInProgressWidget(
                      onSwipeCallback: () async {
                        try {
                          final locationService = di<LocationService>();
                          final currentLocation = await locationService
                              .getCurrentLocation();
                          context.read<TripBloc>().add(
                            CompleteTripEvent(
                              tripId: state.tripId,
                              dropOffLatitude: currentLocation.latitude
                                  .toString(),
                              dropOffLongitude: currentLocation.longitude
                                  .toString(),
                            ),
                          );
                        } catch (e) {
                          ScaffoldMessenger.of(context).showSnackBar(
                            SnackBar(
                              content: Text('Failed to get location: $e'),
                            ),
                          );
                        }
                      },
                    );
                  }
                  return const SizedBox.shrink();
                },
              ),

              Positioned(
                bottom: MediaQuery.of(context).size.height * 0.8,
                right: 20,
                child: _buildLocationButton(),
              ),
            ],
          ),
        ),
      ),
    );
  }

  void _renderDriverPolyline(String encodedPolyline) {
    try {
      if (encodedPolyline.isEmpty) {
        printWarning('Warning: encodedDriverPolyline is empty');
        return;
      }

      final points = PolylineDecoder.decodePolyline(encodedPolyline);
      if (points.isEmpty) {
        printWarning('Warning: Failed to decode driver polyline');
        return;
      }

      printWarning('Rendering driver polyline on map');
      printWarning('Driver polyline points count: ${points.length}');

      final driverPolyline = Polyline(
        polylineId: const PolylineId('driver-route'),
        points: points,
        width: 6,
        color: Colors.red,
        startCap: Cap.roundCap,
        endCap: Cap.roundCap,
        geodesic: true,
        patterns: [PatternItem.dash(20), PatternItem.gap(10)],
      );

      if (mounted) {
        setState(() {
          _polylines.removeWhere((p) => p.polylineId.value == 'driver-route');
          _polylines.add(driverPolyline);
        });
      }
    } catch (e, stackTrace) {
      printWarning('Error rendering driver polyline on map: $e');
      printWarning('Stack trace: $stackTrace');
    }
  }

  void _renderTripPolyline(String encodedPolyline) {
    try {
      if (encodedPolyline.isEmpty) {
        printWarning('Warning: encodedPolyline is empty');
        return;
      }

      final points = PolylineDecoder.decodePolyline(encodedPolyline);
      if (points.isEmpty) {
        printWarning('Warning: Failed to decode trip polyline');
        return;
      }

      printWarning('Rendering trip polyline on map');
      printWarning('Trip polyline points count: ${points.length}');

      final tripPolyline = Polyline(
        polylineId: const PolylineId('route'),
        points: points,
        width: 6,
        color: const Color(0xFF259244),
        startCap: Cap.roundCap,
        endCap: Cap.roundCap,
        geodesic: true,
      );

      if (mounted) {
        setState(() {
          _polylines.removeWhere((p) => p.polylineId.value == 'route');
          _polylines.add(tripPolyline);
        });
      }
    } catch (e, stackTrace) {
      printWarning('Error rendering trip polyline on map: $e');
      printWarning('Stack trace: $stackTrace');
    }
  }

  void _addPickupMarker(LatLng position, String address) {
    try {
      final pickupMarker = Marker(
        markerId: const MarkerId('pickup'),
        position: position,
        icon: BitmapDescriptor.defaultMarkerWithHue(BitmapDescriptor.hueGreen),
        infoWindow: InfoWindow(title: 'Pickup Location', snippet: address),
      );

      if (mounted) {
        setState(() {
          _markers.removeWhere((m) => m.markerId.value == 'pickup');
          _markers.add(pickupMarker);
        });
      }
    } catch (e, stackTrace) {
      printWarning('Error adding pickup marker: $e');
      printWarning('Stack trace: $stackTrace');
    }
  }

  void _renderRequestOnMap(TripRequestModel request) {
    try {
      if (request.encodedPolyline.isEmpty) {
        printWarning(
          'Warning: encodedPolyline is empty for request ${request.rideRequestId}',
        );
        return;
      }

      final points = PolylineDecoder.decodePolyline(request.encodedPolyline);
      if (points.isEmpty) {
        printWarning(
          'Warning: Failed to decode polyline for request ${request.rideRequestId}',
        );
        return;
      }

      printWarning('Rendering trip request on map: ${request.rideRequestId}');
      printWarning('Polyline points count: ${points.length}');
      printWarning(
        'Pickup: ${request.pickupLocation.lat}, ${request.pickupLocation.lng}',
      );
      printWarning(
        'Dropoff: ${request.dropoffLocation.lat}, ${request.dropoffLocation.lng}',
      );

      final polyline = Polyline(
        polylineId: const PolylineId('route'),
        points: points,
        width: 6,
        color: const Color(0xFF259244),
        startCap: Cap.roundCap,
        endCap: Cap.roundCap,
        geodesic: true,
      );

      final pickup = Marker(
        markerId: const MarkerId('pickup'),
        position: LatLng(
          request.pickupLocation.lat,
          request.pickupLocation.lng,
        ),
        icon: BitmapDescriptor.defaultMarkerWithHue(BitmapDescriptor.hueGreen),
        infoWindow: InfoWindow(
          title: 'Pickup Location',
          snippet: request.pickupLocation.address,
        ),
      );

      final dropoff = Marker(
        markerId: const MarkerId('dropoff'),
        position: LatLng(
          request.dropoffLocation.lat,
          request.dropoffLocation.lng,
        ),
        icon: BitmapDescriptor.defaultMarkerWithHue(BitmapDescriptor.hueRed),
        infoWindow: InfoWindow(
          title: 'Dropoff Location',
          snippet: request.dropoffLocation.address,
        ),
      );

      if (mounted) {
        setState(() {
          _polylines.removeWhere((p) => p.polylineId.value == 'route');
          _markers.removeWhere(
            (m) =>
                m.markerId.value == 'pickup' || m.markerId.value == 'dropoff',
          );

          _polylines.add(polyline);
          _markers.add(pickup);
          _markers.add(dropoff);
        });

        _fitCameraToPoints(points);
      }
    } catch (e, stackTrace) {
      printWarning('Error rendering request on map: $e');
      printWarning('Stack trace: $stackTrace');
    }

    setState(() {});
  }

  void _fitCameraToPoints(List<LatLng> points) {
    if (_mapController == null || points.isEmpty) {
      printWarning(
        'Warning: Cannot fit camera - controller is null or points are empty',
      );
      return;
    }

    try {
      double minLat = points.first.latitude;
      double maxLat = points.first.latitude;
      double minLng = points.first.longitude;
      double maxLng = points.first.longitude;

      for (final p in points) {
        if (p.latitude < minLat) minLat = p.latitude;
        if (p.latitude > maxLat) maxLat = p.latitude;
        if (p.longitude < minLng) minLng = p.longitude;
        if (p.longitude > maxLng) maxLng = p.longitude;
      }
      final bounds = LatLngBounds(
        southwest: LatLng(minLat, minLng),
        northeast: LatLng(maxLat, maxLng),
      );

      _mapController!.animateCamera(CameraUpdate.newLatLngBounds(bounds, 100));
    } catch (e) {
      debugPrint('Error fitting camera to points: $e');
    }
  }

  void _clearMap() {
    if (mounted) {
      setState(() {
        _polylines.removeWhere((p) {
          final polylineId = p.polylineId.value;
          return polylineId == 'route' || polylineId == 'driver-route';
        });
        _markers.removeWhere((m) {
          final markerId = m.markerId.value;
          return markerId == 'pickup' ||
              markerId == 'dropoff' ||
              markerId == 'route';
        });
      });
    }
  }

  void _startDriverTracking() {
    _driverLocationSub?.cancel();
    final locationService = di<LocationService>();
    _driverLocationSub = locationService.trackForDriving().listen((loc) {
      final latLng = LatLng(loc.latitude, loc.longitude);
      _updateDriverMarker(latLng);
    });
  }

  void _updateDriverMarker(LatLng position) {
    _driverLatLng = position;
    final marker = Marker(
      markerId: const MarkerId('driver'),
      position: position,
      icon: BitmapDescriptor.defaultMarkerWithHue(BitmapDescriptor.hueAzure),
      rotation: 0,
      zIndex: 2,
    );
    setState(() {
      _markers.removeWhere((m) => m.markerId.value == 'driver');
      _markers.add(marker);
    });
  }

  Future<void> _zoomToDriverLocation() async {
    if (_mapController == null) {
      printWarning(
        'Warning: Cannot zoom to driver location - controller is null',
      );
      return;
    }

    try {
      if (_driverLatLng != null) {
        _mapController!.animateCamera(
          CameraUpdate.newCameraPosition(
            CameraPosition(target: _driverLatLng!, zoom: 16.0),
          ),
        );
        return;
      }

      final locationService = di<LocationService>();
      final currentLocation = await locationService.getCurrentLocation();
      final latLng = LatLng(
        currentLocation.latitude,
        currentLocation.longitude,
      );

      _driverLatLng = latLng;
      _mapController!.animateCamera(
        CameraUpdate.newCameraPosition(
          CameraPosition(target: latLng, zoom: 16.0),
        ),
      );
    } catch (e) {
      printWarning('Error zooming to driver location: $e');
    }
  }

  @override
  void dispose() {
    _driverLocationSub?.cancel();
    _mapController?.dispose();
    super.dispose();
  }

  void _checkAndStartLocationUpdates(TripState state) {
    // Check if driver is online and location updates are not running
    final signalRService = di<SignalRService>();
    final isOnline = _isDriverOnline(state);

    if (isOnline && _currentTripId == null) {
      // Driver is online and not in a trip - ensure location updates are running
      printBlue('MapPage: Driver is online - ensuring location updates are running');
      signalRService.startLocationUpdates(tripId: null);
    }
  }

  bool _isDriverOnline(TripState state) {
    bool isOnBreak = state is DriverOnBreak;
    bool isOffline = state is DriverOffline;

    return !isOffline &&
        !isOnBreak &&
        (state is DriverOnline ||
            state is TripRequestReceived ||
            (state is TripRequestResponded && state.accepted) ||
            state is ArrivedAtPickupPoint ||
            state is TripStarted ||
            state is TripCompleted ||
            state is TripStatusUpdated ||
            state is CurrentTripLoaded ||
            state is TripCancelled ||
            (state is TripLoading && _currentTripId != null));
  }

  Widget _buildTopStatusBar(BuildContext context, TripState state) {
    bool isOnBreak = state is DriverOnBreak;
    bool isOffline = state is DriverOffline;

    bool isOnline = _isDriverOnline(state);

    String statusText = isOnline
        ? 'connected_now'.tr()
        : isOnBreak
        ? 'on_break'.tr()
        : 'offline'.tr();

    Color statusColor = isOnline
        ? const Color(0xFF259244)
        : isOnBreak
        ? Colors.orange
        : Colors.grey;

    return Row(
      children: [
        _buildCircleButton(Icons.menu, () {
          _scaffoldKey.currentState!.openDrawer();
        }),

        const Spacer(),
        GestureDetector(
          onTap: () => showStatusSelectionDialog(context),
          child: Container(
            padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 8),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(30),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withOpacity(0.1),
                  blurRadius: 10,
                  offset: const Offset(0, 4),
                ),
              ],
            ),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Container(
                  width: 40,
                  height: 24,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(20),
                    color: statusColor.withOpacity(0.2),
                  ),
                  child: Stack(
                    children: [
                      AnimatedAlign(
                        duration: const Duration(milliseconds: 200),
                        alignment: isOnline
                            ? Alignment.centerRight
                            : Alignment.centerLeft,
                        child: Padding(
                          padding: const EdgeInsets.all(3.0),
                          child: CircleAvatar(
                            radius: 9,
                            backgroundColor: statusColor,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(width: 8),
                Text(
                  statusText,
                  style: const TextStyle(
                    fontWeight: FontWeight.bold,
                    fontSize: 14,
                    color: Colors.black87,
                  ),
                ),
                const SizedBox(width: 8),
              ],
            ),
          ),
        ),

        const Spacer(),

        _buildCircleButton(Icons.person_outline, () {
          ScaffoldMessenger.of(
            context,
          ).showSnackBar(SnackBar(content: Text('profile_clicked'.tr())));
        }),
      ],
    );
  }

  Widget _buildCircleButton(IconData icon, VoidCallback onTap) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: 45,
        height: 45,
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          color: Colors.white,
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.1),
              blurRadius: 8,
              offset: const Offset(0, 2),
            ),
          ],
        ),
        child: Icon(icon, color: Colors.black87),
      ),
    );
  }

  Widget _buildLocationButton() {
    return GestureDetector(
      onTap: () async {
        try {
          final locationService = di<LocationService>();
          final currentLocation = await locationService.getCurrentLocation();
          final latLng = LatLng(
            currentLocation.latitude,
            currentLocation.longitude,
          );
          _driverLatLng = latLng;

          _updateDriverMarker(latLng);

          _zoomToDriverLocation();
        } catch (e) {
          printWarning('Error getting location for button: $e');
          if (_driverLatLng != null) {
            _zoomToDriverLocation();
          }
        }
      },
      child: Container(
        width: 50,
        height: 50,
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          color: Colors.white,
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.2),
              blurRadius: 8,
              offset: const Offset(0, 2),
            ),
          ],
        ),
        child: const Icon(
          Icons.my_location,
          color: Color(0xFF259244),
          size: 24,
        ),
      ),
    );
  }

  Widget _buildArriveToUserButton(
    BuildContext context,
    TripRequestResponded state,
  ) {
    return Container(
      width: double.infinity,
      height: 56,
      decoration: BoxDecoration(
        color: const Color(0xFF259244),
        borderRadius: BorderRadius.circular(12),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.2),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          onTap: () {
            final tripId = state.acceptRequestModel.id;
            printWarning('===== trip id $tripId');
            context.read<TripBloc>().add(
              ArriveAtPickupPointEvent(tripId: tripId),
            );
          },
          borderRadius: BorderRadius.circular(12),
          child: Center(
            child: Text(
              'arrive_to_user'.tr(),
              style: const TextStyle(
                color: Colors.white,
                fontSize: 18,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
        ),
      ),
    );
  }
}
