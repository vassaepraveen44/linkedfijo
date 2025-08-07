import 'package:flutter/material.dart';
import 'package:flutter_starter_kit/components/text/text_widget.dart';
import 'package:flutter_starter_kit/constants/image_constants.dart';
import 'package:flutter_starter_kit/constants/theme_constants.dart';
import 'package:flutter_starter_kit/utils/helpers/twl.dart';
import 'package:sizer/sizer.dart';
import 'components/intrested_profiles_screen_body.dart';

class IntrestedProfileScreen extends StatelessWidget {
  const IntrestedProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: ThemeConstants.whiteBackgroundCLR,
      appBar: AppBar(
        automaticallyImplyLeading: false,
        leading: GestureDetector(
          onTap: () {
            Twl.navigateBack();
          },
          child: Padding(
            padding: EdgeInsets.symmetric(horizontal: 2.w),
            child: Image.asset(
              ImageConstants.blackarrow,
              scale: 2.5,
            ),
          ),
        ),
        backgroundColor: ThemeConstants.whiteBackgroundCLR,
        title: GlobalText(
          text: 'Intrested Profiles',
          fontSize: 14.sp,
          fontWeight: FontWeight.bold,
        ),
      ),
      body: const IntrestedProfileScreenBody(),
    );
  }
}
