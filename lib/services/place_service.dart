import 'package:http/http.dart' as http;
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'dart:convert';

const String googleAPIKey = 'AIzaSyDSCTa8X9CoI6burbP50vZvjHi-OEM0NPc';

class PlaceService {
  Future<LatLng?> fetchCoordinatesFromAddress(String query) async {
    final url = 'https://maps.googleapis.com/maps/api/geocode/json?address=$query&key=$googleAPIKey';

    final response = await http.get(Uri.parse(url));
    final data = json.decode(response.body);

    if (data['status'] == 'OK') {
      final lat = data['results'][0]['geometry']['location']['lat'];
      final lng = data['results'][0]['geometry']['location']['lng'];
      return LatLng(lat, lng);
    }
    return null;
  }
}
