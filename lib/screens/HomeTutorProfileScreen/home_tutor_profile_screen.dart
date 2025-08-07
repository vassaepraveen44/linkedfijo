import 'package:flutter/material.dart';
import 'package:sizer/sizer.dart';
import '../../components/buttons/common_button.dart';
import '../../components/text/text_widget.dart';
import '../../constants/image_constants.dart';
import '../../constants/theme_constants.dart';
import '../../utils/helpers/twl.dart';
import 'components/home_tutor_profile_screen_body.dart';

class HomeTutorProfileScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: ThemeConstants.whiteBackgroundCLR,
      appBar: AppBar(
        surfaceTintColor: ThemeConstants.whiteBackgroundCLR,
        automaticallyImplyLeading: true,
        backgroundColor: ThemeConstants.whiteBackgroundCLR,
        // leading: InkWell(
        //   onTap: () {
        //     Twl.navigateBack();
        //   },
        //   child: Padding(
        //     padding: EdgeInsets.all(1.9.h),
        //     child: Image.asset(
        //       ImageConstants.backarrow,
        //       color: ThemeConstants.blackColor,
        //     ),
        //   ),
        // ),
      ),
      body: HomeTutorProfileScreenBody(),
      bottomNavigationBar: Container(
        color: ThemeConstants.whiteBackgroundCLR,
        height: 8.5.h,
        child: Padding(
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
      ),
    );
  }
}
