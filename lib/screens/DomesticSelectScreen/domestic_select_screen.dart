import 'package:flutter/material.dart';
import 'package:flutter_starter_kit/components/buttons/global_button2.dart';
import 'package:get/get.dart';
import 'package:sizer/sizer.dart';
import '../../components/text/text_widget.dart';
import '../../constants/image_constants.dart';
import '../../constants/theme_constants.dart';
import '../../utils/helpers/twl.dart';
import 'components/domestic_select_screen_body.dart';

class DomesticOptionsScreen extends StatelessWidget {
  const DomesticOptionsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: ThemeConstants.whiteBackgroundCLR,
      appBar: AppBar(
        elevation: 2,
        surfaceTintColor: ThemeConstants.whiteBackgroundCLR,
        automaticallyImplyLeading: false,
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
        backgroundColor: ThemeConstants.whiteBackgroundCLR,
        title: GlobalText(
          text: "Domestic",
          fontSize: 10.sp,
          color: ThemeConstants.blackColor,
          fontWeight: FontWeight.w700,
        ),
      ),
      body: const DomesticOptionsScreenBody(),
      bottomNavigationBar: Container(
        height: 7.5.h,
        color: ThemeConstants.whiteBackgroundCLR,
        child: Column(
          children: [
            Padding(
              padding: EdgeInsets.symmetric(horizontal: 2.5.w),
              child: GlobalNormalButton(
                  width: Get.width,
                  text: "Back",
                  onPressed: () {
                    Twl.navigateBack();
                  }),
            )
          ],
        ),
      ),
    );
  }
}
