import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:driver_app/src/core/dependency_injection/service_locator.dart';
import 'package:driver_app/src/features/trip/presentation/bloc/trip_bloc.dart';

class MapPage extends StatelessWidget {
  const MapPage({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => di<TripBloc>(),
      child: Scaffold(
        appBar: AppBar(
          title: const Text('Map Page'),
        ),
        body: BlocConsumer<TripBloc, TripState>(
          listener: (context, state) {
            if (state is TripError) {
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(content: Text(state.message)),
              );
            } else if (state is DriverOnline) {
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(content: Text('You are now Online')),
              );
            } else if (state is DriverOffline) {
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(content: Text('You are now Offline')),
              );
            } else if (state is DriverOnBreak) {
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(content: Text('You are on Break')),
              );
            } else if (state is TripRequestReceived) {
              showDialog(
                context: context,
                builder: (context) => AlertDialog(
                  title: const Text('New Trip Request'),
                  content: Text('Request Data: ${state.requestData}'),
                  actions: [
                    TextButton(
                      onPressed: () => Navigator.pop(context),
                      child: const Text('Close'),
                    ),
                  ],
                ),
              );
            } else if (state is TripCancelled) {
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(content: Text('Trip Cancelled')),
              );
            }
          },
          builder: (context, state) {
            return Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  if (state is TripLoading)
                    const CircularProgressIndicator()
                  else ...[
                    ElevatedButton(
                      onPressed: () {
                        context.read<TripBloc>().add(GoOnlineEvent());
                      },
                      style: ElevatedButton.styleFrom(backgroundColor: Colors.green),
                      child: const Text('Online'),
                    ),
                    const SizedBox(height: 16),
                    ElevatedButton(
                      onPressed: () {
                        context.read<TripBloc>().add(GoOnBreakEvent());
                      },
                      style: ElevatedButton.styleFrom(backgroundColor: Colors.orange),
                      child: const Text('Break'),
                    ),
                    const SizedBox(height: 16),
                    ElevatedButton(
                      onPressed: () {
                        context.read<TripBloc>().add(GoOfflineEvent());
                      },
                      style: ElevatedButton.styleFrom(backgroundColor: Colors.red),
                      child: const Text('Offline'),
                    ),
                  ],
                ],
              ),
            );
          },
        ),
      ),
    );
  }
}
