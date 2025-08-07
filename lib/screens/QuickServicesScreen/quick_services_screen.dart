import 'package:flutter/material.dart';
import 'package:flutter_starter_kit/components/text/text_widget.dart';
import 'package:flutter_starter_kit/constants/image_constants.dart';
import 'package:flutter_starter_kit/constants/theme_constants.dart';
import 'package:sizer/sizer.dart';
import 'components/dynamic_custom_app_bar.dart';
import 'components/quick_services_screen_body.dart';

class QuickServiceScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: DynamicCustomAppBar(
        gradient: ThemeConstants.kAppGradient,
        height: 15.h,
        leading: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            GlobalText(
              text: "Hello, John!",
              fontSize: 18.sp,
              color: Colors.white,
              fontWeight: FontWeight.bold,
            ),
            SizedBox(height: 1.h),
            GlobalText(
              text: "Current location",
              fontSize: 10.sp,
              color: Colors.white,
              fontWeight: FontWeight.w700,
            ),
          ],
        ),
        actions: [
          Container(
              width: 20.w,
              height: 5.h,
              decoration: const BoxDecoration(
                  shape: BoxShape.circle, color: Colors.white),
              child: Image.asset(
                ImageConstants.undo,
                scale: 4,
              )),
        ],
      ),
      body: const QuickServiceScreenBody(),
    );
  }
}
