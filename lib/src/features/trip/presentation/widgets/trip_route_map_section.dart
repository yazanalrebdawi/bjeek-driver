import 'package:flutter/material.dart';

import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';

/// Widget displaying the map with route visualization
class TripRouteMapSection extends StatefulWidget {
  final CameraPosition initialCameraPosition;
  final Set<Polyline> polylines;
  final Set<Marker> markers;
  final Function(GoogleMapController) onMapCreated;

  const TripRouteMapSection({
    super.key,
    required this.initialCameraPosition,
    required this.polylines,
    required this.markers,
    required this.onMapCreated,
  });

  @override
  State<TripRouteMapSection> createState() => _TripRouteMapSectionState();
}

class _TripRouteMapSectionState extends State<TripRouteMapSection> {
  static const double _mapHeight = 210.0;
  static const double _mapBorderRadius = 16.0;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: _mapHeight.h,
      child: ClipRRect(
        borderRadius: BorderRadius.circular(_mapBorderRadius.r),
        child: NotificationListener<ScrollNotification>(
          onNotification: (notification) => true,
          child: GoogleMap(
            onMapCreated: widget.onMapCreated,
            initialCameraPosition: widget.initialCameraPosition,
            mapType: MapType.normal,
            myLocationButtonEnabled: false,
            zoomControlsEnabled: false,
            scrollGesturesEnabled: true,
            zoomGesturesEnabled: true,
            tiltGesturesEnabled: true,
            rotateGesturesEnabled: true,
            mapToolbarEnabled: false,
            polylines: widget.polylines,
            markers: widget.markers,
          ),
        ),
      ),
    );
  }
}


