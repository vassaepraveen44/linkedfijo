import 'package:flutter/material.dart';
import 'package:flutter_starter_kit/components/buttons/global_button2.dart';
import 'package:flutter_starter_kit/screens/EmployerDetailsScreen/Providers/employer_Provider.dart';
import 'package:get/get.dart';
import 'package:provider/provider.dart';
import 'package:sizer/sizer.dart';
import '../../components/text/text_widget.dart';
import '../../constants/image_constants.dart';
import '../../constants/theme_constants.dart';
import '../../utils/helpers/twl.dart';
import 'components/employer_details_screen_body.dart';

class EmployerDetailsScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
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
          text: 'Employer Details',
          color: ThemeConstants.blackColor,
          fontSize: 12.sp,
          fontWeight: FontWeight.w600,
        ),
      ),
      body: const EmployerDetailsScreenBody(),
      // bottomNavigationBar: Consumer<EmployerProvider>(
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
      //                     if (provider.interviewLocation.trim().isEmpty ||
      //                         provider.companySize.trim().isEmpty ||
      //                         provider.industryType.trim().isEmpty ||
      //                         provider.companyAddress.trim().isEmpty ||
      //                         provider.contactPersonName.trim().isEmpty ||
      //                         provider.contactPersonNumber.trim().isEmpty) {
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
      //                         if (provider.jobTitle.trim().isEmpty ||
      //                             provider.companyName.trim().isEmpty ||
      //                             provider.minimumExperience.trim().isEmpty ||
      //                             provider.numberOfVacancies.trim().isEmpty ||
      //                             provider.jobDuration.trim().isEmpty ||
      //                             provider.expectedStartTime.trim().isEmpty ||
      //                             provider.expectedSalary.trim().isEmpty ||
      //                             provider.requiredSkills.trim().isEmpty ||
      //                             provider.jobDescription.trim().isEmpty) {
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
      //                         if (provider.perks.trim().isEmpty ||
      //                             provider.perkInterviewLocation
      //                                 .trim()
      //                                 .isEmpty ||
      //                             provider.hrContactNumber.trim().isEmpty) {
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
      //                         //  if (certificateKey.currentState!.validate()) {
      //                         //     Twl.navigateBack();
      //                       })),
      //     );
      //   },
      // ),
    
    
    );
  }
}
