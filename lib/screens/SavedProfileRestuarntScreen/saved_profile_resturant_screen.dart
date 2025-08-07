import 'package:flutter/material.dart';
import 'package:flutter_starter_kit/components/text/text_widget.dart';
import 'package:flutter_starter_kit/constants/theme_constants.dart';
import 'package:sizer/sizer.dart';
import 'components/saved_profile_resturant_screen_body.dart';

class SavedProfileRestuarntScreen extends StatelessWidget {
  const SavedProfileRestuarntScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: ThemeConstants.whiteBackgroundCLR,
      appBar: AppBar(
        surfaceTintColor: ThemeConstants.whiteBackgroundCLR,
        automaticallyImplyLeading: false,
        backgroundColor: ThemeConstants.whiteBackgroundCLR,
        title: GlobalText(
          text: "Saved Profile  Restuarants",
          fontSize: 10.sp,
          color: ThemeConstants.blackColor,
          fontWeight: FontWeight.w700,
        ),
      ),
      body: const SavedProfileRestuarntScreenBody(),
    );
  }
}
