import 'package:flutter/material.dart';
import 'package:flutter_starter_kit/components/buttons/common_button.dart';
import 'package:flutter_starter_kit/components/buttons/global_button2.dart';
import 'package:flutter_starter_kit/constants/theme_constants.dart';
import 'package:sizer/sizer.dart';
import '../../components/text/text_widget.dart';
import '../../utils/helpers/twl.dart';
import 'components/hire_staff_profile_screen_body.dart';

class HireStaffProfileScreen extends StatelessWidget {
  const HireStaffProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: ThemeConstants.whiteBackgroundCLR,
      appBar: AppBar(
        surfaceTintColor: ThemeConstants.whiteBackgroundCLR,
        automaticallyImplyLeading: false,
        backgroundColor: ThemeConstants.whiteBackgroundCLR,
        title: GlobalText(
          text: "Profile",
          fontSize: 11.sp,
          color: ThemeConstants.blackColor,
          fontWeight: FontWeight.w700,
        ),
      ),
      body: HireStaffProfileScreenBody(),
    );
  }
}
