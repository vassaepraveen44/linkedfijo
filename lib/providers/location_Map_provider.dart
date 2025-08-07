import 'package:flutter/material.dart';
import 'package:geocoding/geocoding.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';

class LocationMapProvider extends ChangeNotifier {
  //  String _city = '';
  // String get city => _city;

  String _selectedLocation = '';
  String _city = '';
  String _area = '';
  double? _latitude;
  double? _longitude;
  GoogleMapController? controller;
  bool _mapInitialized = false;

  // Getters
  String get selectedLocation => _selectedLocation;
  String get city => _city;
  String get area => _area;
  double? get latitude => _latitude;
  double? get longitude => _longitude;
  bool get isMapInitialized => _mapInitialized;
  set cityFun(String value) {
    _city = value;
    notifyListeners();
  }

  set areaFun(String value) {
    _area = value;
    notifyListeners();
  }

  // Initialize map
  void initializeMap(GoogleMapController mapController) {
    controller = mapController;
    _mapInitialized = true;
    notifyListeners();
  }

  // Update location details
  void updateLocationDetails(String location, String city, String area) {
    _selectedLocation = location;
    _city = city;
    _area = area;
    notifyListeners();
  }

  // Set coordinates
  void setCoordinates(double lat, double lng) {
    _latitude = lat;
    _longitude = lng;
    notifyListeners();
  }

  // Get address from coordinates
  Future<void> getAddressFromLatLng(LatLng position) async {
    try {
      List<Placemark> placemarks = await placemarkFromCoordinates(
        position.latitude,
        position.longitude,
      );

      if (placemarks.isNotEmpty) {
        Placemark place = placemarks[0];
        _city = place.locality ?? '';
        _area = place.subLocality ?? '';
        _selectedLocation = '${place.locality}, ${place.subLocality}';
        notifyListeners();
      }
    } catch (e) {
      print('Error getting address: $e');
    }
  }

  @override
  void dispose() {
    controller?.dispose();
    super.dispose();
  }
}
