import 'package:flutter/material.dart';
import 'package:sizer/sizer.dart';

import '../../../constants/image_constants.dart';
import '../../../utils/helpers/twl.dart';
import '../../HotelAndRestaurantHireScreen/hotel_and_restaurant_hire_screen.dart';
import '../../HotelRestaurantJobCatScreen/hotel_and_restaurant_cat_screen.dart';
import '../../PostNewJobsScreen/components/job_option_card.dart';

class HotelAndResturantSelectionBody extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      child: Padding(
        padding: EdgeInsets.symmetric(horizontal: 3.2.w, vertical: 4.1.h),
        child: Column(
          children: [
            JobOptionCard(
              title: 'I want a Job',
              subtitle: 'Your skills make every\nhome better.',
              imagePath: ImageConstants.hotelJobCat,
              onTap: () {
                Twl.navigateToScreenAnimated(HotelAndRestaurantJobCatScreen(),
                    context: context);
              },
            ),
            SizedBox(
              height: 3.1.h,
            ),
            JobOptionCard(
                title: 'I want to hire',
                subtitle: 'Find trusted help for your home.',
                imagePath: ImageConstants.hotelJobHire,
                onTap: () {
                  // Handle employer tap
                  Twl.navigateToScreenAnimated(HotelAndRestaurentHireScreen(),
                      context: context);
                }),
          ],
        ),
      ),
    );
  }
}
