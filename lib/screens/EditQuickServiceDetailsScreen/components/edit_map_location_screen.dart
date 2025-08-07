import 'package:flutter/material.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:geolocator/geolocator.dart';
import 'package:geocoding/geocoding.dart';
import 'package:google_places_flutter/google_places_flutter.dart';

import '../../../constants/google_map_key.dart';

// class EditMapLocationScreen extends StatefulWidget {
//   @override
//   _EditMapLocationScreenState createState() => _EditMapLocationScreenState();
// }

// class _EditMapLocationScreenState extends State<EditMapLocationScreen> {
//   late GoogleMapController _controller;
//   LatLng? _pickedLocation;
//   String city = '';
//   String area = '';
//   double? latitude;
//   double? longitude;

//   Future<void> _getCurrentLocation() async {
//     final position = await Geolocator.getCurrentPosition(
//         desiredAccuracy: LocationAccuracy.high);
//     _controller.animateCamera(CameraUpdate.newLatLngZoom(
//         LatLng(position.latitude, position.longitude), 15));
//   }

//   Future<void> _getAddressFromLatLng(LatLng position) async {
//     final placemarks =
//         await placemarkFromCoordinates(position.latitude, position.longitude);
//     final place = placemarks.first;
//     setState(() {
//       city = place.locality ?? '';
//       area = place.subLocality ?? place.name ?? '';
//       latitude = position.latitude;
//       longitude = position.longitude;
//     });
//   }

//   Widget _locationInfoBox() {
//     return Container(
//       width: double.infinity,
//       padding: const EdgeInsets.all(12),
//       decoration: BoxDecoration(
//         color: Colors.white,
//         borderRadius: BorderRadius.vertical(top: Radius.circular(16)),
//         boxShadow: [BoxShadow(color: Colors.black26, blurRadius: 6)],
//       ),
//       child: Column(
//         mainAxisSize: MainAxisSize.min,
//         children: [
//           Text('City: $city', style: TextStyle(fontSize: 16)),
//           Text('Area: $area', style: TextStyle(fontSize: 16)),
//           Text('Latitude: ${latitude?.toStringAsFixed(5)}',
//               style: TextStyle(fontSize: 16)),
//           Text('Longitude: ${longitude?.toStringAsFixed(5)}',
//               style: TextStyle(fontSize: 16)),
//           const SizedBox(height: 10),
//           SizedBox(
//             width: double.infinity,
//             child: ElevatedButton(
//               style: ElevatedButton.styleFrom(
//                 padding:
//                     const EdgeInsets.symmetric(vertical: 12, horizontal: 24),
//               ),
//               onPressed: () {
//                 Navigator.pop(context, {
//                   'city': city,
//                   'area': area,
//                   'latitude': latitude,
//                   'longitude': longitude,
//                 });
//               },
//               child: Text("Select This Location"),
//             ),
//           ),
//         ],
//       ),
//     );
//   }

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(title: Text("Pick Location")),
//       body: Stack(
//         children: [
//           GoogleMap(
//             initialCameraPosition: CameraPosition(
//               target: LatLng(20.5937, 78.9629), // Default location (India)
//               zoom: 5,
//             ),
//             onMapCreated: (controller) {
//               _controller = controller;
//               _getCurrentLocation();
//             },
//             onTap: (LatLng position) async {
//               setState(() {
//                 _pickedLocation = position;
//               });
//               await _getAddressFromLatLng(position);
//             },
//             markers: _pickedLocation != null
//                 ? {
//                     Marker(
//                       markerId: MarkerId('picked'),
//                       position: _pickedLocation!,
//                     ),
//                   }
//                 : {},
//           ),
//           if (_pickedLocation != null)
//             Align(
//               alignment: Alignment.bottomCenter,
//               child: _locationInfoBox(),
//             ),
//         ],
//       ),
//     );
//   }
// }

class EditMapLocationScreen extends StatefulWidget {
  @override
  _EditMapLocationScreenState createState() => _EditMapLocationScreenState();
}

class _EditMapLocationScreenState extends State<EditMapLocationScreen> {
  late GoogleMapController _controller;
  LatLng? _pickedLocation;
  String city = '';
  String area = '';
  double? latitude;
  double? longitude;
  final TextEditingController searchController = TextEditingController();

  Future<void> _getCurrentLocation() async {
    final position = await Geolocator.getCurrentPosition(
        desiredAccuracy: LocationAccuracy.high);
    _controller.animateCamera(CameraUpdate.newLatLngZoom(
        LatLng(position.latitude, position.longitude), 15));
  }

  Future<void> _getAddressFromLatLng(LatLng position) async {
    final placemarks =
        await placemarkFromCoordinates(position.latitude, position.longitude);
    final place = placemarks.first;
    setState(() {
      city = place.locality ?? '';
      area = place.subLocality ?? place.name ?? '';
      latitude = position.latitude;
      longitude = position.longitude;
    });
  }

  Widget _locationInfoBox() {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.vertical(top: Radius.circular(16)),
        boxShadow: [BoxShadow(color: Colors.black26, blurRadius: 6)],
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Text('City: $city', style: TextStyle(fontSize: 16)),
          Text('Area: $area', style: TextStyle(fontSize: 16)),
          Text('Latitude: ${latitude?.toStringAsFixed(5)}',
              style: TextStyle(fontSize: 16)),
          Text('Longitude: ${longitude?.toStringAsFixed(5)}',
              style: TextStyle(fontSize: 16)),
          const SizedBox(height: 10),
          SizedBox(
            width: double.infinity,
            child: ElevatedButton(
              style: ElevatedButton.styleFrom(
                padding:
                    const EdgeInsets.symmetric(vertical: 12, horizontal: 24),
              ),
              onPressed: () {
                Navigator.pop(context, {
                  'city': city,
                  'area': area,
                  'latitude': latitude,
                  'longitude': longitude,
                });
              },
              child: Text("Select This Location"),
            ),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Pick Location")),
      body: Stack(
        children: [
          GoogleMap(
            initialCameraPosition: CameraPosition(
              target: LatLng(20.5937, 78.9629),
              zoom: 5,
            ),
            onMapCreated: (controller) {
              _controller = controller;
              _getCurrentLocation();
            },
            onTap: (LatLng position) async {
              setState(() {
                _pickedLocation = position;
              });
              await _getAddressFromLatLng(position);
            },
            markers: _pickedLocation != null
                ? {
                    Marker(
                      markerId: MarkerId('picked'),
                      position: _pickedLocation!,
                    ),
                  }
                : {},
          ),

          // Google Places Search Box
          Positioned(
            top: 10,
            left: 15,
            right: 15,
            child: Container(
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(8),
              ),
              child: GooglePlaceAutoCompleteTextField(
                textEditingController: searchController,
                googleAPIKey: MapConstants.googleMapKey,
                inputDecoration: InputDecoration(
                  hintText: "Search location",
                  contentPadding: EdgeInsets.all(12),
                  border: InputBorder.none,
                ),
                debounceTime: 800,
                countries: ["in"],
                isLatLngRequired: true,
                getPlaceDetailWithLatLng: (prediction) async {
                  double lat = double.parse(prediction.lat!);
                  double lng = double.parse(prediction.lng!);
                  final position = LatLng(lat, lng);

                  setState(() {
                    _pickedLocation = position;
                  });

                  await _controller
                      .animateCamera(CameraUpdate.newLatLngZoom(position, 15));

                  await _getAddressFromLatLng(position);
                },
                itemClick: (prediction) {
                  searchController.text = prediction.description!;
                  searchController.selection = TextSelection.fromPosition(
                    TextPosition(offset: prediction.description!.length),
                  );
                },
              ),
            ),
          ),

          if (_pickedLocation != null)
            Align(
              alignment: Alignment.bottomCenter,
              child: _locationInfoBox(),
            ),
        ],
      ),
    );
  }
}
