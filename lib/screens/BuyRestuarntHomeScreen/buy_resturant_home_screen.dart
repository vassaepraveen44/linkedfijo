import 'package:flutter/material.dart';
import 'package:flutter_starter_kit/components/text/text_widget.dart';
import 'package:flutter_starter_kit/constants/image_constants.dart';
import 'package:flutter_starter_kit/constants/theme_constants.dart';
import 'package:flutter_starter_kit/screens/BuyRestuarntHomeScreen/components/recent_listing_card.dart';
import 'package:sizer/sizer.dart';
import '../../components/no_internet_widget.dart';
import '../../components/text/custom_app_bar.dart';
import '../../utils/helpers/twl.dart';
import '../QuickServicesHomeScreen/components/appbar.dart';

import '../RestaurantFormScreen/restaurant_form_screen.dart';
import '../ResturantOverViewScreen/resturant_overview_screen.dart';
import 'components/buy_top_card.dart';

class BuyRestuarntHomeScreen extends StatefulWidget {
  const BuyRestuarntHomeScreen({super.key});

  @override
  State<BuyRestuarntHomeScreen> createState() => _BuyRestuarntHomeScreenState();
}

class _BuyRestuarntHomeScreenState extends State<BuyRestuarntHomeScreen> {
  int bookMarkIndex = 0;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: ThemeConstants.whiteBackgroundCLR,
      appBar: ThemeConstants.transparentAppBar,
      body: InternetConnectionWrapper(
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              BuyTopCard(
                profileName: 'Hello John!',
                loactionDetails: 'Current Location',
                searchTap: () {},
                sellTap: () {
                  Twl.navigateToScreenAnimated(RestaurantFormScreen(),
                      context: context);
                },
              ),
              SizedBox(
                height: 2.1.h,
              ),
              // Recent Listings
              Padding(
                padding: EdgeInsets.symmetric(horizontal: 3.1.w, vertical: 0),
                child: GlobalText(
                  text: "Recent Listings",
                  fontSize: 10.sp,
                  fontWeight: FontWeight.w600,
                  color: ThemeConstants.blackColor,
                ),
              ),
        
              ListView.builder(
                  shrinkWrap: true,
                  scrollDirection: Axis.vertical,
                  physics: const ClampingScrollPhysics(),
                  itemCount: 10,
                  itemBuilder: (_, i) {
                    return GestureDetector(
                      onTap: () {
                        Twl.navigateToScreenAnimated(
                            const ResturantOverviewScreen(),
                            context: context);
                      },
                      child: Padding(
                        padding: EdgeInsets.symmetric(
                            horizontal: 3.1.w, vertical: 1.0.h),
                        child: RecentListingCard(
                          mainTitle: 'Dark Valley Restaurant',
                          locationName: 'Madhapur, Hyderbad',
                          priceAmount: '₹15,00,000',
                          restuarntSpclType:
                              'Dine-in Restaurant – Multi-Cuisine (Veg & Non-Veg)',
                          estYear: '2017',
                          capacityNum: '45',
                          sizeofResturant: '1,800 sq. ft.',
                          imageUrl: ImageConstants.services,
                          bookMarkTap: () {},
                        ),
                      ),
                    );
                  })
            ],
          ),
        ),
      ),
    );
  }
}
