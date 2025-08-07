import 'package:flutter/material.dart';
import 'package:geolocator/geolocator.dart';
import 'package:geocoding/geocoding.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';

class TopLoactionProvider with ChangeNotifier {
  double? latitude;
  double? longitude;
  String city = '';
  String area = '';

  Future<void> setLocation(LatLng latLng) async {
    latitude = latLng.latitude;
    longitude = latLng.longitude;

    List<Placemark> placemarks = await placemarkFromCoordinates(latitude!, longitude!);
    if (placemarks.isNotEmpty) {
      Placemark place = placemarks.first;
      city = place.locality ?? '';
      area = place.subLocality ?? '';
    }

    notifyListeners();
  }
 Future<void> searchLocation(String query) async {
    try {
      List<Location> locations = await locationFromAddress(query);
      if (locations.isNotEmpty) {
        await setLocation(LatLng(locations.first.latitude, locations.first.longitude));
      }
    } catch (e) {
      print('Error searching location: $e');
    }
  }
  Future<void> getCurrentLocation() async {
    Position position = await Geolocator.getCurrentPosition(desiredAccuracy: LocationAccuracy.high);
    await setLocation(LatLng(position.latitude, position.longitude));
  }
}

//  Future<void> getCurrentLocation() async {
//     Position position = await Geolocator.getCurrentPosition(desiredAccuracy: LocationAccuracy.high);
//     await setLocation(LatLng(position.latitude, position.longitude));
//   }