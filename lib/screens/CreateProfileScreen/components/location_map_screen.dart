import 'package:flutter/material.dart';
import 'package:geolocator/geolocator.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:google_places_flutter/google_places_flutter.dart';
import 'package:google_places_flutter/model/prediction.dart';
import 'package:provider/provider.dart';
import 'package:sizer/sizer.dart';

import '../../../components/buttons/global_button2.dart';
import '../../../components/text/text_widget.dart';
import '../../../constants/google_map_key.dart';
import '../../../constants/theme_constants.dart';
import '../../../providers/location_Map_provider.dart';

class LocationMapScreen extends StatefulWidget {
  @override
  _LocationMapScreenState createState() => _LocationMapScreenState();
}

class _LocationMapScreenState extends State<LocationMapScreen> {
  late LocationMapProvider mapProvider;
  Set<Marker> markers = {};
  final TextEditingController _searchController = TextEditingController();

  // @override
  // void initState() {
  //   super.initState();
  //   mapProvider = context.read<LocationMapProvider>();
  //   // Add initial marker if coordinates exist
  //   if (mapProvider.latitude != null && mapProvider.longitude != null) {
  //     _addMarker(LatLng(mapProvider.latitude!, mapProvider.longitude!));
  //   }
  // }

  void _addMarker(LatLng position) async {
    setState(() {
      markers.clear();
      markers.add(
        Marker(
          markerId: const MarkerId('selected_location'),
          position: position,
          draggable: true,
          onDragEnd: (newPosition) async {
            mapProvider.setCoordinates(
                newPosition.latitude, newPosition.longitude);
            await mapProvider.getAddressFromLatLng(newPosition);
          },
        ),
      );
    });
    // Get address when marker is added
    await mapProvider.getAddressFromLatLng(position);
  }

  @override
  void initState() {
    super.initState();
    mapProvider = context.read<LocationMapProvider>();

    _getCurrentLocation();
  }

  Future<void> _getCurrentLocation() async {
    // You may also handle permission checks here
    final position = await Geolocator.getCurrentPosition(
        desiredAccuracy: LocationAccuracy.high);

    final lat = position.latitude;
    final lng = position.longitude;

    mapProvider.setCoordinates(lat, lng);
    await mapProvider.getAddressFromLatLng(LatLng(lat, lng));

    _addMarker(LatLng(lat, lng));

    // Move the map camera to current location after map is created
    if (mapProvider.controller != null) {
      mapProvider.controller!.animateCamera(
        CameraUpdate.newLatLngZoom(LatLng(lat, lng), 15),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        FocusScope.of(context).unfocus();
      },
      child: Scaffold(
        appBar: AppBar(
          elevation: 2,
          surfaceTintColor: ThemeConstants.whiteBackgroundCLR,
          automaticallyImplyLeading: true,
          // leading: InkWell(
          //   onTap: () {
          //     Twl.navigateBack();
          //   },
          //   child: Padding(
          //     padding: EdgeInsets.all(1.9.h),
          //     child: Image.asset(
          //       ImageConstants.backarrow,
          //       color: ThemeConstants.blackColor,
          //     ),
          //   ),
          // ),
          backgroundColor: ThemeConstants.whiteBackgroundCLR,
          title: GlobalText(
            text: "Select Location",
            fontSize: 10.sp,
            color: ThemeConstants.blackColor,
            fontWeight: FontWeight.w700,
          ),
        ),
        body: Consumer<LocationMapProvider>(
          builder: (BuildContext context, mapProvider, Widget? child) {
            return Stack(
              children: [
                GoogleMap(
                  initialCameraPosition: CameraPosition(
                    target: LatLng(
                      mapProvider.latitude ?? 20.5937,
                      mapProvider.longitude ?? 78.9629,
                    ),
                    zoom: 15,
                  ),
                  onMapCreated: (GoogleMapController controller) {
                    mapProvider.initializeMap(controller);
                  },
                  myLocationEnabled: true,
                  myLocationButtonEnabled: true,
                  markers: markers,
                  onTap: (LatLng position) {
                    mapProvider.setCoordinates(
                        position.latitude, position.longitude);
                    _addMarker(position);
                  },
                ),
                SafeArea(
                  child: Padding(
                    padding: const EdgeInsets.all(16.0),
                    child: Column(
                      children: [
                        Container(
                          decoration: BoxDecoration(
                            color: Colors.white,
                            borderRadius: BorderRadius.circular(8),
                            boxShadow: [
                              BoxShadow(
                                color: Colors.grey.withOpacity(0.3),
                                spreadRadius: 1,
                                blurRadius: 5,
                              ),
                            ],
                          ),
                          child: GooglePlaceAutoCompleteTextField(
                            textEditingController: _searchController,
                            googleAPIKey: MapConstants.googleMapKey,
                            inputDecoration: InputDecoration(
                              hintText: "Search location",
                              border: InputBorder.none,
                              contentPadding: const EdgeInsets.symmetric(
                                horizontal: 16,
                                vertical: 12,
                              ),
                              prefixIcon: const Icon(Icons.search),
                              // suffixIcon: IconButton(
                              //   icon: const Icon(Icons.clear),
                              //   onPressed: () => _searchController.clear(),
                              // ),
                            ),
                            debounceTime: 800,
                            countries: ["in"],
                            isLatLngRequired: true,
                            getPlaceDetailWithLatLng:
                                (Prediction prediction) async {
                              if (prediction.lat != null &&
                                  prediction.lng != null) {
                                final latLng = LatLng(
                                  double.parse(prediction.lat!),
                                  double.parse(prediction.lng!),
                                );

                                mapProvider.setCoordinates(
                                    latLng.latitude, latLng.longitude);
                                _addMarker(latLng);

                                mapProvider.controller?.animateCamera(
                                  CameraUpdate.newLatLngZoom(latLng, 15),
                                );
                              }
                            },
                            itemClick: (Prediction prediction) async {
                              _searchController.text =
                                  prediction.description ?? '';
                              _searchController.selection =
                                  TextSelection.fromPosition(
                                TextPosition(
                                    offset: _searchController.text.length),
                              );

                              // Update location details when an item is clicked
                              if (prediction.lat != null &&
                                  prediction.lng != null) {
                                final latLng = LatLng(
                                  double.parse(prediction.lat!),
                                  double.parse(prediction.lng!),
                                );

                                mapProvider.setCoordinates(
                                    latLng.latitude, latLng.longitude);
                                _addMarker(latLng);

                                mapProvider.controller?.animateCamera(
                                  CameraUpdate.newLatLngZoom(latLng, 15),
                                );

                                // Get address details for the selected location
                                await mapProvider.getAddressFromLatLng(latLng);
                              }
                            },
                          ),
                        ),
                        const Spacer(),
                        Consumer<LocationMapProvider>(
                          builder: (context, provider, child) {
                            return Container(
                              padding: const EdgeInsets.all(16),
                              decoration: BoxDecoration(
                                color: Colors.white,
                                borderRadius: BorderRadius.circular(8),
                                boxShadow: [
                                  BoxShadow(
                                    color: Colors.grey.withOpacity(0.3),
                                    spreadRadius: 1,
                                    blurRadius: 5,
                                  ),
                                ],
                              ),
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                mainAxisSize: MainAxisSize.min,
                                children: [
                                  Text(
                                      'Selected Location: ${provider.selectedLocation}'),
                                  SizedBox(height: 1.6.h),
                                  Text('City: ${provider.city}'),
                                  SizedBox(height: 1.6.h),
                                  Text('Area: ${provider.area}'),
                                  SizedBox(height: 1.6.h),
                                  GlobalNormalButton(
                                      width: 100.w,
                                      text: "Confirm Location",
                                      onPressed: () {
                                        Navigator.pop(context, {
                                          'city': provider.city,
                                          'area': provider.area,
                                          'latitude': provider.latitude,
                                          'longitude': provider.longitude,
                                        });
                                      }),
                                ],
                              ),
                            );
                          },
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            );
          },
        ),
      ),
    );
  }
}
