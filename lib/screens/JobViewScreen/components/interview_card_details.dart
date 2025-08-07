import 'package:flutter/material.dart';
import 'package:flutter_starter_kit/components/text/text_widget.dart';
import 'package:flutter_starter_kit/constants/image_constants.dart';
import 'package:flutter_starter_kit/constants/theme_constants.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:sizer/sizer.dart';

class InterviewDetailsCard extends StatelessWidget {
  final String interviewType, interviewLoc;
  const InterviewDetailsCard(
      {super.key, required this.interviewType, required this.interviewLoc});

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
          color: ThemeConstants.whiteBackgroundCLR,
          borderRadius: BorderRadius.circular(8.0),
          boxShadow: [ThemeConstants.customBoxShadow]),
      child: Padding(
        padding: EdgeInsets.symmetric(horizontal: 1.9.w, vertical: 1.5.h),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.start,
          children: [
            Row(
              children: [
                Image.asset(
                  ImageConstants.modeOfInterview,
                  height: 3.1.h,
                ),
                SizedBox(
                  width: 3.8.w,
                ),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    GlobalText(
                      text: "Mode of Interview",
                      style: GoogleFonts.inter(
                          fontSize: 10.sp,
                          color: ThemeConstants.greytext,
                          fontWeight: FontWeight.w400),
                    ),
                    SizedBox(
                      height: 1.2.h,
                    ),
                    GlobalText(
                      overflow: TextOverflow.ellipsis,
                      maxLines: 2,
                      text: interviewType,
                      style: GoogleFonts.inter(
                          fontSize: 10.sp,
                          color: ThemeConstants.blackColor,
                          fontWeight: FontWeight.w500),
                    ),
                  ],
                ),
              ],
            ),
            SizedBox(
              height: 2.1.h,
            ),
//location

            Row(
              children: [
                Image.asset(
                  ImageConstants.loactionCheck,
                  height: 3.1.h,
                ),
                SizedBox(
                  width: 3.8.w,
                ),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    GlobalText(
                      text: "Interview Location",
                      style: GoogleFonts.inter(
                          fontSize: 10.sp,
                          color: ThemeConstants.greytext,
                          fontWeight: FontWeight.w400),
                    ),
                    SizedBox(
                      height: 1.2.h,
                    ),
                    GlobalText(
                      overflow: TextOverflow.ellipsis,
                      maxLines: 2,
                      text: interviewLoc,
                      style: GoogleFonts.inter(
                          fontSize: 10.sp,
                          color: ThemeConstants.blackColor,
                          fontWeight: FontWeight.w500),
                    ),
                  ],
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
