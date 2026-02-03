import 'package:driver_app/src/core/extensions/num_extenstion.dart';

import 'package:driver_app/src/core/theme/app_colors.dart';
import 'package:driver_app/src/core/theme/app_decorations.dart';
import 'package:driver_app/src/features/trip/presentation/service/polyline_decoder.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'trip_route_location_section.dart';
import 'trip_route_map_section.dart';
import 'trip_route_metrics_section.dart';

/// A widget that displays trip route information including locations,
/// duration, distance, and an interactive map with route visualization.
class TripRouteCard extends StatefulWidget {
  final String pickupLocation;
  final String dropoffLocation;
  final String duration;
  final String distance;
  final String waitingTime;
  final LatLng? pickupLatLng;
  final LatLng? dropoffLatLng;
  final String? encodedPolyline;
  final LatLng? mapCenter;
  final double? mapZoom;

  const TripRouteCard({
    super.key,
    required this.pickupLocation,
    required this.dropoffLocation,
    required this.duration,
    required this.distance,
    required this.waitingTime,
    this.pickupLatLng,
    this.dropoffLatLng,
    this.encodedPolyline,
    this.mapCenter,
    this.mapZoom,
  });

  @override
  State<TripRouteCard> createState() => _TripRouteCardState();
}

class _TripRouteCardState extends State<TripRouteCard> {
  GoogleMapController? _mapController;
  List<LatLng> _routePoints = [];
  CameraPosition? _initialCameraPosition;
  bool _isMapInitialized = false;

  // Constants
  static const double _defaultZoom = 13.0;
  static const double _mapPadding = 100.0;
  static const LatLng _defaultLocation = LatLng(24.7136, 46.6753);
  static const int _minRoutePointsForPolyline = 2;

  @override
  void initState() {
    super.initState();
    _initializeRouteData();
  }

  @override
  void dispose() {
    _mapController?.dispose();
    super.dispose();
  }

  /// Initializes route data by decoding polyline and calculating camera position
  void _initializeRouteData() {
    _routePoints = _decodePolyline();
    _initialCameraPosition = _calculateInitialCameraPosition();
  }

  /// Decodes the encoded polyline string into a list of LatLng points.
  /// Falls back to pickup/dropoff coordinates if polyline decoding fails.
  List<LatLng> _decodePolyline() {
    if (widget.encodedPolyline != null && widget.encodedPolyline!.isNotEmpty) {
      try {
        return PolylineDecoder.decodePolyline(widget.encodedPolyline!);
      } catch (e) {
        // Fallback to direct coordinates if decoding fails
        return _getFallbackRoutePoints();
      }
    }
    return _getFallbackRoutePoints();
  }

  /// Returns fallback route points using pickup and dropoff coordinates
  List<LatLng> _getFallbackRoutePoints() {
    if (widget.pickupLatLng != null && widget.dropoffLatLng != null) {
      return [widget.pickupLatLng!, widget.dropoffLatLng!];
    }
    return [];
  }

  /// Calculates the initial camera position based on route points or provided coordinates
  CameraPosition _calculateInitialCameraPosition() {
    if (_routePoints.isNotEmpty) {
      final bounds = _calculateRouteBounds(_routePoints);
      final center = _calculateCenterPoint(bounds);
      return CameraPosition(target: center, zoom: _defaultZoom);
    }

    if (widget.mapCenter != null) {
      return CameraPosition(
        target: widget.mapCenter!,
        zoom: widget.mapZoom ?? _defaultZoom,
      );
    }

    return const CameraPosition(target: _defaultLocation, zoom: _defaultZoom);
  }

  /// Calculates the bounding box for a list of route points
  RouteBounds _calculateRouteBounds(List<LatLng> points) {
    if (points.isEmpty) {
      return RouteBounds(
        minLat: _defaultLocation.latitude,
        maxLat: _defaultLocation.latitude,
        minLng: _defaultLocation.longitude,
        maxLng: _defaultLocation.longitude,
      );
    }

    double minLat = points.first.latitude;
    double maxLat = points.first.latitude;
    double minLng = points.first.longitude;
    double maxLng = points.first.longitude;

    for (final point in points) {
      minLat = point.latitude < minLat ? point.latitude : minLat;
      maxLat = point.latitude > maxLat ? point.latitude : maxLat;
      minLng = point.longitude < minLng ? point.longitude : minLng;
      maxLng = point.longitude > maxLng ? point.longitude : maxLng;
    }

    return RouteBounds(
      minLat: minLat,
      maxLat: maxLat,
      minLng: minLng,
      maxLng: maxLng,
    );
  }

  /// Calculates the center point from route bounds
  LatLng _calculateCenterPoint(RouteBounds bounds) {
    return LatLng(
      (bounds.minLat + bounds.maxLat) / 2,
      (bounds.minLng + bounds.maxLng) / 2,
    );
  }

  /// Handles map controller initialization
  void _onMapCreated(GoogleMapController controller) {
    _mapController = controller;
    _isMapInitialized = true;
    _fitRouteToBounds();
  }

  /// Fits the camera to show the entire route with appropriate padding
  Future<void> _fitRouteToBounds() async {
    if (!_isMapInitialized || _mapController == null || _routePoints.isEmpty) {
      return;
    }

    try {
      final bounds = _calculateRouteBounds(_routePoints);
      final latLngBounds = LatLngBounds(
        southwest: LatLng(bounds.minLat, bounds.minLng),
        northeast: LatLng(bounds.maxLat, bounds.maxLng),
      );

      await _mapController!.animateCamera(
        CameraUpdate.newLatLngBounds(latLngBounds, _mapPadding),
      );
    } catch (e) {
      // Silently handle camera animation errors
      // In production, consider logging to crash reporting service
    }
  }

  /// Builds the polyline set for the route visualization
  Set<Polyline> _buildPolylines() {
    if (_routePoints.length < _minRoutePointsForPolyline) {
      return {};
    }

    return {
      Polyline(
        polylineId: const PolylineId('trip_route'),
        points: _routePoints,
        color: AppColors.primary500,
        width: 5,
        geodesic: true,
        jointType: JointType.round,
        endCap: Cap.roundCap,
        startCap: Cap.roundCap,
      ),
    };
  }

  /// Builds markers for pickup and dropoff locations
  Set<Marker> _buildMarkers() {
    final markers = <Marker>{};
    final markerPositions = _getMarkerPositions();

    if (markerPositions.start != null) {
      markers.add(_createPickupMarker(markerPositions.start!));
    }

    if (markerPositions.end != null) {
      markers.add(_createDropoffMarker(markerPositions.end!));
    }

    return markers;
  }

  /// Gets the positions for start and end markers
  /// Prioritizes route points over direct coordinates
  _MarkerPositions _getMarkerPositions() {
    if (_routePoints.isNotEmpty) {
      return _MarkerPositions(
        start: _routePoints.first,
        end: _routePoints.last,
      );
    }

    return _MarkerPositions(
      start: widget.pickupLatLng,
      end: widget.dropoffLatLng,
    );
  }

  /// Creates a pickup marker with green color
  Marker _createPickupMarker(LatLng position) {
    return Marker(
      markerId: const MarkerId('pickup'),
      position: position,
      icon: BitmapDescriptor.defaultMarkerWithHue(BitmapDescriptor.hueGreen),
      infoWindow: InfoWindow(title: 'pickup_point'.tr()),
    );
  }

  /// Creates a dropoff marker with red color
  Marker _createDropoffMarker(LatLng position) {
    return Marker(
      markerId: const MarkerId('dropoff'),
      position: position,
      icon: BitmapDescriptor.defaultMarkerWithHue(BitmapDescriptor.hueRed),
      infoWindow: InfoWindow(title: 'dropoff_point'.tr()),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 1.sw,
      margin: EdgeInsets.symmetric(horizontal: 16.w),
      padding: EdgeInsets.all(20.w),
      decoration: AppDecorations.shadowCircularBorder(),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          TripRouteLocationSection(
            pickupLocation: widget.pickupLocation,
            dropoffLocation: widget.dropoffLocation,
          ),
          SizedBox(height: 20.h),
          const Divider(height: 1, color: AppColors.gray400),
          SizedBox(height: 20.h),
          TripRouteMetricsSection(
            duration: widget.duration,
            distance: widget.distance,
            waitingTime: widget.waitingTime,
          ),
          SizedBox(height: 20.h),
          TripRouteMapSection(
            initialCameraPosition:
                _initialCameraPosition ??
                const CameraPosition(
                  target: _defaultLocation,
                  zoom: _defaultZoom,
                ),
            polylines: _buildPolylines(),
            markers: _buildMarkers(),
            onMapCreated: _onMapCreated,
          ),
          16.sizedH,
        ],
      ),
    );
  }
}

/// Helper class to hold route bounds information
class RouteBounds {
  final double minLat;
  final double maxLat;
  final double minLng;
  final double maxLng;

  const RouteBounds({
    required this.minLat,
    required this.maxLat,
    required this.minLng,
    required this.maxLng,
  });
}

/// Helper class to hold marker positions
class _MarkerPositions {
  final LatLng? start;
  final LatLng? end;

  const _MarkerPositions({required this.start, required this.end});
}

