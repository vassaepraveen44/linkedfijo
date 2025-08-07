import 'package:flutter/material.dart';
import 'package:flutter_starter_kit/components/buttons/global_button2.dart';
import 'package:flutter_starter_kit/components/loaders/shimmer_loading.dart';
import 'package:flutter_starter_kit/components/text/text_widget.dart';
import 'package:flutter_starter_kit/providers/service_list_provider.dart';
import 'package:flutter_starter_kit/screens/DomesticJobCategoriesScreen/components/domestic_shimmer.dart';
import 'package:flutter_starter_kit/screens/QuickServiceSearchScreen/Providers/quick_service_filter_provider.dart';
import 'package:flutter_starter_kit/screens/ServicesScreen/listdata.dart';
import 'package:provider/provider.dart';
import 'package:sizer/sizer.dart';
import '../../constants/theme_constants.dart';
import '../../providers/help_profile_provider.dart';
import '../../utils/helpers/twl.dart';
import '../QuickServicesHomeScreen/components/appbar.dart';
import 'Providers/Top_location_provider.dart';
import 'components/Filter_location_map_screen.dart';
import 'service_profile_details.dart';

class ServiceListScreen extends StatefulWidget {
  const ServiceListScreen({super.key});

  @override
  State<ServiceListScreen> createState() => _ServiceListScreenState();
}

class _ServiceListScreenState extends State<ServiceListScreen> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      context.read<ServiceListProvider>().GetNearbyServiceProviders();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // appBar: ThemeConstants.transparentAppBar,
      backgroundColor: Colors.white,
      body: Padding(
        padding: EdgeInsets.symmetric(horizontal: 0.w, vertical: 3.1.h),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            GestureDetector(
              onTap: () async {
                await Navigator.push(
                  context,
                  MaterialPageRoute(builder: (_) => FilterMapScreen()),
                );
                // After returning from the MapScreen, the UI will rebuild with updated provider values
              },
              child: Consumer<TopLoactionProvider>(
                builder: (context, locationProvider, _) {
                  final hasLocation = locationProvider.city.isNotEmpty &&
                      locationProvider.area.isNotEmpty;
                  return Container(
                    height: 7.5.h,
                    width: 100.w,
                    decoration: BoxDecoration(
                      color: ThemeConstants.primary,
                      // boxShadow: [ThemeConstants.customBoxShadow]),
                    ),
                    child: Padding(
                      padding: EdgeInsets.symmetric(
                          horizontal: 2.1.w, vertical: 1.1.h),
                      child: Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Padding(
                            padding: EdgeInsets.only(top: 0.5.h),
                            child: Icon(
                              Icons.location_on,
                              size: 18,
                              color: ThemeConstants.whiteBackgroundCLR,
                            ),
                          ),
                          Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Padding(
                                padding:
                                    const EdgeInsets.symmetric(horizontal: 0),
                                child: GlobalText(
                                  text: hasLocation
                                      ? locationProvider.city
                                      : "Hyderabad",
                                  color: ThemeConstants.whiteBackgroundCLR,
                                  fontSize: 9.sp,
                                  fontWeight: FontWeight.w600,
                                ),
                              ),
                              Padding(
                                padding:
                                    const EdgeInsets.symmetric(horizontal: 0),
                                child: GlobalText(
                                  text: hasLocation
                                      ? locationProvider.area
                                      : "Madhapur",
                                  color: ThemeConstants.whiteBackgroundCLR,
                                  fontSize: 9.sp,
                                  fontWeight: FontWeight.w400,
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                  );
                },
              ),
            ),

            const FilterCommonAppBar(),
            // Expanded ListView to display the list of ServiceCards
            Expanded(
              child: Consumer<ServiceListProvider>(
                builder: (BuildContext context, provider, child) {
                  if (provider.isLoading) {
                    return ListView.builder(
                        shrinkWrap: true,
                        physics: ScrollPhysics(),
                        itemCount: 10,
                        itemBuilder: (_, i) {
                          return Center(
                              child: ShimmerLoading(
                            height: 25.h,
                          ));
                        });
                  }
                  if (provider.ServiceProviders == null ||
                      provider.ServiceProviders == "" ||
                      provider.ServiceProviders.isEmpty) {
                    return Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        SizedBox(
                          height: 30.5.h,
                        ),
                        const Center(
                            child: GlobalText(text: "NO Service Available")),
                      ],
                    );
                  }
                  print(
                      "providers length >>>${provider.ServiceProviders.length}");
                  return ListView.builder(
                    itemCount: provider.ServiceProviders.length,
                    physics: AlwaysScrollableScrollPhysics(),
                    itemBuilder: (context, index) {
                      final p = provider.ServiceProviders[index];
                      return ServiceCard(
                        name: p['name'],
                        location: '${p['area']}, ${p['city']}',
                        profession: p['service_category_name'].toString(),
                        experience:
                            '${p['experience_years'].toString()} yrs Experience',
                        rating: p['avg_rating'].toString() ?? "",
                        reviews: p['total_reviews'].toString() ?? "",
                        imageUrl: p['profile_image'].toString() ?? "",
                        isOnline: index % 2 == 0,
                        lastSeen: '',
                        onViewProfile: () {
                          // Navigate to the profile page when View Profile button is clicked

                          context.read<HelperProfileProvider>().providerIdFun =
                              p['id'].toString();

                          context
                                  .read<HelperProfileProvider>()
                                  .providerServiceIdFun =
                              p['provider_service_id'].toString();

                          Twl.navigateToScreenAnimated(
                              const HelperProfilePage(),
                              context: context);
                        },
                      );
                    },
                  );
                },
              ),
            ),
            // Global Button at the bottom
            // Spacer(),
            SizedBox(
              height: 60,
            ),
          ],
        ),
      ),
      floatingActionButtonLocation: FloatingActionButtonLocation.centerFloat,
      floatingActionButton: Padding(
        padding: EdgeInsets.symmetric(horizontal: 3.w, vertical: 2.h),
        child: SizedBox(
          width: double.infinity, // makes the button full-width
          child: GlobalNormalButton(
            text: 'Back',
            onPressed: () {
              Navigator.pop(context);
            },
          ),
        ),
      ),
    );
  }
}
