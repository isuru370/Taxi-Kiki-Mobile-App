import 'package:equatable/equatable.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';

abstract class LocationEvent extends Equatable {
  const LocationEvent();

  @override
  List<Object> get props => [];
}

class LoadCurrentLocation extends LocationEvent {}

class GetDirectionsTo extends LocationEvent {
  final LatLng destination;

  const GetDirectionsTo(this.destination);

  @override
  List<Object> get props => [destination];
}

class SearchLocation extends LocationEvent {
  final String query;
  const SearchLocation(this.query);

  @override
  List<Object> get props => [query];
}
