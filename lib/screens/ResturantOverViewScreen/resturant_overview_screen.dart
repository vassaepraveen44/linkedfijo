import 'package:flutter/material.dart';
import 'package:flutter_starter_kit/components/text/text_widget.dart';
import 'package:flutter_starter_kit/constants/image_constants.dart';
import 'package:flutter_starter_kit/constants/theme_constants.dart';
import 'package:flutter_starter_kit/screens/ResturantOverViewScreen/components/bottom_row__cards.dart';
import 'package:flutter_starter_kit/screens/ResturantOverViewScreen/components/resturant_properties.dart';
import 'package:get/get.dart';
import 'package:sizer/sizer.dart';
import '../../components/buttons/global_button2.dart';
import '../../utils/helpers/twl.dart';
import 'components/finicial_card.dart';
import 'components/overview_component.dart';
import 'components/resturant_view_top.dart';

class ResturantOverviewScreen extends StatefulWidget {
  const ResturantOverviewScreen({super.key});

  @override
  State<ResturantOverviewScreen> createState() =>
      _ResturantOverviewScreenState();
}

class _ResturantOverviewScreenState extends State<ResturantOverviewScreen> {
  List propertyTypeList = [
    {"value": "80", "type": "seats", "image": ImageConstants.seatsIcon},
    {"value": "2,400", "type": "Sq.ft", "image": ImageConstants.squaresIcon},
    {
      "value": "8,00,000",
      "type": "Monthly revenue",
      "image": ImageConstants.revenueIcon
    },
    {
      "value": "₹ 1.2 Cr",
      "type": "Selling price",
      "image": ImageConstants.sellingPriceIcon
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: ThemeConstants.whiteBackgroundCLR,
      appBar: ThemeConstants.transparentAppBar,
      body: ListView(
        shrinkWrap: true,
        scrollDirection: Axis.vertical,
        physics: const AlwaysScrollableScrollPhysics(),
        children: [
          OverViewTopCard(
            imageUrl: ImageConstants.services,
            backTap: () {
              Twl.navigateBack();
            },
            sharetap: () {},
            restuarntName: 'Spice Garden Bistro',
            locationName: 'Madhapur, Hyderbad',
          ),
          SizedBox(
            height: 1.5.h,
          ),
          SizedBox(
            height: 30,
            child: ListView.builder(
                shrinkWrap: true,
                itemCount: 10,
                padding: EdgeInsets.only(left: 3.1.w),
                physics: const ScrollPhysics(),
                scrollDirection: Axis.horizontal,
                itemBuilder: (_, i) {
                  return const TopScrollCard(
                    titleText: "Pure Veg",
                  );
                }),
          ),
          SizedBox(
            height: 2.5.h,
          ),
          GridView.builder(
              padding: EdgeInsets.symmetric(
                horizontal: 4.6.w,
              ),
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 2,
                  mainAxisSpacing: 15,
                  crossAxisSpacing: 15,
                  mainAxisExtent: 110),
              itemCount: propertyTypeList.length,
              itemBuilder: (_, index) {
                return ResturantPropertiesCard(
                  dataValue: propertyTypeList[index]["value"],
                  propertyType: propertyTypeList[index]["type"],
                  imageUrl: propertyTypeList[index]["image"],
                );
              }),
          SizedBox(
            height: 2.1.h,
          ),
          // overview
          Padding(
            padding: EdgeInsets.only(left: 2.6.w),
            child: GlobalText(
              text: "Overview",
              fontSize: 10.sp,
              color: ThemeConstants.blackColor,
              fontWeight: FontWeight.w600,
            ),
          ),
          SizedBox(
            height: 1.5.h,
          ),
          Padding(
            padding: EdgeInsets.symmetric(horizontal: 2.6.w),
            child: const OverviewComponent(
              establishText: '2018, Rented',
              cuilsineText: 'modern coastal',
              monthlyText: '₹ 15,00,000',
              kicthenEqu: 'Yes',
              furinsh: 'Yes',
              resturantType: 'Dine-in Restaurant – Multi-Cuisine ',
              currentStatus: 'Running',
            ),
          ),
          SizedBox(
            height: 2.1.h,
          ),

          // description
          Padding(
            padding: EdgeInsets.only(left: 2.6.w),
            child: GlobalText(
              text: "Description",
              fontSize: 10.sp,
              color: ThemeConstants.blackColor,
              fontWeight: FontWeight.w600,
            ),
          ),
          SizedBox(
            height: 1.5.h,
          ),
          Padding(
            padding: EdgeInsets.symmetric(horizontal: 2.5.w),
            child: GlobalText(
              text:
                  "Welcome to [Restaurant Name], where exceptional flavors meet a warm and inviting ambiance. We take pride in offering a carefully curated menu that blends traditional favorites with modern culinary twists, using only the freshest ingredients. Whether you're joining us for a casual lunch, a family dinner, or a special celebration, our friendly staff is dedicated to providing an unforgettable dining experience.",
              fontSize: 9.sp,
              color: ThemeConstants.blackColor,
              fontWeight: FontWeight.w400,
            ),
          ),
          SizedBox(
            height: 2.1.h,
          ),

          //finincial details
          Padding(
            padding: EdgeInsets.only(left: 2.6.w),
            child: GlobalText(
              text: "Financial Details",
              fontSize: 10.sp,
              color: ThemeConstants.blackColor,
              fontWeight: FontWeight.w600,
            ),
          ),
          SizedBox(
            height: 1.5.h,
          ),
          ListView.separated(
            shrinkWrap: true,
            padding: EdgeInsets.symmetric(
              horizontal: 2.5.w,
            ),
            itemCount: 4,
            physics: NeverScrollableScrollPhysics(),
            itemBuilder: (_, index) {
              return const FinancialCard(
                financialType: 'Monthly Revenue',
                financialValue: '₹ 15,00,000',
              );
            },
            separatorBuilder: (BuildContext context, int index) {
              return Padding(padding: EdgeInsets.symmetric(vertical: 1.0.h));
            },
          ),
          SizedBox(
            height: 2.1.h,
          ),

          //licenese and legal
          Padding(
            padding: EdgeInsets.only(left: 2.6.w),
            child: GlobalText(
              text: "Legal & Licenses",
              fontSize: 10.sp,
              color: ThemeConstants.blackColor,
              fontWeight: FontWeight.w600,
            ),
          ),
          SizedBox(
            height: 1.5.h,
          ),
          GridView.builder(
              padding: EdgeInsets.symmetric(horizontal: 2.5.w),
              shrinkWrap: true,
              physics: NeverScrollableScrollPhysics(),
              gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 2,
                  mainAxisExtent: 30,
                  mainAxisSpacing: 10,
                  crossAxisSpacing: 10),
              itemCount: 4,
              itemBuilder: (_, ctx) {
                return LegalandLicenseCard(
                  checkIcons: Icons.check,
                  legalText: 'FSSAI License',
                );
              }),

          // gallery
          SizedBox(
            height: 2.1.h,
          ),

          //finincial details
          Padding(
            padding: EdgeInsets.only(left: 2.6.w),
            child: GlobalText(
              text: "Gallery",
              fontSize: 10.sp,
              color: ThemeConstants.blackColor,
              fontWeight: FontWeight.w600,
            ),
          ),
          SizedBox(
            height: 1.2.h,
          ),
          SizedBox(
            height: 25.6.h,
            child: PageView.builder(
              physics: ScrollPhysics(),
              itemCount: 5,
              controller: PageController(viewportFraction: 0.4),
              padEnds: false,
              itemBuilder: (_, index) {
                return Padding(
                  padding: EdgeInsets.only(right: 1.2.w, left: 3.2.w),
                  child: Image.asset(
                    ImageConstants.foodImage,
                    height: 3.1.h,
                  ),
                );
              },
            ),
          ),

          SizedBox(
            height: 2.1.h,
          ),
        ],
      ),
      bottomNavigationBar: Container(
        height: 10.0.h,
        decoration: BoxDecoration(color: ThemeConstants.whiteBackgroundCLR),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
          children: [
            GlobalNormalButton(
                borderRadius: 8,
                height: 6.9.h,
                width: Get.width * 0.41,
                text: "Chat",
                onPressed: () {}),
            OutlinedButton(
                style: OutlinedButton.styleFrom(
                    side:
                        BorderSide(width: 0.1.w, color: ThemeConstants.primary),
                    shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(8))),
                onPressed: () {},
                child: Padding(
                  padding:
                      EdgeInsets.symmetric(horizontal: 6.1.w, vertical: 2.0.h),
                  child: GlobalText(
                    text: "Request call",
                    fontSize: 9.sp,
                    fontWeight: FontWeight.w500,
                    color: ThemeConstants.primary,
                  ),
                ))
          ],
        ),
      ),
    );
  }
}
