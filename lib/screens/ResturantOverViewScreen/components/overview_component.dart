import 'package:flutter/material.dart';
import 'package:flutter_starter_kit/components/text/text_widget.dart';
import 'package:flutter_starter_kit/constants/theme_constants.dart';
import 'package:sizer/sizer.dart';

class OverviewComponent extends StatelessWidget {
  final String establishText, cuilsineText, monthlyText, kicthenEqu;
  final String furinsh, resturantType, currentStatus;
  const OverviewComponent(
      {super.key,
      required this.establishText,
      required this.cuilsineText,
      required this.monthlyText,
      required this.kicthenEqu,
      required this.furinsh,
      required this.resturantType,
      required this.currentStatus});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            GlobalText(
              text: "Established : ",
              color: ThemeConstants.greytext,
              fontSize: 9.sp,
              fontWeight: FontWeight.w500,
            ),
            GlobalText(
              text: establishText,
              color: ThemeConstants.blackColor,
              fontSize: 9.sp,
              fontWeight: FontWeight.w500,
            )
          ],
        ),
        SizedBox(
          height: 1.0.h,
        ),
        // cuisine
        Row(
          children: [
            GlobalText(
              text: "Cuisine : ",
              color: ThemeConstants.greytext,
              fontSize: 9.sp,
              fontWeight: FontWeight.w500,
            ),
            GlobalText(
              text: cuilsineText,
              color: ThemeConstants.blackColor,
              fontSize: 9.sp,
              fontWeight: FontWeight.w500,
            )
          ],
        ),
        SizedBox(
          height: 1.0.h,
        ),
        Row(
          children: [
            GlobalText(
              text: "Monthly Rent : ",
              color: ThemeConstants.greytext,
              fontSize: 9.sp,
              fontWeight: FontWeight.w500,
            ),
            GlobalText(
              text: monthlyText,
              color: ThemeConstants.blackColor,
              fontSize: 9.sp,
              fontWeight: FontWeight.w500,
            )
          ],
        ),
        SizedBox(
          height: 1.0.h,
        ),
        //kitchen
        Row(
          children: [
            GlobalText(
              text: "Kitchen Equipment : ",
              color: ThemeConstants.greytext,
              fontSize: 9.sp,
              fontWeight: FontWeight.w500,
            ),
            GlobalText(
              text: monthlyText,
              color: ThemeConstants.blackColor,
              fontSize: 9.sp,
              fontWeight: FontWeight.w500,
            )
          ],
        ),
        SizedBox(
          height: 1.0.h,
        ),
        //furnish
        Row(
          children: [
            GlobalText(
              text: "Furnishing : ",
              color: ThemeConstants.greytext,
              fontSize: 9.sp,
              fontWeight: FontWeight.w500,
            ),
            GlobalText(
              text: furinsh,
              color: ThemeConstants.blackColor,
              fontSize: 9.sp,
              fontWeight: FontWeight.w500,
            )
          ],
        ),
        SizedBox(
          height: 1.0.h,
        ),
        //resturant type
        Row(
          children: [
            GlobalText(
              text: "Restaurant type : ",
              color: ThemeConstants.greytext,
              fontSize: 9.sp,
              fontWeight: FontWeight.w500,
            ),
            GlobalText(
              text: resturantType,
              color: ThemeConstants.blackColor,
              fontSize: 9.sp,
              fontWeight: FontWeight.w500,
            )
          ],
        ),
        SizedBox(
          height: 1.0.h,
        ),
        //current status
        Row(
          children: [
            GlobalText(
              text: "Current Status : ",
              color: ThemeConstants.greytext,
              fontSize: 9.sp,
              fontWeight: FontWeight.w500,
            ),
            GlobalText(
              text: currentStatus,
              color: ThemeConstants.blackColor,
              fontSize: 9.sp,
              fontWeight: FontWeight.w500,
            )
          ],
        )
      ],
    );
  }
}
