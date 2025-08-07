import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:sizer/sizer.dart';
import '../../components/buttons/global_button2.dart';
import '../../components/text/text_widget.dart';
import '../../constants/image_constants.dart';
import '../../constants/theme_constants.dart';
import '../../utils/helpers/twl.dart';
import 'components/home_form_tutorial_screen_body.dart';

class HomeTutoralScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      resizeToAvoidBottomInset: true,
      backgroundColor: ThemeConstants.whiteBackgroundCLR,
      appBar: AppBar(
        surfaceTintColor: ThemeConstants.whiteBackgroundCLR,
        automaticallyImplyLeading: false,
        backgroundColor: ThemeConstants.whiteBackgroundCLR,
        title: GlobalText(
          text: "Home Tutor Form",
          fontSize: 10.sp,
          color: ThemeConstants.blackColor,
          fontWeight: FontWeight.w700,
        ),
        leading: InkWell(
          onTap: () {
            Twl.navigateBack();
          },
          child: Padding(
            padding: EdgeInsets.all(1.9.h),
            child: Image.asset(
              ImageConstants.backarrow,
              color: ThemeConstants.blackColor,
            ),
          ),
        ),
      ),
      body: HomeTutoralScreenBody(),
      bottomNavigationBar: Padding(
        padding: EdgeInsets.only(left: 2.1.w, right: 2.1.w, bottom: 2.1.h),
        child: GlobalNormalButton(
            width: Get.width * 0.92, text: "Submit", onPressed: () {}),
      ),
    );
  }
}
