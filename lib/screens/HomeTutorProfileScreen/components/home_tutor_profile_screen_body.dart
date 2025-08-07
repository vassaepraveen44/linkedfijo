import 'package:flutter/material.dart';
import 'package:flutter_starter_kit/components/text/text_widget.dart';
import 'package:flutter_starter_kit/constants/image_constants.dart';
import 'package:flutter_starter_kit/constants/theme_constants.dart';
import 'package:sizer/sizer.dart';

import '../../../components/buttons/common_button.dart';
import 'top_profile_part.dart';
import 'tutor_Component.dart';

class HomeTutorProfileScreenBody extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      child: Padding(
        padding: EdgeInsets.symmetric(horizontal: 3.1.w, vertical: 2.1.h),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const TopProfilePart(
              profileUrl: ImageConstants.profileimage,
              personName: 'Lavanya Reddy',
              locationDetails: 'Madhapur, Hyderabad',
              activeStatus: 'Active Now',
            ),
            SizedBox(
              height: 2.1.h,
            ),
            GlobalText(
              text: "Subjects",
              fontSize: 9.sp,
              fontWeight: FontWeight.w600,
              color: ThemeConstants.blackColor,
            ),
            SizedBox(
              height: 1.2.h,
            ),
            SizedBox(
              height: 4.1.h,
              child: ListView.builder(
                  shrinkWrap: true,
                  itemCount: 3,
                  scrollDirection: Axis.horizontal,
                  itemBuilder: (_, index) {
                    return Container(
                      margin: EdgeInsets.only(right: 2.1.w),
                      width: 16.1.w,
                      decoration: BoxDecoration(
                          color: Colors.primaries[index % 16],
                          borderRadius: BorderRadius.circular(20)),
                      child: Padding(
                        padding: const EdgeInsets.all(8.0),
                        child: GlobalText(
                          textAlign: TextAlign.center,
                          text: "Maths",
                          fontSize: 9.sp,
                          color: ThemeConstants.whiteBackgroundCLR,
                          fontWeight: FontWeight.w400,
                        ),
                      ),
                    );
                  }),
            ),
            SizedBox(
              height: 2.1.h,
            ),
            TutorComponent(
              gradeSubTitle: '1st to 10th grade',
              timeSubtitle: 'Flexible(morning/evening slots available)',
              modeSubtitle: 'Home visit/ online tutoring',
              yearsData: '5+ years',
              langaugesKnown: 'English , Hindi , Telugu',
            ),
            SizedBox(
              height: 2.5.h,
            ),
            //eduaction and qualification
            GlobalText(
              text: "Education & Qualification ",
              color: ThemeConstants.blackColor,
              fontSize: 9.sp,
              fontWeight: FontWeight.w600,
            ),
            SizedBox(
              height: 1.5.h,
            ),
            ListView.builder(
                shrinkWrap: true,
                itemCount: 6,
                scrollDirection: Axis.vertical,
                padding: EdgeInsets.symmetric(horizontal: 2.1.w),
                physics: const NeverScrollableScrollPhysics(),
                itemBuilder: (_, i) {
                  return const EducationCard(
                      educationTitle: "M.sc. Mathematics",
                      universityName: "Stanford university  2018");
                }),

            
          ],
        ),
      ),
    );
  }
}
