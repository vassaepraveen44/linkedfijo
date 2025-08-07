import 'package:flutter/material.dart';
import 'package:flutter_starter_kit/components/text/text_widget.dart';
import 'package:flutter_starter_kit/constants/image_constants.dart';
import 'package:flutter_starter_kit/constants/theme_constants.dart';
import 'package:sizer/sizer.dart';

import '../../../components/buttons/common_button.dart';

class CustomerDetailsScreenBody extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        const Spacer(),
        Center(
          child: CircleAvatar(
            radius: 48,
            backgroundImage: AssetImage(ImageConstants.profileimage),
            // or use NetworkImage(...)
          ),
        ),

        SizedBox(height: 1.6.h),

        // Name
        GlobalText(
          text: "Surya",
          fontSize: 11.sp,
          fontWeight: FontWeight.w600,
          color: ThemeConstants.blackColor,
        ),

        const SizedBox(height: 4),

        // Location row with icon
        Row(mainAxisSize: MainAxisSize.min, children: [
          Icon(
            Icons.location_on_outlined,
            size: 1.6.h,
            color: Colors.grey,
          ),
          SizedBox(width: 4),
          GlobalText(
            text: "Madhapur,Hyderabad",
            fontSize: 8.sp,
            fontWeight: FontWeight.w400,
            color: ThemeConstants.greytext,
          ),
        ]),
        // Fill remaining space
        const Spacer(),
        Padding(
          padding: EdgeInsets.symmetric(horizontal: 2.1.w),
          child: Row(
            children: [
              Expanded(
                child: CustomChatButton(
                  buttonText: 'Chat',
                  buttonTap: () {},
                  buttonBgColor: ThemeConstants.chatbuttonClr,
                  textColor: ThemeConstants.whiteBackgroundCLR,
                  chatIconColor: ThemeConstants.whiteBackgroundCLR,
                  iconName: ImageConstants.chatButtonIcon,
                  isshowImage: true,
                ),
              ),
              SizedBox(
                width: 2.1.w,
              ),
              Expanded(
                child: CustomChatButton(
                  buttonText: 'Call',
                  buttonTap: () {},
                  buttonBgColor: ThemeConstants.callbuttonclr,
                  textColor: ThemeConstants.whiteBackgroundCLR,
                  chatIconColor: ThemeConstants.whiteBackgroundCLR,
                  iconName: ImageConstants.callButtonIcon,
                  isshowImage: true,
                ),
              ),
            ],
          ),
        ),
        SizedBox(
          height: 2.1.h,
        ),
      ],
    );
  }
}
