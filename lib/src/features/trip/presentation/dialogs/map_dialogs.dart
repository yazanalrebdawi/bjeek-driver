import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:driver_app/src/core/theme/app_colors.dart';
import 'package:easy_localization/easy_localization.dart';
import '../../data/models/trip_request_model.dart';
import '../bloc/trip_bloc.dart';
import '../widgets/trip_details_dialog.dart';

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
              title: Text('go_online'.tr()),
              onTap: () {
                context.read<TripBloc>().add(GoOnlineEvent());
                Navigator.pop(context);
              },
            ),
            ListTile(
              leading: const Icon(
                Icons.pause_circle_filled,
                color: Colors.orange,
              ),
              title: Text('go_on_break'.tr()),
              onTap: () {
                context.read<TripBloc>().add(GoOnBreakEvent());
                Navigator.pop(context);
              },
            ),
            ListTile(
              leading: const Icon(Icons.cancel, color: Colors.grey),
              title: Text('go_offline'.tr()),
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

void showTripRequestDialog(
  BuildContext context,
  TripRequestModel request, {
  VoidCallback? onCancel,
  VoidCallback? onClose,
}) {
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
            color: AppColors.sugarWhite,
            borderRadius: BorderRadius.circular(24),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withOpacity(0.2),
                blurRadius: 20,
                offset: const Offset(0, 10),
              ),
            ],
          ),
          child: TripDetailsBottomSheet(
            request: request,
            onAccept: () {
              Navigator.pop(dialogContext);
              context.read<TripBloc>().add(
                RespondToRideRequestEvent(
                  rideRequestId: request.rideRequestId,
                  accepted: true,
                ),
              );
            },
            onClose: onClose,
          ),
        ),
      );
    },
  );
}
