import 'package:flutter/material.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:provider/provider.dart';
import 'package:sizer/sizer.dart';
import '../../../constants/image_constants.dart';
import '../../../constants/theme_constants.dart';
import '../../../providers/service_list_provider.dart';
import '../../../utils/helpers/twl.dart';
import '../Providers/Top_location_provider.dart';

class FilterMapScreen extends StatefulWidget {
  @override
  _FilterMapScreenState createState() => _FilterMapScreenState();
}

class _FilterMapScreenState extends State<FilterMapScreen> {
  late GoogleMapController mapController;
  final TextEditingController _searchController = TextEditingController();

  @override
  void initState() {
    super.initState();
    Provider.of<TopLoactionProvider>(context, listen: false)
        .getCurrentLocation();
  }

  @override
  Widget build(BuildContext context) {
    final provider = Provider.of<TopLoactionProvider>(context);

    if (provider.latitude == null) {
      return Scaffold(body: Center(child: CircularProgressIndicator()));
    }

    return Scaffold(
      appBar: AppBar(
        automaticallyImplyLeading: false,
        title: Text('Select Location'),
        leading: InkWell(
          onTap: () {
            Twl.navigateBack();
            context
                .read<ServiceListProvider>()
                .GetNearbyServiceProviderswithFilter(context);
          },
          child: Padding(
            padding: EdgeInsets.all(1.9.h),
            child: Image.asset(
              ImageConstants.backarrow,
              color: ThemeConstants.blackColor,
            ),
          ),
        ),
        bottom: PreferredSize(
          preferredSize: Size.fromHeight(60),
          child: Padding(
            padding: EdgeInsets.all(8.0),
            child: TextField(
              controller: _searchController,
              decoration: InputDecoration(
                hintText: 'Search location',
                filled: true,
                fillColor: Colors.white,
                suffixIcon: IconButton(
                  icon: Icon(Icons.search),
                  onPressed: () {
                    if (_searchController.text.isNotEmpty) {
                      provider.searchLocation(_searchController.text);
                    }
                  },
                ),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(8),
                ),
              ),
              onSubmitted: (value) {
                if (value.isNotEmpty) {
                  provider.searchLocation(value);
                }
              },
            ),
          ),
        ),
      ),
      body: GoogleMap(
        initialCameraPosition: CameraPosition(
          target: LatLng(provider.latitude!, provider.longitude!),
          zoom: 15,
        ),
        onMapCreated: (controller) => mapController = controller,
        onTap: (LatLng tappedPoint) {
          provider.setLocation(tappedPoint);
        },
        markers: {
          Marker(
            markerId: MarkerId('selected'),
            position: LatLng(provider.latitude!, provider.longitude!),
          ),
        },
      ),
      bottomSheet: Container(
        color: Colors.white,
        padding: EdgeInsets.all(16),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text('City: ${provider.city}'),
            Text('Area: ${provider.area}'),
            Text('Latitude: ${provider.latitude}'),
            Text('Longitude: ${provider.longitude}'),
          ],
        ),
      ),
    );
  }
}
