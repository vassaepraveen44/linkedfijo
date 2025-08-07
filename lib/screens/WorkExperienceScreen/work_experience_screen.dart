import 'package:flutter/material.dart';
import 'package:flutter_starter_kit/constants/image_constants.dart';
import 'package:flutter_starter_kit/screens/QuickServicesHomeScreen/components/appbar.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:sizer/sizer.dart';
import '../../components/text/text_widget.dart';
import '../../constants/theme_constants.dart';
import '../../utils/helpers/twl.dart';
import 'components/work_experience_screen_body.dart';

class WorkExperienceScreen extends StatelessWidget {
  const WorkExperienceScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      resizeToAvoidBottomInset: true,
      backgroundColor: ThemeConstants.whiteBackgroundCLR,
      appBar: AppBar(
        automaticallyImplyLeading: false,
        backgroundColor: ThemeConstants.whiteBackgroundCLR,
        surfaceTintColor: ThemeConstants.whiteBackgroundCLR,
        leading: Padding(
          padding: EdgeInsets.all(1.3.h),
          child: InkWell(
              onTap: () {
                Twl.navigateBack();
              },
              child: Image.asset(
                ImageConstants.backicon,
              )),
        ),
        title: GlobalText(
          text: "Work Experience",
          style: GoogleFonts.inter(
            fontSize: 12.sp,
            fontWeight: FontWeight.w600,
            color: ThemeConstants.blackColor,
          ),
        ),
      ),
      body: const WorkExperienceScreenBody(),
    );
  }
}
