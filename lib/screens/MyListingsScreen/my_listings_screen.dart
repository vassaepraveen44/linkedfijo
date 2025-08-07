import 'package:flutter/material.dart';
import 'package:sizer/sizer.dart';
import '../../components/text/text_widget.dart';
import '../../constants/theme_constants.dart';
import 'components/my_listings_screen_body.dart';

class MyListingScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: ThemeConstants.whiteBackgroundCLR,
      appBar: AppBar(
        surfaceTintColor: ThemeConstants.whiteBackgroundCLR,
        automaticallyImplyLeading: false,
        backgroundColor: ThemeConstants.whiteBackgroundCLR,
        title: GlobalText(
          text: "My Listings",
          fontSize: 10.sp,
          color: ThemeConstants.blackColor,
          fontWeight: FontWeight.w700,
        ),
      ),
      body: const MyListingScreenBody(),
    );
  }
}
