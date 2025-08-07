import 'package:flutter/material.dart';
import 'package:flutter_starter_kit/constants/image_constants.dart';
import 'package:sizer/sizer.dart';

import '../../../components/no_internet_widget.dart';
import 'listings_card.dart';

class MyListingScreenBody extends StatelessWidget {
  const MyListingScreenBody({super.key});

  @override
  Widget build(BuildContext context) {
    return InternetConnectionWrapper(
      child: Column(
        children: [
          // Code for Product Detail screen body
          Expanded(
            child: ListView.separated(
              itemCount: 15,
              shrinkWrap: true,
              scrollDirection: Axis.vertical,
              padding: EdgeInsets.symmetric(horizontal: 2.4.w, vertical: 1.1.h),
              physics: AlwaysScrollableScrollPhysics(),
              itemBuilder: (_, i) {
                return ListingsCard(
                  imageUrl: ImageConstants.services,
                  mainTitle: 'Dark Valley Restaurant',
                  locationName: 'Madhapur, Hyderabad',
                  priceAmount: '₹ 15,00,000',
                  postedDate: 'Posted on 21/04/2025',
                  editTap: () {},
                );
              },
              separatorBuilder: (BuildContext context, int index) {
                return Padding(padding: EdgeInsets.only(bottom: 2.5.h));
              },
            ),
          )
        ],
      ),
    );
  }
}
