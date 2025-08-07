import 'package:flutter/material.dart';
import 'package:flutter_starter_kit/components/text/custom_app_bar.dart';
import 'package:flutter_starter_kit/components/text/text_widget.dart';
import 'package:flutter_starter_kit/constants/image_constants.dart';
import 'package:flutter_starter_kit/constants/theme_constants.dart';
import 'package:flutter_starter_kit/providers/home_job_listings_provider.dart';
import 'package:flutter_starter_kit/screens/AppliedJobsScreen/applied_jobs_screen.dart';
import 'package:flutter_starter_kit/screens/DomesticJobCategoriesScreen/components/domestic_shimmer.dart';
import 'package:flutter_starter_kit/screens/InvitesScreen/components/invites_job_cards.dart';
import 'package:flutter_starter_kit/screens/SavedJobsScreen/saved_jobs_screen.dart';
import 'package:flutter_starter_kit/utils/helpers/twl.dart';
import 'package:gradient_borders/box_borders/gradient_box_border.dart';
import 'package:provider/provider.dart';
import 'package:sizer/sizer.dart';

class InvitesScreenBody extends StatefulWidget {
  const InvitesScreenBody({super.key});

  @override
  State<InvitesScreenBody> createState() => _InvitesScreenBodyState();
}

class _InvitesScreenBodyState extends State<InvitesScreenBody> {
  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) async {
      await context.read<HomeJobListingsProvider>().ListInvitedJobs();
    });
  }

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      child: Consumer<HomeJobListingsProvider>(
        builder: (BuildContext context, invitepro, Widget? child) {
          if (invitepro.isLoading) {
            return ListView.builder(
                itemCount: 5,
                shrinkWrap: true,
                itemBuilder: (_, i) {
                  return ShimmerJobCard(
                    height: 15.h,
                  );
                });
          }
          if (invitepro.getInvitedJobsList == [] ||
              invitepro.getInvitedJobsList.isEmpty) {
            return Center(
              child: Padding(
                padding: EdgeInsets.only(top: 40.h),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    GlobalText(
                      text: "No invites found",
                      color: ThemeConstants.blackColor,
                      fontSize: 10.sp,
                      fontWeight: FontWeight.w600,
                    )
                  ],
                ),
              ),
            );
          }

          return Column(
            children: [
              SizedBox(
                height: 1.h,
              ),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  GestureDetector(
                    onTap: () {
                      Twl.navigateToScreenAnimated(const AppliedJobsScreen(),
                          context: context);
                    },
                    child: Container(
                        decoration: BoxDecoration(
                            boxShadow: const [ThemeConstants.customBoxShadow],
                            border: const GradientBoxBorder(
                                gradient: ThemeConstants
                                    .appliedJobsBackgroundGradient),
                            borderRadius: BorderRadius.circular(30),
                            gradient:
                                ThemeConstants.appliedJobsBackgroundGradient),
                        child: Padding(
                          padding: EdgeInsets.symmetric(
                              horizontal: 8.w, vertical: 2.h),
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
                                text: 'Applied Jobs',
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
                      Twl.navigateToScreenAnimated(const SavedJobsScreen(),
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
                              horizontal: 8.w, vertical: 2.h),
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
                                text: 'Saved Jobs',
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
                  itemCount: 5,
                  padding: EdgeInsets
                      .zero, // Remove any default padding of the ListView
                  physics: const ClampingScrollPhysics(),
                  itemBuilder: (_, index) {
                    return GestureDetector(
                      onTap: () {
                        // Twl.navigateToScreenAnimated(const JobViewScreen(),
                        //     context: context);
                      },
                      child: InvitesJobListsCard(
                        avatarHeight: 5.2.h,
                        avatarLeft: 3.w,
                        avatarTop: 0.8.h,
                        avatarWidth: 5.2.h,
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
                        postStatus: 'recruiter is intrested in You',
                        postDetailsView: '2 days ago',
                      ),
                    );
                  }),
            ],
          );
        },
      ),
    );
  }
}
