import 'package:flutter/material.dart';
import 'package:flutter_starter_kit/constants/theme_constants.dart';
import 'package:sizer/sizer.dart';

import '../../../components/text/text_widget.dart';
import '../../../constants/image_constants.dart';

class TopProfilePart extends StatelessWidget {
  final String profileUrl, personName, locationDetails, activeStatus;
  const TopProfilePart(
      {super.key,
      required this.profileUrl,
      required this.personName,
      required this.locationDetails,
      required this.activeStatus});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Center(
          child: CircleAvatar(
            radius: 50,
            backgroundImage: AssetImage(profileUrl),
          ),
        ),
        SizedBox(
          height: 1.1.h,
        ),
        GlobalText(
          text: personName,
          fontSize: 9.sp,
          color: ThemeConstants.blackColor,
          fontWeight: FontWeight.w600,
        ),
        SizedBox(
          height: 1.1.h,
        ),
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Icon(
              Icons.location_on_outlined,
              size: 2.1.h,
              color: ThemeConstants.greytext,
            ),
            GlobalText(
              text: locationDetails,
              fontSize: 9.sp,
              color: ThemeConstants.greytext,
              fontWeight: FontWeight.w400,
            ),
          ],
        ),
        SizedBox(
          height: 1.5.h,
        ),
        Container(
          width: 26.5.w,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(12),
            color: ThemeConstants.colorgreyshade200,
          ),
          child: Padding(
            padding: EdgeInsets.symmetric(vertical: 0.8.h),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Padding(
                  padding: EdgeInsets.only(top: 0.6.h),
                  child: Icon(
                    Icons.circle,
                    size: 7.5,
                    color: Colors.orange,
                  ),
                ),
                SizedBox(width: 1.1.w),
                GlobalText(
                  text: activeStatus,
                  fontSize: 9.sp,
                  color: ThemeConstants.activeOnStatus,
                  fontWeight: FontWeight.w400,
                )
              ],
            ),
          ),
        )
      ],
    );
  }
}
