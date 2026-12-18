import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import '../../services/location_service.dart';
import '../../services/place_service.dart'; // Assuming you have a place service
import 'location_event.dart';
import 'location_state.dart';

class LocationBloc extends Bloc<LocationEvent, LocationState> {
  final LocationService locationService;
  final PlaceService
      placeService; // This service fetches coordinates based on address

  LocationBloc(this.locationService, this.placeService)
      : super(const LocationState()) {
    on<LoadCurrentLocation>(_onLoadCurrentLocation);
    on<GetDirectionsTo>(_onGetDirectionsTo);
    on<SearchLocation>(_onSearchLocation); // Handling search location event
  }

  // Load the user's current location
  Future<void> _onLoadCurrentLocation(
    LoadCurrentLocation event,
    Emitter<LocationState> emit,
  ) async {
    final position = await locationService.getCurrentPosition();
    if (position != null) {
      final current = LatLng(position.latitude, position.longitude);
      final updatedMarkers = {
        Marker(
          markerId: const MarkerId('currentLocation'),
          position: current,
          infoWindow: const InfoWindow(title: 'You are here'),
        ),
      };

      emit(state.copyWith(
        currentLocation: current,
        markers: updatedMarkers,
      ));
    }
  }

  // Get directions to the selected destination
  Future<void> _onGetDirectionsTo(
    GetDirectionsTo event,
    Emitter<LocationState> emit,
  ) async {
    final origin = state.currentLocation;
    if (origin == null) return;

    // Add direction logic here
    // Update markers and polylines after fetching directions
  }

  // Handle location search
  Future<void> _onSearchLocation(
    SearchLocation event,
    Emitter<LocationState> emit,
  ) async {
    final coords = await placeService.fetchCoordinatesFromAddress(event.query);
    if (coords != null) {
      final newMarkers = Set<Marker>.from(state.markers)
        ..add(
          Marker(
            markerId: const MarkerId('searchedLocation'),
            position: coords,
            infoWindow: InfoWindow(title: event.query),
          ),
        );

      emit(state.copyWith(
        currentLocation: coords,
        markers: newMarkers,
      ));
    }
  }
}
