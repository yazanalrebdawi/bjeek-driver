import 'dart:async';
import 'package:driver_app/src/features/trip/presentation/service/signalr_service.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:driver_app/src/core/dependency_injection/service_locator.dart';
import 'package:driver_app/src/features/trip/presentation/bloc/trip_bloc.dart';
import 'package:driver_app/src/features/trip/data/models/trip_request_model.dart';
import 'package:driver_app/src/core/services/location_service/location_service.dart';

import '../dialogs/map_dialogs.dart';

class MapPage extends StatefulWidget {
  const MapPage({Key? key}) : super(key: key);

  @override
  State<MapPage> createState() => _MapPageState();
}

class _MapPageState extends State<MapPage> {
  GoogleMapController? _mapController;
  final Set<Polyline> _polylines = {};
  final Set<Marker> _markers = {};
  StreamSubscription? _driverLocationSub;
  LatLng? _driverLatLng;

  static const CameraPosition _kDefaultPosition = CameraPosition(
    target: LatLng(33.5138, 36.2765),
    zoom: 14.0,
  );

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => di<TripBloc>(),
      child: Scaffold(
        body: Stack(
          children: [
            GoogleMap(
              mapType: MapType.normal,
              initialCameraPosition: _kDefaultPosition,
              onMapCreated: (GoogleMapController controller) {
                _mapController = controller;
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
                    // Render the polyline and markers on the map
                    _renderRequestOnMap(state.requestData);
                    // Show the trip request dialog
                    showTripRequestDialog(context, state.requestData);
                  } else if (state is TripCancelled) {
                    // Clear the map when trip is cancelled
                    _clearMap();
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(content: Text('Trip Cancelled')),
                    );
                  } else if (state is TripRequestResponded) {
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(
                        content: Text(
                          state.accepted
                              ? "Request Accepted!"
                              : "Request Declined",
                        ),
                      ),
                    );
                    if (state.accepted) {
                      _startDriverTracking();
                    }
                  }
                },
                builder: (context, state) {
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
          ],
        ),
      ),
    );
  }

  void _renderRequestOnMap(TripRequestModel request) {
    try {
      // Validate request data
      if (request.encodedPolyline.isEmpty) {
        debugPrint(
          'Warning: encodedPolyline is empty for request ${request.rideRequestId}',
        );
        return;
      }

      // Decode polyline
      final points = _decodePolyline(request.encodedPolyline);
      if (points.isEmpty) {
        debugPrint(
          'Warning: Failed to decode polyline for request ${request.rideRequestId}',
        );
        return;
      }

      debugPrint('Rendering trip request on map: ${request.rideRequestId}');
      debugPrint('Polyline points count: ${points.length}');
      debugPrint(
        'Pickup: ${request.pickupLocation.lat}, ${request.pickupLocation.lng}',
      );
      debugPrint(
        'Dropoff: ${request.dropoffLocation.lat}, ${request.dropoffLocation.lng}',
      );

      // Create polyline
      final polyline = Polyline(
        polylineId: const PolylineId('route'),
        points: points,
        width: 6,
        color: const Color(0xFF259244),
        startCap: Cap.roundCap,
        endCap: Cap.roundCap,
        geodesic: true,
      );

      // Create pickup marker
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

      // Create dropoff marker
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

      // Update map state
      if (mounted) {
        setState(() {
          // Clear previous route polylines and markers
          _polylines.removeWhere((p) => p.polylineId.value == 'route');
          _markers.removeWhere(
            (m) =>
                m.markerId.value == 'pickup' || m.markerId.value == 'dropoff',
          );

          // Add new polyline and markers
          _polylines.add(polyline);
          _markers.add(pickup);
          _markers.add(dropoff);
        });

        // Fit camera to show the entire route
        _fitCameraToPoints(points);
      }
    } catch (e, stackTrace) {
      debugPrint('Error rendering request on map: $e');
      debugPrint('Stack trace: $stackTrace');
    }
  }

  List<LatLng> _decodePolyline(String encoded) {
    if (encoded.isEmpty) {
      debugPrint('Warning: Empty polyline string provided');
      return [];
    }

    List<LatLng> points = [];
    try {
      int index = 0, lat = 0, lng = 0;

      while (index < encoded.length) {
        int b, shift = 0, result = 0;

        // Decode latitude
        do {
          if (index >= encoded.length) {
            debugPrint(
              'Error: Unexpected end of polyline string while decoding latitude',
            );
            return points;
          }
          b = encoded.codeUnitAt(index++) - 63;
          result |= (b & 0x1f) << shift;
          shift += 5;
        } while (b >= 0x20);

        int dlat = ((result & 1) != 0) ? ~(result >> 1) : (result >> 1);
        lat += dlat;

        // Decode longitude
        shift = 0;
        result = 0;
        do {
          if (index >= encoded.length) {
            debugPrint(
              'Error: Unexpected end of polyline string while decoding longitude',
            );
            return points;
          }
          b = encoded.codeUnitAt(index++) - 63;
          result |= (b & 0x1f) << shift;
          shift += 5;
        } while (b >= 0x20);

        int dlng = ((result & 1) != 0) ? ~(result >> 1) : (result >> 1);
        lng += dlng;

        // Validate coordinates before adding
        final latitude = lat / 1e5;
        final longitude = lng / 1e5;

        if (latitude >= -90 &&
            latitude <= 90 &&
            longitude >= -180 &&
            longitude <= 180) {
          points.add(LatLng(latitude, longitude));
        } else {
          debugPrint(
            'Warning: Invalid coordinates decoded: lat=$latitude, lng=$longitude',
          );
        }
      }
    } catch (e, stackTrace) {
      debugPrint('Error decoding polyline: $e');
      debugPrint('Stack trace: $stackTrace');
      return points; // Return partial points if available
    }

    return points;
  }

  void _fitCameraToPoints(List<LatLng> points) {
    if (_mapController == null || points.isEmpty) {
      debugPrint(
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

      // Include pickup and dropoff markers in bounds if they exist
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
        _polylines.clear();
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

  @override
  void dispose() {
    _driverLocationSub?.cancel();
    _mapController?.dispose();
    super.dispose();
  }

  Widget _buildTopStatusBar(BuildContext context, TripState state) {
    bool isOnline = state is DriverOnline;
    bool isOnBreak = state is DriverOnBreak;
    String statusText = isOnline
        ? "Connected Now"
        : isOnBreak
        ? "On Break"
        : "Offline";

    Color statusColor = isOnline
        ? const Color(0xFF259244)
        : isOnBreak
        ? Colors.orange
        : Colors.grey;

    return Row(
      children: [
        _buildCircleButton(Icons.menu, () {
          ScaffoldMessenger.of(
            context,
          ).showSnackBar(const SnackBar(content: Text("Menu Clicked")));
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
          ).showSnackBar(const SnackBar(content: Text("Profile Clicked")));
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
}
