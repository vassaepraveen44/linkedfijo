import 'package:flutter/material.dart';
import 'package:flutter_starter_kit/components/text/gradient_text_widget.dart';
import 'package:flutter_starter_kit/components/text/text_widget.dart';
import 'package:flutter_starter_kit/providers/home_job_listings_provider.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:gradient_borders/gradient_borders.dart';
import 'package:provider/provider.dart';
import 'package:sizer/sizer.dart';
import '../../../constants/image_constants.dart';
import '../../../constants/theme_constants.dart';

class JobHiglightCard extends StatelessWidget {
  final String responsbolitiesDes;
  final String skillsText;
  final List<String> perksList;

  const JobHiglightCard({
    super.key,
    required this.responsbolitiesDes,
    required this.skillsText,
    required this.perksList,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        border: const GradientBoxBorder(
            gradient: ThemeConstants.kAppGradient, width: 0.5),
      ),
      child: Padding(
        padding: const EdgeInsets.all(12.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Image.asset(
                  ImageConstants.highlightIndicated,
                  height: 2.1.h,
                ),
                SizedBox(
                  width: 2.w,
                ),
                GlobalText(
                  text: "Job Highlights",
                  style: GoogleFonts.inter(
                      fontSize: 12.sp, // Reduced from 2.1.h
                      color: ThemeConstants.jobHiglightText,
                      fontWeight: FontWeight.w500),
                )
              ],
            ),
            SizedBox(
              height: 2.h,
            ),
            //responsbolities
            RichText(
              overflow: TextOverflow.ellipsis,
              maxLines: 4,
              text: TextSpan(
                style: GoogleFonts.inter(
                  fontSize: 10.sp, // Reduced from 1.9.h
                  color: ThemeConstants.blackColor,
                  fontWeight: FontWeight.w400,
                ),
                children: [
                  TextSpan(
                    text: "Responsibilities : ",
                    style: TextStyle(
                        fontSize: 10.sp, // Reduced from 10.sp
                        fontWeight: FontWeight.w600), // Optional bold for label
                  ),
                  TextSpan(
                    text: responsbolitiesDes,
                  ),
                ],
              ),
            ),
            SizedBox(
              height: 1.h,
            ),
            RichText(
              overflow: TextOverflow.ellipsis,
              maxLines: 4,
              text: TextSpan(
                style: GoogleFonts.inter(
                  fontSize: 10.sp, // Reduced from 1.9.h
                  color: ThemeConstants.blackColor,
                  fontWeight: FontWeight.w400,
                ),
                children: [
                  TextSpan(
                    text: "Skills Required : ",
                    style: TextStyle(
                        fontSize: 10.sp, // Reduced from 10.sp
                        fontWeight: FontWeight.w600), // Optional bold for label
                  ),
                  TextSpan(
                    text: skillsText,
                  ),
                ],
              ),
            ),
            SizedBox(
              height: 1.h,
            ),
            GlobalText(
              text: "Perks",
              fontSize: 10.sp, // Reduced from 1.9.h
              fontWeight: FontWeight.w600,
            ),
            SizedBox(
              height: 1.h,
            ),

            //perks
            ...perksList.map((perk) => Padding(
                  padding: EdgeInsets.only(bottom: 0.5.h, left: 2.w),
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Padding(
                        padding: EdgeInsets.only(top: 0.8.h),
                        child: const Icon(
                          Icons.circle,
                          size: 10,
                          color: ThemeConstants.blackColor,
                        ),
                      ),
                      SizedBox(
                        width: 2.w,
                      ),
                      Expanded(
                        child: Text(
                          perk,
                          style: GoogleFonts.inter(
                            fontSize: 10.sp, // Reduced from 9.5.sp
                            fontWeight: FontWeight.w400,
                          ),
                        ),
                      ),
                    ],
                  ),
                )),
          ],
        ),
      ),
    );
  }
}

//job description widget

class JobDescriptionCard extends StatelessWidget {
  final String jobDescription;
  const JobDescriptionCard({super.key, required this.jobDescription});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      decoration: BoxDecoration(
          color: ThemeConstants.whiteBackgroundCLR,
          borderRadius: BorderRadius.circular(10),
          border: Border.all(
            color: Colors.grey.shade300, // Light border
            width: 1,
          ),
          boxShadow: const [ThemeConstants.customBoxShadow]),
      child: Padding(
        padding: EdgeInsets.symmetric(horizontal: 2.9.w, vertical: 1.h),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            GlobalText(
              text: "Job Description",
              style: GoogleFonts.inter(
                fontSize: 11.sp,
                fontWeight: FontWeight.w600,
                color: ThemeConstants.blackColor,
              ),
            ),
            SizedBox(height: 1.h),
            GlobalText(
              text: jobDescription,
              style: GoogleFonts.inter(
                fontSize: 10.sp,
                fontWeight: FontWeight.w400,
                color: ThemeConstants.blackColor,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

//job candidate requirment

class JobCandidateReQCard extends StatelessWidget {
  const JobCandidateReQCard({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Consumer<HomeJobListingsProvider>(
      builder: (BuildContext context, provider, Widget? child) {
        final requiredSkills =
            provider.getViewJobDetails['required_skills'] as List<dynamic>?;

        final skillsText = requiredSkills != null
            ? requiredSkills
                .map((e) => e['name']?.toString() ?? '')
                .where((name) => name.isNotEmpty)
                .join(', ')
            : 'No skills listed';
        return Container(
          width: Get.width,
          decoration: BoxDecoration(
              color: ThemeConstants.whiteBackgroundCLR,
              borderRadius: BorderRadius.circular(2.0.h),
              border: Border.all(
                  width: 0.5, color: ThemeConstants.primaryColorDark)),
          child: Padding(
            padding: EdgeInsets.symmetric(horizontal: 3.3.w, vertical: 1.3.h),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.start,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                SizedBox(
                  height: 1.h,
                ),
                GlobalText(
                  textAlign: TextAlign.start,
                  text: "Candidate Requirement",
                  fontSize: 11.sp,
                  fontWeight: FontWeight.w600,
                  style: GoogleFonts.inter(color: ThemeConstants.blackColor),
                ),
                SizedBox(
                  height: 2.h,
                ),
                (provider.getViewJobDetails['qualification'] == null ||
                        provider.getViewJobDetails['qualification'] == "")
                    ? SizedBox.shrink()
                    : requirementCard("Qualifications",
                        provider.getViewJobDetails['qualification'] ?? ''),
                (provider.getViewJobDetails['required_skills'] == null ||
                        provider.getViewJobDetails['required_skills'] == "")
                    ? SizedBox.shrink()
                    : requirementCard("Skills Required", skillsText),
                (provider.getViewJobDetails['preferred_languages'] == null ||
                        provider.getViewJobDetails['preferred_languages'] == "")
                    ? SizedBox.shrink()
                    : requirementCard("Language Preferences",
                        provider.getViewJobDetails['preferred_languages'] ?? "")
              ],
            ),
          ),
        );
      },
    );
  }

  Widget requirementCard(String jobType, String jobDescription) {
    return Container(
      width: Get.width,
      margin: EdgeInsets.only(bottom: 2.h),
      decoration: BoxDecoration(
          boxShadow: const [ThemeConstants.customBoxShadow],
          borderRadius: BorderRadius.circular(2.0.h),
          color: ThemeConstants.colorgreyshade50),
      child: Padding(
        padding: EdgeInsets.symmetric(horizontal: 2.1.w, vertical: 2.1.h),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            GradientText(
              text: jobType,
              fontSize: 11.sp,
              fontWeight: FontWeight.w400,
            ),
            SizedBox(
              height: 1.h,
            ),
            GlobalText(
              text: jobDescription,
              style: GoogleFonts.inter(
                  fontSize: 10.sp,
                  fontWeight: FontWeight.w400,
                  color: ThemeConstants.blackColor),
            ),
          ],
        ),
      ),
    );
  }
}
