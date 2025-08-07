import 'package:flutter/material.dart';
import 'package:flutter_neumorphic_plus/flutter_neumorphic.dart';
import 'package:flutter_starter_kit/screens/BottomNavigaionbarScreen/buys_resturant_navbar.dart';
import 'package:flutter_starter_kit/screens/BottomNavigaionbarScreen/hire_staff_bottom_navbar.dart';
import 'package:flutter_starter_kit/screens/HomeTutorScreen/home_tutor_screen.dart';
import 'package:flutter_starter_kit/utils/helpers/twl.dart';
import 'package:sizer/sizer.dart';

import '../../../components/text/text_widget.dart';
import '../../../constants/image_constants.dart';
import '../../../constants/theme_constants.dart';
import '../../BottomNavigaionbarScreen/find_jobs_bottom_navbar.dart';
import '../../DomesticSelectScreen/domestic_select_screen.dart';
import '../../HotelandResturantsScreen/hotel_resturant_selection_screen.dart';

class JobCategoriesComponent extends StatelessWidget {
  const JobCategoriesComponent({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    // Wrapping everything in a SingleChildScrollView helps on smaller screens.
    // You can remove it if you only want a static layout on larger screens.
    return SingleChildScrollView(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          // -----------------------------
          // TOP SECTION
          // -----------------------------
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Left big card: "Find Jobs"
              Expanded(
                flex: 2,
                child: CategoryCard(
                  customTitleFontSize: 8.sp,
                  customSubtitleFontSize: 9.sp,
                  title: "Find Jobs",
                  subtitle: "We are here to\nkeep you wealthy",
                  imagePath: ImageConstants.vacant,
                  cardHeight: 18.h,
                  customImageHeight: 16.h,
                  cardPress: () {
                    Twl.navigateToScreenAnimated(const FindJobsBottomNavBar(),
                        context: context);
                  },
                ),
              ),
              SizedBox(width: 6.w),
              // Right column with two stacked smaller cards
              Expanded(
                flex: 2,
                child: Column(
                  children: [
                    // Top: "Hire Staff"
                    CategoryCard(
                      customTitleFontSize: 7.8.sp,
                      customSubtitleFontSize: 8.sp,
                      customImageHeight: 10.h,
                      title: "Hire Staff",
                      subtitle:
                          "We are here to Power\nYour Business With Talent",
                      imagePath: ImageConstants.hireStaff,
                      cardHeight: 8.h,
                      cardPress: () {
                        Twl.navigateToScreenAnimated(
                            const HireStaffBottomNavBar(),
                            context: context);
                      },
                    ),
                    SizedBox(height: 3.h),
                    // Bottom: "Hotel & Restaurants"
                    CategoryCard(
                      customTitleFontSize: 7.8.sp,
                      customSubtitleFontSize: 8.sp,
                      title: "Hotel & Restaurants",
                      subtitle:
                          "We are here to Power\nYour Business With Talent",
                      imagePath: ImageConstants.hotelRestauants,
                      cardHeight: 8.h,
                      cardPress: () {
                        Twl.navigateToScreenAnimated(
                            const HotelAndResturantSelection(),
                            context: context);
                      },
                    ),
                  ],
                ),
              ),
            ],
          ),
          SizedBox(height: 3.h),
          // -----------------------------
          // BOTTOM SECTION
          // -----------------------------
          // Row of 3 small cards
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Expanded(
                flex: 3,
                child: CategoryCard(
                  customTitleFontSize: 7.1.sp,
                  customSubtitleFontSize: 8.sp,
                  title: "Domestic",
                  subtitle: "Find the right Skill for your\nHome",
                  imagePath: ImageConstants.domestic,
                  cardHeight: 10.h,
                  smallCard: true,
                  customImageHeight: 9.h,
                  cardPress: () {
                    Twl.navigateToScreenAnimated(const DomesticOptionsScreen(),
                        context: context);
                  },
                ),
              ),
              SizedBox(width: 5.w),
              Expanded(
                flex: 3,
                child: CategoryCard(
                  customTitleFontSize: 7.1.sp,
                  customSubtitleFontSize: 8.sp,
                  title: "Home Tutor",
                  subtitle: "Learn from the best - Right\nat Home",
                  imagePath: ImageConstants.homeTour,
                  cardHeight: 10.h,
                  smallCard: true,
                  customImageHeight: 7.h,
                  cardPress: () {
                    Twl.navigateToScreenAnimated(HomeTutorScreen(),
                        context: context);
                  },
                ),
              ),
              SizedBox(width: 5.w),
              Expanded(
                flex: 3,
                child: CategoryCard(
                  customTitleFontSize: 7.1.sp,
                  customSubtitleFontSize: 8.sp,
                  title: "Buy/Sell Restaurant",
                  subtitle: "Own a restaurant without\nstarting from Scratch",
                  imagePath: ImageConstants.buySellRestaurants,
                  cardHeight: 10.h,
                  smallCard: true,
                  customImageHeight: 8.h,
                  cardPress: () {
                    Twl.navigateToScreenAnimated(const BuysResturantNavbar(),
                        context: context);
                  },
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

/// A card that displays a [title], [subtitle], and an [imagePath].
/// Optional parameters allow for dynamic override of font sizes and image height.
class CategoryCard extends StatelessWidget {
  final String title;
  final String subtitle;
  final String imagePath;
  final double cardHeight;
  final bool smallCard;
  final VoidCallback cardPress;

  /// Optional override for title font size.
  final double? customTitleFontSize;

  /// Optional override for subtitle font size.
  final double? customSubtitleFontSize;

  /// Optional override for image height.
  final double? customImageHeight;

  const CategoryCard({
    Key? key,
    required this.title,
    required this.subtitle,
    required this.imagePath,
    required this.cardHeight,
    this.smallCard = false,
    this.customTitleFontSize,
    this.customSubtitleFontSize,
    this.customImageHeight,
    required this.cardPress,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    // Use custom values if provided; otherwise, fallback to defaults
    final double effectiveTitleFontSize =
        customTitleFontSize ?? (smallCard ? 10.sp : 12.sp);
    final double effectiveSubtitleFontSize =
        customSubtitleFontSize ?? (smallCard ? 8.sp : 10.sp);
    final double effectiveImageHeight =
        customImageHeight ?? (smallCard ? 6.h : 10.h);

    return Neumorphic(
      style: NeumorphicStyle(
        color: Colors.white,
        depth: 8, // Positive depth for outer shadow
        intensity: 0.6,
        surfaceIntensity: 0.2,
        lightSource: LightSource.topLeft,
        shadowLightColor: Colors.grey.shade400,
        shadowDarkColor: Colors.grey.shade500,
        boxShape: NeumorphicBoxShape.roundRect(BorderRadius.circular(10)),
        border: NeumorphicBorder(
          color: Colors.grey.shade50,
          width: 13,
        ),
      ),
      child: GestureDetector(
        onTap: cardPress,
        child: Container(
          height: cardHeight,
          width: double.infinity,
          decoration: BoxDecoration(
            color: Colors.white,
            border: Border.all(width: 2, color: Colors.white),
            borderRadius: BorderRadius.circular(10),
          ),
          child: Stack(
            children: [
              Padding(
                padding: EdgeInsets.symmetric(horizontal: 2.w, vertical: 0.8.h),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    GlobalText(
                      text: title,
                      fontSize: effectiveTitleFontSize,
                      fontWeight: FontWeight.bold,
                    ),
                    SizedBox(height: 0.5.h),
                    // GlobalText(
                    //   text: subtitle,
                    //   fontSize: effectiveSubtitleFontSize,
                    //   fontWeight: FontWeight.normal,
                    //   color: ThemeConstants.secondaryTextColorLight,
                    // ),
                    SizedBox(height: 1.h),
                  ],
                ),
              ),
              Positioned(
                bottom: 0,
                right: 0,
                child: Image.asset(
                  imagePath,
                  height: effectiveImageHeight,
                ),
              ),
            ],
          ),
        ),
      ),
    );

    // return Neumorphic(
    //   // padding: EdgeInsets.all(2.w),
    //   style: NeumorphicStyle(
    //       color: Colors.white,
    //       border: NeumorphicBorder(
    //         color: Colors.grey.shade50,
    //         width: 13,
    //       )),
    //   child: Container(
    //     height: cardHeight,
    //     width: double.infinity,
    //     decoration: BoxDecoration(
    //       color: Colors.white,
    //       border: Border.all(width: 2, color: Colors.white),
    //       borderRadius: BorderRadius.circular(10),
    //       // boxShadow: [ThemeConstants.customBoxShadow]
    //     ),
    //     child: Stack(
    //       children: [
    //         // Text content on top-left
    //         Padding(
    //           padding: EdgeInsets.symmetric(horizontal: 2.w, vertical: 0.8.h),
    //           child: Column(
    //             crossAxisAlignment: CrossAxisAlignment.start,
    //             children: [
    //               GlobalText(
    //                 text: title,
    //                 fontSize: effectiveTitleFontSize,
    //                 fontWeight: FontWeight.bold,
    //               ),
    //               SizedBox(height: 0.5.h),
    //               GlobalText(
    //                 text: subtitle,
    //                 fontSize: effectiveSubtitleFontSize,
    //                 fontWeight: FontWeight.normal,
    //                 color: ThemeConstants.secondaryTextColorLight,
    //               ),
    //               SizedBox(
    //                 height: 1.h,
    //               )
    //             ],
    //           ),
    //         ),
    //         // Image anchored at bottom-right
    //         Positioned(
    //           bottom: 0,
    //           right: 0,
    //           child: Image.asset(
    //             imagePath,
    //             height: effectiveImageHeight,
    //           ),
    //         ),
    //       ],
    //     ),
    //   ),
    // );
  }
}
