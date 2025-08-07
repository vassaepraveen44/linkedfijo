import 'package:flutter/material.dart';
import 'package:flutter_starter_kit/components/text/text_widget.dart';
import 'package:flutter_starter_kit/constants/theme_constants.dart';
import 'package:sizer/sizer.dart';

class ResturantPropertiesCard extends StatelessWidget {
  final String dataValue, propertyType, imageUrl;
  const ResturantPropertiesCard(
      {super.key,
      required this.dataValue,
      required this.propertyType,
      required this.imageUrl});

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
          color: ThemeConstants.whiteBackgroundCLR,
          borderRadius: BorderRadius.circular(10),
          boxShadow: [ThemeConstants.customBoxShadow]),
      child: Padding(
        padding: EdgeInsets.symmetric(horizontal: 2.5.w, vertical: 0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            GlobalText(
              text: dataValue,
              fontSize: 13.sp,
              fontWeight: FontWeight.w600,
              color: ThemeConstants.blackColor,
            ),
            GlobalText(
              text: propertyType,
              fontSize: 10.sp,
              fontWeight: FontWeight.w400,
              color: ThemeConstants.blackColor,
            ),
            Align(
              alignment: Alignment.centerRight,
              child: Image.asset(
                imageUrl,
                height: 3.8.h,
              ),
            )
          ],
        ),
      ),
    );
  }
}
