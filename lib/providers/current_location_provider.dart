import 'dart:convert';

import 'package:flutter_riverpod/legacy.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:improved_places_app/models/place.dart';
import 'package:location/location.dart';
import 'package:http/http.dart' as http;

class CurrentLocationProvider extends StateNotifier<PlaceLocation?> {
  CurrentLocationProvider() : super(null);
  Future<void> getCurrentLocation() async {
    Location location = Location();
    bool serviceEnabled;
    PermissionStatus permissionGranted;
    LocationData getLocation;
    serviceEnabled = await location.serviceEnabled();
    if (serviceEnabled == false) {
      serviceEnabled = await location.requestService();
      if (!serviceEnabled) {
        return;
      }
    }
    permissionGranted = await location.hasPermission();
    if (permissionGranted != PermissionStatus.granted) {
      permissionGranted = await location.requestPermission();
      if (permissionGranted != PermissionStatus.granted) {
        return;
      }
    }
    getLocation = await location.getLocation();
    final lat = getLocation.latitude;
    final lng = getLocation.longitude;
    if (lat == null || lng == null) {
      return;
    }

    final url = Uri.parse(
      'https://places-backend-server-srfe.onrender.com/api/locatie?lat=$lat&lng=$lng',
    );
    final response = await http.get(url);
    final getResponse = jsonDecode(response.body);
    print(getResponse);
    final address = getResponse['results'][0]['formatted_address'];

    state = PlaceLocation(latitude: lat, longitude: lng, address: address);
  }

  Future<void> chooseLocation(LatLng place) async {
    final url = Uri.parse(
      'https://places-backend-server-srfe.onrender.com/api/locatie?lat=${place.latitude}&lng=${place.longitude}',
    );
    final response = await http.get(url);
    final resData = jsonDecode(response.body);
    final address = resData['results'][0]['formatted_address'];
    state = PlaceLocation(
      latitude: place.latitude,
      longitude: place.longitude,
      address: address,
    );
  }

  void resetLocation() {
    state = null;
  }
}

final currentLocationProvider =
    StateNotifierProvider<CurrentLocationProvider, PlaceLocation?>(
      (ref) => CurrentLocationProvider(),
    );
