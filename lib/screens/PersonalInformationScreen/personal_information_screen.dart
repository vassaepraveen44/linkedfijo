import 'package:flutter/material.dart';
import 'package:sizer/sizer.dart';
import '../../components/text/text_widget.dart';
import '../../constants/image_constants.dart';
import '../../constants/theme_constants.dart';
import '../../utils/helpers/twl.dart';
import 'components/personal_information_screen_body.dart';

class PersonalInformationScreen extends StatelessWidget {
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
        surfaceTintColor: ThemeConstants.whiteBackgroundCLR,
        title: GlobalText(
          text: 'Personal Information',
          fontSize: 14.sp,
          fontWeight: FontWeight.bold,
        ),
      ),
      body: PersonalInformationScreenBody(),
    );
  }
}
