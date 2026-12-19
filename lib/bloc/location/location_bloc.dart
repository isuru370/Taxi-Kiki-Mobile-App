import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';

import '../../services/location_service.dart';

// ---- events ----
sealed class LocationEvent extends Equatable {
  const LocationEvent();
  @override
  List<Object?> get props => [];
}

class LoadCurrentLocation extends LocationEvent {
  const LoadCurrentLocation();
}

class PickupSelected extends LocationEvent {
  final LatLng point;
  const PickupSelected(this.point);
  @override
  List<Object?> get props => [point];
}

// ---- state ----
class LocationState extends Equatable {
  final bool loading;
  final LocationStatus? status;
  final LatLng? currentLocation;
  final LatLng? pickup;

  const LocationState({
    this.loading = false,
    this.status,
    this.currentLocation,
    this.pickup,
  });

  LocationState copyWith({
    bool? loading,
    LocationStatus? status,
    LatLng? currentLocation,
    LatLng? pickup,
  }) =>
      LocationState(
        loading: loading ?? this.loading,
        status: status ?? this.status,
        currentLocation: currentLocation ?? this.currentLocation,
        pickup: pickup ?? this.pickup,
      );

  @override
  List<Object?> get props => [loading, status, currentLocation, pickup];
}

// ---- bloc ----
class LocationBloc extends Bloc<LocationEvent, LocationState> {
  final LocationService _service;

  LocationBloc(this._service) : super(const LocationState()) {
    on<LoadCurrentLocation>(_onLoad);
    on<PickupSelected>((e, emit) => emit(state.copyWith(pickup: e.point)));
  }

  Future<void> _onLoad(
    LoadCurrentLocation event,
    Emitter<LocationState> emit,
  ) async {
    emit(state.copyWith(loading: true));
    final result = await _service.getCurrentPosition();
    final pos = result.position;
    final here = pos == null ? null : LatLng(pos.latitude, pos.longitude);
    emit(state.copyWith(
      loading: false,
      status: result.status,
      currentLocation: here,
      pickup: state.pickup ?? here,
    ));
  }
}
