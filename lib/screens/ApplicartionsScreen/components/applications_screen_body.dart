import 'package:flutter/material.dart';
import 'package:flutter_starter_kit/components/no_internet_widget.dart';
import 'package:flutter_starter_kit/components/text/text_widget.dart';
import 'package:flutter_starter_kit/constants/image_constants.dart';
import 'package:flutter_starter_kit/constants/theme_constants.dart';
import 'package:flutter_starter_kit/screens/ApplicartionsScreen/components/applications_list_card.dart';
import 'package:flutter_starter_kit/screens/AppliedJobsScreen/applied_jobs_screen.dart';
import 'package:flutter_starter_kit/screens/AppliedProfilesScreen/applied_profile_screen.dart';
import 'package:flutter_starter_kit/screens/IntrestedProfilesScreen/intrested_profiles_screen.dart';
import 'package:flutter_starter_kit/screens/SavedJobsScreen/saved_jobs_screen.dart';
import 'package:flutter_starter_kit/screens/SavedProfilesScreen/saved_profile_screeen.dart';
import 'package:flutter_starter_kit/utils/helpers/twl.dart';
import 'package:gradient_borders/box_borders/gradient_box_border.dart';
import 'package:sizer/sizer.dart';

class ApplicationsScreenBody extends StatelessWidget {
  const ApplicationsScreenBody({super.key});

  @override
  Widget build(BuildContext context) {
    return InternetConnectionWrapper(
      child: SingleChildScrollView(
        child: Column(
          children: [
            SizedBox(
              height: 1.h,
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                GestureDetector(
                  onTap: () {
                    Twl.navigateToScreenAnimated(const IntrestedProfileScreen(),
                        context: context);
                  },
                  child: Container(
                      decoration: BoxDecoration(
                          boxShadow: const [ThemeConstants.customBoxShadow],
                          border: const GradientBoxBorder(
                              gradient:
                                  ThemeConstants.appliedJobsBackgroundGradient),
                          borderRadius: BorderRadius.circular(30),
                          gradient:
                              ThemeConstants.appliedJobsBackgroundGradient),
                      child: Padding(
                        padding: EdgeInsets.symmetric(
                            horizontal: 2.w, vertical: 2.h),
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Image.asset(
                              ImageConstants.appliedjobs,
                              height: 3.h,
                            ),
                            SizedBox(
                              height: 2.h,
                            ),
                            GlobalText(
                              text: 'Intretsted profiles',
                              fontSize: 14.sp,
                              color: ThemeConstants.appliejobstextcolr,
                            ),
                            SizedBox(
                              height: 1.h,
                            ),
                            Container(
                              decoration: BoxDecoration(
                                color: ThemeConstants.appliejobstextcolr
                                    .withOpacity(0.7),
                                shape: BoxShape.circle,
                              ),
                              child: const Padding(
                                padding: EdgeInsets.all(8.0),
                                child: Icon(
                                  Icons.arrow_forward,
                                  color: Colors.white,
                                ),
                              ),
                            )
                          ],
                        ),
                      )),
                ),
                GestureDetector(
                  onTap: () {
                    Twl.navigateToScreenAnimated(const SavedProfilesScreen(),
                        context: context);
                  },
                  child: Container(
                      decoration: BoxDecoration(
                        boxShadow: const [ThemeConstants.customBoxShadow],
                        border: GradientBoxBorder(
                            gradient:
                                ThemeConstants.savedJobsBackgroundGradient),
                        borderRadius: BorderRadius.circular(30),
                        gradient: ThemeConstants.savedJobsBackgroundGradient,
                      ),
                      child: Padding(
                        padding: EdgeInsets.symmetric(
                            horizontal: 6.w, vertical: 2.h),
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Image.asset(
                              ImageConstants.savedjobs,
                              height: 3.h,
                            ),
                            SizedBox(
                              height: 2.h,
                            ),
                            GlobalText(
                              text: 'Saved Profiles',
                              fontSize: 14.sp,
                              color: ThemeConstants.savedjobstextcolr,
                            ),
                            SizedBox(
                              height: 1.h,
                            ),
                            Container(
                              decoration: BoxDecoration(
                                color: ThemeConstants.savedjobstextcolr
                                    .withOpacity(0.7),
                                shape: BoxShape.circle,
                              ),
                              child: const Padding(
                                padding: EdgeInsets.all(8.0),
                                child: Icon(
                                  Icons.arrow_forward,
                                  color: Colors.white,
                                ),
                              ),
                            )
                          ],
                        ),
                      )),
                ),
              ],
            ),
            SizedBox(
              height: 1.h,
            ),
            ListView.builder(
                shrinkWrap: true,
                scrollDirection: Axis.vertical,
                itemCount: 3,
                padding: EdgeInsets
                    .zero, // Remove any default padding of the ListView
                physics: const ClampingScrollPhysics(),
                itemBuilder: (_, index) {
                  return GestureDetector(
                    onTap: () {
                      Twl.navigateToScreenAnimated(const AppliedProfileScreen(),
                          context: context);
                    },
                    child: ApplicationsListsCard(
                      avatarHeight: 5.5.h,
                      avatarLeft: 3.w,
                      avatarTop: 0.8.h,
                      avatarWidth: 12.w,
                      imageUrl: ImageConstants.techweblabs,
                      title: 'UI/UX Designer',
                      subtitle: 'techWeblabs',
                      location: 'Madhapur,Hyderabad',
                      amountRate: '₹ 20,000 - ₹ 40,000',
                      bookmarkTap: () {},
                      workDescription: 'Work from Home',
                      worktypeDescription: 'Full Time',
                      workExperienceDescription: 'min.exp 1-2 years',
                      viewStatus: 'Viewed',
                      postStatus: ' urgently hiring',
                      postDetailsView: '2 days ago',
                    ),
                  );
                }),
          ],
        ),
      ),
    );
  }
}
