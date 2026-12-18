import 'dart:convert';
import 'package:flutter_polyline_points/flutter_polyline_points.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:http/http.dart' as http;
import 'package:equatable/equatable.dart';

const String googleAPIKey = 'AIzaSyDSCTa8X9CoI6burbP50vZvjHi-OEM0NPc';

class DirectionResult extends Equatable {
  final List<LatLng> polylinePoints;

  const DirectionResult({required this.polylinePoints});

  @override
  List<Object> get props => [polylinePoints];
}

class DirectionService {
  Future<DirectionResult?> getDirections({
    required LatLng origin,
    required LatLng destination,
  }) async {
    final url =
        'https://maps.googleapis.com/maps/api/directions/json?origin=${origin.latitude},${origin.longitude}&destination=${destination.latitude},${destination.longitude}&key=$googleAPIKey';

    final response = await http.get(Uri.parse(url));
    final data = json.decode(response.body);

    if (data['status'] == 'OK') {
      final points = PolylinePoints()
          .decodePolyline(data['routes'][0]['overview_polyline']['points']);
      final polyline = points.map((e) => LatLng(e.latitude, e.longitude)).toList();

      return DirectionResult(polylinePoints: polyline);
    }

    return null;
  }
}
