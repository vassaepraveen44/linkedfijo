import 'package:flutter/material.dart';
import 'package:flutter_starter_kit/constants/image_constants.dart';
import 'package:flutter_starter_kit/constants/theme_constants.dart';
import 'package:sizer/sizer.dart';
import '../../utils/helpers/twl.dart';
import 'components/staff_details_screen_body.dart';

class StaffDetailsScreen extends StatelessWidget {
  const StaffDetailsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: ThemeConstants.whiteBackgroundCLR,
      appBar: AppBar(
        toolbarHeight: 2.5.h,
        backgroundColor: ThemeConstants.whiteBackgroundCLR,
        automaticallyImplyLeading: false,
        leading: InkWell(
          onTap: () {
            Twl.navigateBack();
          },
          child: Image.asset(
            ImageConstants.backarrow,
            color: ThemeConstants.blackColor,
          ),
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.only(top: 20),
        child: const StaffDetailsScreenBody(),
      ),
    );
  }
}
