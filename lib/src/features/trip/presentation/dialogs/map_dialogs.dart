import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../data/models/trip_request_model.dart';
import '../bloc/trip_bloc.dart';


void showStatusSelectionDialog(BuildContext context) {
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
void showTripRequestDialog(BuildContext context, TripRequestModel request, {VoidCallback? onCancel}) {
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
                        // Clear map routes when cancel icon is clicked
                        if (onCancel != null) {
                          onCancel();
                        }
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
                      context.read<TripBloc>().add(
                        RespondToRideRequestEvent(
                          rideRequestId: request.rideRequestId,
                          accepted: true,
                        ),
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