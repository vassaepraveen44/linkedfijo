import 'package:flutter/material.dart';
import 'package:flutter_starter_kit/components/text/text_widget.dart';
import 'package:flutter_starter_kit/constants/theme_constants.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:sizer/sizer.dart';
import 'components/job_prefrence_screen_body.dart';

class JobPrefrenceScreen extends StatelessWidget {
  const JobPrefrenceScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: ThemeConstants.whiteBackgroundCLR,
      appBar: AppBar(
        automaticallyImplyLeading: false,
        backgroundColor: ThemeConstants.whiteBackgroundCLR,
        surfaceTintColor: ThemeConstants.whiteBackgroundCLR,
        title: GlobalText(
          text: "Preferences",
          style: GoogleFonts.inter(
            fontSize: 14.sp,
            fontWeight: FontWeight.w600,
            color: ThemeConstants.blackColor,
          ),
        ),
      ),
      body: JobPrefrenceScreenBody(),
    );
  }
}
