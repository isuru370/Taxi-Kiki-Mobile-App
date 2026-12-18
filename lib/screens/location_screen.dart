import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';

import '../bloc/location/location_bloc.dart';
import '../bloc/location/location_event.dart';
import '../bloc/location/location_state.dart';

class LocationScreen extends StatefulWidget {
  const LocationScreen({super.key});

  @override
  State<LocationScreen> createState() => _LocationScreenState();
}

class _LocationScreenState extends State<LocationScreen> {
  void _onMapCreated(GoogleMapController controller) {}

  @override
  void initState() {
    super.initState();
    context.read<LocationBloc>().add(LoadCurrentLocation());
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Map"),
      ),
      body: BlocBuilder<LocationBloc, LocationState>(
        builder: (context, state) {
          final initialLocation =
              state.currentLocation ?? const LatLng(29.3759, 47.9774);

          return GoogleMap(
            onMapCreated: _onMapCreated,
            initialCameraPosition:
                CameraPosition(target: initialLocation, zoom: 14),
            myLocationEnabled: true,
            myLocationButtonEnabled: true,
            markers: state.markers,
            polylines: {
              Polyline(
                polylineId: const PolylineId('route'),
                color: Colors.blue,
                width: 5,
                points: state.polylinePoints,
              ),
            },
          );
        },
      ),
    );
  }
}
