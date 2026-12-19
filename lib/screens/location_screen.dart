import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';

import '../bloc/location/location_bloc.dart';
import '../config/app_config.dart';
import '../l10n/app_localizations.dart';
import '../services/contact_service.dart';
import '../services/location_service.dart';
import '../theme/app_theme.dart';
import '../widgets/contact_buttons.dart';

class LocationScreen extends StatefulWidget {
  const LocationScreen({super.key});

  @override
  State<LocationScreen> createState() => _LocationScreenState();
}

class _LocationScreenState extends State<LocationScreen> {
  GoogleMapController? _map;

  @override
  void initState() {
    super.initState();
    context.read<LocationBloc>().add(const LoadCurrentLocation());
  }

  @override
  void dispose() {
    _map?.dispose();
    super.dispose();
  }

  void _moveTo(LatLng p) =>
      _map?.animateCamera(CameraUpdate.newLatLngZoom(p, 16));

  String _statusText(AppLocalizations l, LocationStatus s) => switch (s) {
        LocationStatus.serviceOff => l.locationServiceOff,
        LocationStatus.denied => l.locationDenied,
        LocationStatus.deniedForever => l.locationDeniedForever,
        LocationStatus.ready => '',
      };

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context);

    return Scaffold(
      extendBodyBehindAppBar: true,
      appBar: AppBar(title: Text(l.mapTitle)),
      body: BlocConsumer<LocationBloc, LocationState>(
        listenWhen: (a, b) => a.currentLocation != b.currentLocation,
        listener: (_, s) {
          if (s.currentLocation != null) _moveTo(s.currentLocation!);
        },
        builder: (context, state) {
          final start = state.currentLocation ??
              const LatLng(AppConfig.defaultLat, AppConfig.defaultLng);
          final pickup = state.pickup;
          final blocked =
              state.status != null && state.status != LocationStatus.ready;

          return Stack(children: [
            GoogleMap(
              initialCameraPosition: CameraPosition(target: start, zoom: 14),
              onMapCreated: (c) {
                _map = c;
                if (state.currentLocation != null) _moveTo(state.currentLocation!);
              },
              myLocationEnabled: state.status == LocationStatus.ready,
              myLocationButtonEnabled: false,
              zoomControlsEnabled: false,
              mapToolbarEnabled: false,
              padding: const EdgeInsets.only(bottom: 220),
              onTap: (p) =>
                  context.read<LocationBloc>().add(PickupSelected(p)),
              markers: {
                if (pickup != null)
                  Marker(markerId: const MarkerId('pickup'), position: pickup),
              },
            ),
            if (state.loading)
              const Align(
                alignment: Alignment.topCenter,
                child: Padding(
                  padding: EdgeInsets.only(top: 110),
                  child: Card(
                    child: Padding(
                      padding: EdgeInsets.all(12),
                      child: SizedBox(
                          width: 22,
                          height: 22,
                          child: CircularProgressIndicator(strokeWidth: 3)),
                    ),
                  ),
                ),
              ),
            Positioned(
              left: 16,
              right: 16,
              bottom: 16 + MediaQuery.paddingOf(context).bottom,
              child: Card(
                elevation: 6,
                shadowColor: Colors.black26,
                child: Padding(
                  padding: const EdgeInsets.all(16),
                  child: Column(mainAxisSize: MainAxisSize.min, children: [
                    if (blocked) ...[
                      Text(_statusText(l, state.status!),
                          textAlign: TextAlign.center,
                          style: const TextStyle(height: 1.4)),
                      const SizedBox(height: 10),
                      Row(children: [
                        Expanded(
                          child: OutlinedButton(
                            onPressed: () => context
                                .read<LocationBloc>()
                                .add(const LoadCurrentLocation()),
                            child: Text(l.tryAgain),
                          ),
                        ),
                        if (state.status != LocationStatus.denied) ...[
                          const SizedBox(width: 10),
                          Expanded(
                            child: OutlinedButton(
                              onPressed: () {
                                final svc = LocationService();
                                state.status == LocationStatus.serviceOff
                                    ? svc.openLocationSettings()
                                    : svc.openAppSettings();
                              },
                              child: Text(l.openSettings),
                            ),
                          ),
                        ],
                      ]),
                    ] else
                      Row(children: [
                        const Icon(Icons.touch_app_rounded,
                            color: AppColors.goldDeep),
                        const SizedBox(width: 10),
                        Expanded(child: Text(l.pickupHint)),
                        IconButton.filledTonal(
                          tooltip: l.useMyLocation,
                          onPressed: () {
                            final here = state.currentLocation;
                            if (here != null) {
                              context
                                  .read<LocationBloc>()
                                  .add(PickupSelected(here));
                              _moveTo(here);
                            } else {
                              context
                                  .read<LocationBloc>()
                                  .add(const LoadCurrentLocation());
                            }
                          },
                          icon: const Icon(Icons.my_location_rounded),
                        ),
                      ]),
                    const SizedBox(height: 14),
                    WhatsAppButton(
                      label: l.sendPickup,
                      message: pickup == null
                          ? l.quoteMessage
                          : l.pickupMessage(ContactService.mapsLink(
                                  pickup.latitude, pickup.longitude)
                              .toString()),
                    ),
                  ]),
                ),
              ),
            ),
          ]);
        },
      ),
    );
  }
}
