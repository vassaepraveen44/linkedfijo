import 'package:flutter/material.dart';
import 'package:flutter_starter_kit/screens/JobSeekerDetailsScreen/Provider/job_seeker_provider.dart';
import 'package:provider/provider.dart';
import 'package:sizer/sizer.dart';

import '../../../components/text/text_widget.dart';
import '../../../constants/theme_constants.dart';
import 'job_prefer_forms_widget.dart';
import 'personal_info_Component.dart';
import 'work_experience_component.dart';

class JobSeekerDetailsScreenBody extends StatelessWidget {
  void _handleTabSelection(BuildContext context, JobSeekerProvider provider, int index) {
    if (index == 1 && !provider.isPersonalInfoComplete) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Please complete Personal Info first'),
        ),
      );
      return;
    }
    if (index == 2 && !provider.isJobPreferencesComplete) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Please complete Job Preferences first'),
        ),
      );
      return;
    }
    provider.setSelectedIndex(index);
  }

  @override
  Widget build(BuildContext context) {
    return Consumer<JobSeekerProvider>(
      builder: (BuildContext context, jobSeekProvider, Widget? child) {
        return SingleChildScrollView(
          child: Padding(
            padding: EdgeInsets.symmetric(horizontal: 2.7.h, vertical: 2.0.h),
            child: Column(
              children: [
                Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // Personal Info Tab
                    Expanded(
                      child: GestureDetector(
                        onTap: () =>
                            _handleTabSelection(context, jobSeekProvider, 0),
                        child: Container(
                          decoration: BoxDecoration(
                            color: Colors.white,
                            borderRadius: BorderRadius.circular(20),
                            gradient: jobSeekProvider.selectedIndex == 0
                                ? ThemeConstants.kAppGradient
                                : jobSeekProvider.isPersonalInfoComplete
                                    ? ThemeConstants.greenGradient
                                    : ThemeConstants.greyAppGradient,
                            border: Border.all(
                                color: ThemeConstants.bordercolor,
                                width: 0.2.w),
                          ),
                          child: Padding(
                            padding: const EdgeInsets.all(8.0),
                            child: Center(
                              child: GlobalText(
                                text: "Personal Info",
                                fontSize: 8.sp,
                                color: jobSeekProvider.selectedIndex == 0
                                    ? ThemeConstants.whiteBackgroundCLR
                                    : ThemeConstants.blackColor,
                                fontWeight: FontWeight.w500,
                              ),
                            ),
                          ),
                        ),
                      ),
                    ),
                    SizedBox(width: 2.h),
                    //job prefrences
                    // Replace the onTap for job preferences tab
                    Expanded(
                      child: GestureDetector(
                        
                        onTap: () => _handleTabSelection(context, jobSeekProvider, 1),
                        child: Container(
                          decoration: BoxDecoration(
                            color: Colors.white,
                            borderRadius: BorderRadius.circular(20),
                            gradient: jobSeekProvider.selectedIndex == 1
                                ? ThemeConstants.kAppGradient
                                : jobSeekProvider.isJobPreferencesComplete
                                    ? ThemeConstants.greenGradient
                                    : ThemeConstants.greyAppGradient,
                            border: Border.all(
                                color: ThemeConstants.bordercolor,
                                width: 0.2.w),
                          ),
                          child: Padding(
                            padding: const EdgeInsets.all(8.0),
                            child: Center(
                              child: GlobalText(
                                text: "Job prefrences",
                                fontSize: 8.sp,
                                color: jobSeekProvider.selectedIndex == 1
                                    ? ThemeConstants.whiteBackgroundCLR
                                    : ThemeConstants.blackColor,
                                fontWeight: FontWeight.w500,
                              ),
                            ),
                          ),
                        ),
                      ),
                    ),

                    //work experience
                    SizedBox(width: 2.h),
                    // Replace the onTap for work experience tab
                    Expanded(
                      child: GestureDetector(
                        onTap: () => _handleTabSelection(context, jobSeekProvider, 2),
                        child: Container(
                          decoration: BoxDecoration(
                            color: Colors.white,
                            borderRadius: BorderRadius.circular(20),
                            gradient: jobSeekProvider.selectedIndex == 2
                                ? ThemeConstants.kAppGradient
                                : jobSeekProvider.isWorkExperienceComplete
                                    ? ThemeConstants.greenGradient
                                    : ThemeConstants.greyAppGradient,
                            border: Border.all(
                                color: ThemeConstants.bordercolor,
                                width: 0.2.w),
                          ),
                          child: Padding(
                            padding: const EdgeInsets.all(8.0),
                            child: Center(
                              child: GlobalText(
                                text: "Work Experience",
                                fontSize: 8.sp,
                                color: jobSeekProvider.selectedIndex == 2
                                    ? ThemeConstants.whiteBackgroundCLR
                                    : ThemeConstants.blackColor,
                                fontWeight: FontWeight.w500,
                              ),
                            ),
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
                SizedBox(height: 3.h),
                jobSeekProvider.selectedIndex == 0
                    ? const PersonalInfoComponent()
                    : jobSeekProvider.selectedIndex == 1
                        ? const JobPreferFormsWidget()
                        : const WorkExperienceComponent(),
              ],
            ),
          ),
        );
      },
    );
  }
}
