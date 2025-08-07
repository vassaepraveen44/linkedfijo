import 'package:flutter/material.dart';
import 'package:flutter_starter_kit/components/text/text_widget.dart';
import 'package:flutter_starter_kit/constants/image_constants.dart';
import 'package:flutter_starter_kit/constants/theme_constants.dart';
import 'package:sizer/sizer.dart';

class TutorComponent extends StatelessWidget {
  final String gradeSubTitle;
  final String timeSubtitle;
  final String modeSubtitle;
  final String yearsData, langaugesKnown;

  const TutorComponent(
      {super.key,
      required this.gradeSubTitle,
      required this.timeSubtitle,
      required this.modeSubtitle,
      required this.yearsData,
      required this.langaugesKnown});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // grade
        Row(
          children: [
            Image.asset(
              ImageConstants.gradeIcon,
              height: 1.6.h,
            ),
            SizedBox(
              width: 1.5.w,
            ),
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                GlobalText(
                  text: "Grade Level",
                  color: ThemeConstants.blackColor,
                  fontSize: 9.sp,
                  fontWeight: FontWeight.w500,
                ),
                SizedBox(
                  height: 0.5.h,
                ),
                GlobalText(
                  text: gradeSubTitle,
                  color: ThemeConstants.greytext,
                  fontSize: 8.sp,
                  fontWeight: FontWeight.w400,
                ),
              ],
            )
          ],
        ),
        SizedBox(
          height: 2.1.h,
        ),
        Row(
          children: [
            Image.asset(
              ImageConstants.timingImage,
              height: 1.6.h,
            ),
            SizedBox(
              width: 1.5.w,
            ),
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                GlobalText(
                  text: "Timings",
                  color: ThemeConstants.blackColor,
                  fontSize: 9.sp,
                  fontWeight: FontWeight.w500,
                ),
                SizedBox(
                  height: 0.5.h,
                ),
                GlobalText(
                  text: timeSubtitle,
                  color: ThemeConstants.greytext,
                  fontSize: 8.sp,
                  fontWeight: FontWeight.w400,
                ),
              ],
            )
          ],
        ),
        //mode
        SizedBox(
          height: 2.1.h,
        ),
        Row(
          children: [
            Image.asset(
              ImageConstants.modeIcon,
              height: 1.6.h,
            ),
            SizedBox(
              width: 1.5.w,
            ),
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                GlobalText(
                  text: "Mode",
                  color: ThemeConstants.blackColor,
                  fontSize: 9.sp,
                  fontWeight: FontWeight.w500,
                ),
                SizedBox(
                  height: 0.5.h,
                ),
                GlobalText(
                  text: modeSubtitle,
                  color: ThemeConstants.greytext,
                  fontSize: 8.sp,
                  fontWeight: FontWeight.w400,
                ),
              ],
            )
          ],
        ),
        SizedBox(
          height: 2.1.h,
        ),
        Container(
          decoration: BoxDecoration(
              color: ThemeConstants.whiteBackgroundCLR,
              borderRadius: BorderRadius.circular(12),
              boxShadow: [ThemeConstants.customBoxShadow]),
          child: Padding(
            padding: EdgeInsets.symmetric(horizontal: 3.2.w, vertical: 2.1.h),
            child: Column(
              children: [
                Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    GlobalText(
                      text: "Experience: ",
                      fontSize: 9.sp,
                      color: ThemeConstants.greytext,
                      fontWeight: FontWeight.w500,
                    ),
                    SizedBox(
                      width: 1.2.w,
                    ),
                    GlobalText(
                      text: yearsData,
                      fontSize: 9.sp,
                      color: ThemeConstants.blackColor,
                      fontWeight: FontWeight.w600,
                    ),
                  ],
                ),
                SizedBox(
                  height: 1.8.h,
                ),
                Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    GlobalText(
                      text: "Languages known: ",
                      fontSize: 9.sp,
                      color: ThemeConstants.greytext,
                      fontWeight: FontWeight.w500,
                    ),
                    SizedBox(
                      width: 1.2.w,
                    ),
                    GlobalText(
                      text: langaugesKnown,
                      fontSize: 9.sp,
                      color: ThemeConstants.blackColor,
                      fontWeight: FontWeight.w600,
                    ),
                  ],
                )
              ],
            ),
          ),
        ),
      ],
    );
  }
}

class EducationCard extends StatelessWidget {
  final String educationTitle, universityName;
  const EducationCard(
      {super.key, required this.educationTitle, required this.universityName});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Row(
          children: [
            Image.asset(
              ImageConstants.gradeIcon,
              height: 1.6.h,
            ),
            SizedBox(
              width: 1.5.w,
            ),
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                GlobalText(
                  text: educationTitle,
                  color: ThemeConstants.blackColor,
                  fontSize: 9.sp,
                  fontWeight: FontWeight.w600,
                ),
                SizedBox(
                  height: 0.5.h,
                ),
                GlobalText(
                  text: universityName,
                  color: ThemeConstants.greytext,
                  fontSize: 8.sp,
                  fontWeight: FontWeight.w400,
                ),
              ],
            )
          ],
        ),
        SizedBox(
          height: 2.1.h,
        ),
      ],
    );
  }
}
