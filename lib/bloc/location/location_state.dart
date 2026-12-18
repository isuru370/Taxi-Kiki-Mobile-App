import 'package:equatable/equatable.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';

class LocationState extends Equatable {
  final LatLng? currentLocation;
  final Set<Marker> markers;
  final List<LatLng> polylinePoints;

  const LocationState({
    this.currentLocation,
    this.markers = const {},
    this.polylinePoints = const [],
  });

  LocationState copyWith({
    LatLng? currentLocation,
    Set<Marker>? markers,
    List<LatLng>? polylinePoints,
  }) {
    return LocationState(
      currentLocation: currentLocation ?? this.currentLocation,
      markers: markers ?? this.markers,
      polylinePoints: polylinePoints ?? this.polylinePoints,
    );
  }

  @override
  List<Object?> get props => [currentLocation, markers, polylinePoints];
}
