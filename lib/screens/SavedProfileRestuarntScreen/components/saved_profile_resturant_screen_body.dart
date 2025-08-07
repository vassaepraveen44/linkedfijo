import 'package:flutter/material.dart';
import 'package:sizer/sizer.dart';

import '../../../components/no_internet_widget.dart';
import '../../../constants/image_constants.dart';
import '../../../utils/helpers/twl.dart';
import '../../BuyRestuarntHomeScreen/components/recent_listing_card.dart';
import '../../ResturantOverViewScreen/resturant_overview_screen.dart';

class SavedProfileRestuarntScreenBody extends StatelessWidget {
  const SavedProfileRestuarntScreenBody({super.key});

  @override
  Widget build(BuildContext context) {
    return InternetConnectionWrapper(
      child: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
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
    );
  }
}
