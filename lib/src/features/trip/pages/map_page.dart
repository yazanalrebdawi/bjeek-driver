import 'dart:async';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:driver_app/src/core/dependency_injection/service_locator.dart';
import 'package:driver_app/src/features/trip/presentation/bloc/trip_bloc.dart';
import 'package:driver_app/src/features/trip/data/models/trip_request_model.dart';

class MapPage extends StatefulWidget {
  const MapPage({Key? key}) : super(key: key);

  @override
  State<MapPage> createState() => _MapPageState();
}

class _MapPageState extends State<MapPage> {
  GoogleMapController? _mapController;
  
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
            ),

            Positioned(
              top: 50,
              left: 20,
              right: 20,
              child: BlocConsumer<TripBloc, TripState>(
                listener: (context, state) {
                   if (state is TripError) {
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(content: Text(state.message)),
                    );
                  } else if (state is TripRequestReceived) {
                    _showTripRequestDialog(context, state.requestData);
                  } else if (state is TripCancelled) {
                     ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(content: Text('Trip Cancelled')),
                    );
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
           ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text("Menu Clicked")));
        }),
        
        const Spacer(),
        GestureDetector(
          onTap: () => _showStatusSelectionDialog(context),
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
                        alignment: isOnline ? Alignment.centerRight : Alignment.centerLeft,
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
           ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text("Profile Clicked")));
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

  void _showStatusSelectionDialog(BuildContext context) {
    showModalBottomSheet(
      context: context,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (_) {
        return SafeArea(
          child: Wrap(
            children: [
              ListTile(
                leading: const Icon(Icons.check_circle, color: Color(0xFF259244)),
                title: const Text('Go Online'),
                onTap: () {
                  context.read<TripBloc>().add(GoOnlineEvent());
                  Navigator.pop(context);
                },
              ),
              ListTile(
                leading: const Icon(Icons.pause_circle_filled, color: Colors.orange),
                title: const Text('Go On Break'),
                onTap: () {
                  context.read<TripBloc>().add(GoOnBreakEvent());
                  Navigator.pop(context);
                },
              ),
              ListTile(
                leading: const Icon(Icons.cancel, color: Colors.grey),
                title: const Text('Go Offline'),
                onTap: () {
                  context.read<TripBloc>().add(GoOfflineEvent());
                  Navigator.pop(context);
                },
              ),
            ],
          ),
        );
      },
    );
  }
  void _showTripRequestDialog(BuildContext context, TripRequestModel request) {
    showModalBottomSheet(
      context: context,
      isDismissible: false,
      enableDrag: false,
      backgroundColor: Colors.transparent,
      builder: (dialogContext) {
        return WillPopScope(
          onWillPop: () async => false,
          child: Container(
            margin: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(24),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withOpacity(0.2),
                  blurRadius: 20,
                  offset: const Offset(0, 10),
                ),
              ],
            ),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Padding(
                  padding: const EdgeInsets.fromLTRB(16, 16, 16, 8),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Container(
                        width: 40,
                        height: 40,
                        decoration: const BoxDecoration(
                          shape: BoxShape.circle,
                          color: Color(0xFF259244), // Green
                        ),
                        child: Center(
                          child: Text(
                            "${request.timeoutSeconds}", 
                            style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
                          ),
                        ),
                      ),

                      Column(
                        children: [
                          Text(
                            "Estimated Earnings",
                            style: TextStyle(color: Colors.grey[600], fontSize: 12),
                          ),
                          const SizedBox(height: 4),
                          Text(
                            "${request.estimatedFare.toStringAsFixed(0)} SAR",
                            style: const TextStyle(
                              color: Color(0xFF259244), 
                              fontWeight: FontWeight.bold, 
                              fontSize: 24
                            ),
                          ),
                        ],
                      ),

                      GestureDetector(
                        onTap: () {
                           Navigator.pop(dialogContext);
                        },
                        child: Container(
                          padding: const EdgeInsets.all(8),
                          decoration: BoxDecoration(
                            shape: BoxShape.circle,
                            color: Colors.grey[200],
                          ),
                          child: const Icon(Icons.close, size: 20, color: Colors.black54),
                        ),
                      ),
                    ],
                  ),
                ),
                
                const Divider(),

                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
                  child: Column(
                    children: [
                      Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                           Column(
                             children: [
                               const Icon(Icons.circle, color: Color(0xFF259244), size: 12),
                               Container(
                                 width: 2,
                                 height: 30,
                                 color: Colors.grey[300],
                                 margin: const EdgeInsets.symmetric(vertical: 2),
                               ),
                             ],
                           ),
                           const SizedBox(width: 12),
                           Expanded(
                             child: Column(
                               crossAxisAlignment: CrossAxisAlignment.start,
                               children: [
                                 Row(
                                   children: [
                                     Text("2 min (300m away)", 
                                       style: TextStyle(
                                         color: const Color(0xFF259244), 
                                         fontWeight: FontWeight.bold,
                                         fontSize: 12
                                       )
                                     ),
                                   ],
                                 ),
                                 Text(
                                   request.pickupLocation.address,
                                   style: const TextStyle(color: Colors.black87, fontSize: 14),
                                   maxLines: 1,
                                   overflow: TextOverflow.ellipsis,
                                 ),
                               ],
                             ),
                           ),
                        ],
                      ),
                      Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                           const Icon(Icons.square, color: Colors.black, size: 12),
                           const SizedBox(width: 12),
                           Expanded(
                             child: Column(
                               crossAxisAlignment: CrossAxisAlignment.start,
                               children: [
                                 Text(
                                   "${request.durationMinutes.toInt()} min (${request.distanceKm.toStringAsFixed(1)} km)",
                                   style: TextStyle(
                                     color: Colors.grey[600], 
                                     fontWeight: FontWeight.bold,
                                     fontSize: 12
                                   )
                                 ),
                                 Text(
                                   request.dropoffLocation.address,
                                   style: const TextStyle(color: Colors.black87, fontSize: 14),
                                   maxLines: 1,
                                   overflow: TextOverflow.ellipsis,
                                 ),
                               ],
                             ),
                           ),
                        ],
                      ),
                    ],
                  ),
                ),
                
                const SizedBox(height: 10),
                Padding(
                  padding: const EdgeInsets.all(16.0),
                  child: SizedBox(
                    width: double.infinity,
                    child: ElevatedButton(
                      onPressed: () {
                        Navigator.pop(dialogContext);
                        ScaffoldMessenger.of(context).showSnackBar(
                          const SnackBar(content: Text("Request Accepted!")),
                        );
                      },
                      style: ElevatedButton.styleFrom(
                        backgroundColor: const Color(0xFF259244), // Green
                        foregroundColor: Colors.white,
                        padding: const EdgeInsets.symmetric(vertical: 16),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                        elevation: 0,
                      ),
                      child: const Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Icon(Icons.check, color: Colors.white),
                          SizedBox(width: 8),
                          Text(
                            "Accept Request",
                            style: TextStyle(
                              fontSize: 16, 
                              fontWeight: FontWeight.bold
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}
