import 'package:flutter/material.dart';
import 'package:flutter_starter_kit/components/buttons/global_button2.dart';
import 'package:flutter_starter_kit/components/text/gradient_text_widget.dart';
import 'package:flutter_starter_kit/components/text/text_widget.dart';
import 'package:flutter_starter_kit/constants/image_constants.dart';
import 'package:flutter_starter_kit/constants/theme_constants.dart';
import 'package:flutter_starter_kit/providers/home_job_listings_provider.dart';
import 'package:flutter_starter_kit/screens/JobViewScreen/components/company_details_card.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:gradient_borders/box_borders/gradient_box_border.dart';
import 'package:provider/provider.dart';
import 'package:sizer/sizer.dart';

import 'interview_card_details.dart';
import 'job_higlight_card.dart';

class JobDetailsTab extends StatefulWidget {
  const JobDetailsTab({super.key});

  @override
  State<JobDetailsTab> createState() => _JobDetailsTabState();
}

class _JobDetailsTabState extends State<JobDetailsTab> {
  @override
  Widget build(BuildContext context) {
    return Consumer<HomeJobListingsProvider>(
      builder: (BuildContext context, provider, Widget? child) {
        if (provider.isLoading) {
          return Center(
            child: CircularProgressIndicator(
              color: ThemeConstants.kAppGradient.colors.first,
            ),
          );
        }

        final requiredSkills =
            provider.getViewJobDetails['required_skills'] as List<dynamic>?;

        final skillsText = requiredSkills != null
            ? requiredSkills
                .map((e) => e['name']?.toString() ?? '')
                .where((name) => name.isNotEmpty)
                .join(', ')
            : 'No skills listed';
        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            JobHiglightCard(
              responsbolitiesDes:
                  provider.getViewJobDetails['responsibilities'] ?? '',
              skillsText: skillsText,
              perksList: [
                provider.getViewJobDetails['perks'] ?? '',
              ],
            ),
            SizedBox(
              height: 2.h,
            ),
            //job description
            JobDescriptionCard(
              jobDescription:
                  provider.getViewJobDetails['job_description'] ?? '',
            ),
            SizedBox(height: 2.h),
            //  // Candidate requirement
            const JobCandidateReQCard(),
            SizedBox(
              height: 2.h,
            ),
            GlobalText(
              text: "Interview Details",
              style: GoogleFonts.inter(
                  fontSize: 12.sp,
                  fontWeight: FontWeight.w600,
                  color: ThemeConstants.blackColor),
            ),
            SizedBox(
              height: 2.h,
            ),
            InterviewDetailsCard(
              interviewType: provider.getViewJobDetails['mode_of_apply'] ?? '',
              interviewLoc:
                  provider.getViewJobDetails['interview_location'] ?? '',
            ),
            SizedBox(
              height: 2.h,
            ),
            GlobalText(
                text: "Company Details",
                fontSize: 12.sp,
                fontWeight: FontWeight.w600,
                color: ThemeConstants.blackColor),
            SizedBox(
              height: 2.h,
            ),
            CompanyDetailsCard(
              imageUrl: ImageConstants.profileimage,
              companyName: provider.getViewJobDetails['employer_details']
                      ['company_name'] ??
                  '',
              industryType: provider.getViewJobDetails['category_name'] ?? '',
              orgSize: provider.getViewJobDetails['employer_details']
                      ['company_size'] ??
                  '',
              address: provider.getViewJobDetails['employer_details']
                      ['address'] ??
                  '',
            ),
            SizedBox(
              height: 1.h,
            ),
            Row(
              children: [
                GlobalText(
                  text: "Posted by: ",
                  fontSize: 8.sp,
                  color: ThemeConstants.greytext,
                ),
                GlobalText(
                  text: provider.getViewJobDetails['employer_details']
                          ['company_name'] ??
                      '',
                  fontSize: 8.sp,
                  fontWeight: FontWeight.bold,
                  color: ThemeConstants.blackColor,
                ),
              ],
            ),
            SizedBox(
              height: 2.h,
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                Container(
                    padding:
                        EdgeInsets.symmetric(horizontal: 8.w, vertical: 1.h),
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(10),
                      border: const GradientBoxBorder(
                          gradient: ThemeConstants.kAppGradient),
                    ),
                    child: Row(
                      children: [
                        Icon(
                          Icons.phone_outlined,
                          color: ThemeConstants.kAppGradient.colors.first,
                        ),
                        SizedBox(
                          width: 2.w,
                        ),
                        GradientText(
                          text: "Call to HR",
                          fontSize: 10.sp,
                        ),
                      ],
                    )),
                GlobalNormalButton(
                  width: 50.w,
                  text: "Apply For Job",
                  onPressed: () {},
                )
              ],
            )
          ],
        );
      },
    );
  }
}
