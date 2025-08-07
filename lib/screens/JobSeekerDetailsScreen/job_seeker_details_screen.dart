import 'package:flutter/material.dart';
import 'package:flutter_starter_kit/screens/JobSeekerDetailsScreen/Provider/job_seeker_provider.dart';
import 'package:provider/provider.dart';
import 'package:sizer/sizer.dart';
import '../../components/buttons/global_button2.dart';
import '../../components/text/text_widget.dart';
import '../../constants/image_constants.dart';
import '../../constants/theme_constants.dart';
import '../../utils/helpers/twl.dart';
import 'Provider/job_seeker_resume_provider.dart';
import 'components/job_seeker_details_screen_body.dart';

class JobSeekerDetailsScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final resumeUploadProvider = Provider.of<JobSeekerResumeProvider>(context);
    final fileNameUpload = resumeUploadProvider.resumeDocFile;
    return Scaffold(
      resizeToAvoidBottomInset: true,
      backgroundColor: ThemeConstants.whiteBackgroundCLR,
      appBar: AppBar(
        automaticallyImplyLeading: false,
        backgroundColor: ThemeConstants.whiteBackgroundCLR,
        surfaceTintColor: ThemeConstants.whiteBackgroundCLR,
        elevation: 2,
        // centerTitle: true,
        leading: InkWell(
          onTap: () {
            Twl.navigateBack();
          },
          child: Padding(
            padding: EdgeInsets.all(1.9.h),
            child: Image.asset(
              ImageConstants.backarrow,
              color: ThemeConstants.blackColor,
            ),
          ),
        ),
        systemOverlayStyle: ThemeConstants.kTransparentStatusBar,
        title: GlobalText(
          text: 'Job Seeker Details',
          color: ThemeConstants.blackColor,
          fontSize: 12.sp,
          fontWeight: FontWeight.w600,
        ),
      ),
      body: JobSeekerDetailsScreenBody(),
      // bottomNavigationBar: Consumer<JobSeekerProvider>(
      //   builder: (BuildContext context, provider, Widget? child) {
      //     return Padding(
      //       padding: EdgeInsets.only(left: 2.3.w, right: 2.3.w, bottom: 2.0.h),
      //       child: SizedBox(
      //           height: 6.3.h,
      //           child: provider.selectedIndex == 0
      //               ? GlobalNormalButton(
      //                   text: 'Next',
      //                   width: 90.w,
      //                   height: 6.h,
      //                   onPressed: () {
      //                     // Handle next button tap
      //                     if (provider.getName.trim().isEmpty ||
      //                         provider.getEmail.trim().isEmpty ||
      //                         provider.getDateOfBirth.trim().isEmpty ||
      //                         provider.getMaritalStatus.trim().isEmpty ||
      //                         provider.getLanguagesKnown.trim().isEmpty ||
      //                         provider.getAddress.trim().isEmpty) {
      //                       // Show Dialog if any field is empty
      //                       showDialog(
      //                         context: context,
      //                         builder: (context) => AlertDialog(
      //                           title: GlobalText(
      //                             text: "InComplete Form",
      //                             fontSize: 9.sp,
      //                             color: ThemeConstants.primary,
      //                             fontWeight: FontWeight.w500,
      //                           ),
      //                           content: GlobalText(
      //                             text:
      //                                 "Please fill in all fields before saving.",
      //                             fontSize: 9.sp,
      //                             color: ThemeConstants.callcolor,
      //                             fontWeight: FontWeight.w400,
      //                           ),
      //                           actions: [
      //                             TextButton(
      //                               onPressed: () =>
      //                                   Navigator.of(context).pop(),
      //                               child: GlobalText(
      //                                 text: "ok",
      //                                 color: ThemeConstants.primaryColorDark,
      //                                 fontSize: 9.sp,
      //                                 fontWeight: FontWeight.w600,
      //                               ),
      //                             ),
      //                           ],
      //                         ),
      //                       );
      //                     } else {
      //                       // All fields are filled
      //                       Twl.navigateBack();
      //                     }
      //                   },
      //                 )
      //               : provider.selectedIndex == 1
      //                   ? GlobalNormalButton(
      //                       text: 'Next',
      //                       width: 90.w,
      //                       height: 6.h,
      //                       onPressed: () {
      //                         if (provider.getPreferredLocation
      //                                 .trim()
      //                                 .isEmpty ||
      //                             provider.getPreferredEmploymentType
      //                                 .trim()
      //                                 .isEmpty ||
      //                             provider.getPreferredJobType.trim().isEmpty ||
      //                             provider.getPreferredShift.trim().isEmpty ||
      //                             provider.getAvailability.trim().isEmpty) {
      //                           // Show Dialog if any field is empty
      //                           showDialog(
      //                             context: context,
      //                             builder: (context) => AlertDialog(
      //                               title: GlobalText(
      //                                 text: "InComplete Form",
      //                                 fontSize: 9.sp,
      //                                 color: ThemeConstants.primary,
      //                                 fontWeight: FontWeight.w500,
      //                               ),
      //                               content: GlobalText(
      //                                 text:
      //                                     "Please fill in all fields before saving.",
      //                                 fontSize: 9.sp,
      //                                 color: ThemeConstants.callcolor,
      //                                 fontWeight: FontWeight.w400,
      //                               ),
      //                               actions: [
      //                                 TextButton(
      //                                   onPressed: () =>
      //                                       Navigator.of(context).pop(),
      //                                   child: GlobalText(
      //                                     text: "ok",
      //                                     color:
      //                                         ThemeConstants.primaryColorDark,
      //                                     fontSize: 9.sp,
      //                                     fontWeight: FontWeight.w600,
      //                                   ),
      //                                 ),
      //                               ],
      //                             ),
      //                           );
      //                         } else {
      //                           // All fields are filled
      //                           Twl.navigateBack();
      //                         }
      //                       },
      //                     )
      //                   : GlobalNormalButton(
      //                       text: 'Next',
      //                       width: 90.w,
      //                       height: 6.h,
      //                       onPressed: () {
      //                         if (provider.getTotalWorkExperience.trim().isEmpty ||
      //                             provider.getSkills.trim().isEmpty ||
      //                             provider.getEducationBackground
      //                                 .trim()
      //                                 .isEmpty ||
      //                             provider.getGraduation.trim().isEmpty ||
      //                             provider.getCollegeName.trim().isEmpty ||
      //                             provider.getPercentage.trim().isEmpty ||
      //                             provider.getYearOfGraduation.trim().isEmpty ||
      //                             provider.getCertification.trim().isEmpty ||
      //                             provider.getExpectedSalary.trim().isEmpty ||
      //                             resumeUploadProvider.resumeDocFile
      //                                 .toString()
      //                                 .isEmpty) {
      //                           // Show Dialog if any field is empty
      //                           showDialog(
      //                             context: context,
      //                             builder: (context) => AlertDialog(
      //                               title: GlobalText(
      //                                 text: "InComplete Form",
      //                                 fontSize: 9.sp,
      //                                 color: ThemeConstants.primary,
      //                                 fontWeight: FontWeight.w500,
      //                               ),
      //                               content: GlobalText(
      //                                 text:
      //                                     "Please fill in all fields before saving.",
      //                                 fontSize: 9.sp,
      //                                 color: ThemeConstants.callcolor,
      //                                 fontWeight: FontWeight.w400,
      //                               ),
      //                               actions: [
      //                                 TextButton(
      //                                   onPressed: () =>
      //                                       Navigator.of(context).pop(),
      //                                   child: GlobalText(
      //                                     text: "ok",
      //                                     color:
      //                                         ThemeConstants.primaryColorDark,
      //                                     fontSize: 9.sp,
      //                                     fontWeight: FontWeight.w600,
      //                                   ),
      //                                 ),
      //                               ],
      //                             ),
      //                           );
      //                         } else {
      //                           // All fields are filled
      //                           Twl.navigateBack();
      //                         }
      //                       })),
      //     );
      //   },
      // ),
    );
  }
}
