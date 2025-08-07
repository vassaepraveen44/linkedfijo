import 'package:flutter/material.dart';
import 'package:flutter_starter_kit/components/cards/categories_card.dart';
import 'package:flutter_starter_kit/components/no_internet_widget.dart';
import 'package:flutter_starter_kit/components/text/text_widget.dart';
import 'package:flutter_starter_kit/constants/image_constants.dart';
import 'package:flutter_starter_kit/constants/theme_constants.dart';
import 'package:flutter_starter_kit/screens/FindJobsScreen/components/filter_card.dart';
import 'package:flutter_starter_kit/screens/HireStaffScreen/components/hire_staff_lists_card.dart';
import 'package:flutter_starter_kit/screens/HireStaffSearchScreen/hire_staff_search_screen.dart';
import 'package:flutter_starter_kit/screens/JobCategoriesScreen/job_categories_screen.dart';
import 'package:flutter_starter_kit/screens/QuickServicesHomeScreen/components/appbar.dart';
import 'package:flutter_starter_kit/screens/StaffDetailsScreen/staff_details_screen.dart';
import 'package:flutter_starter_kit/utils/helpers/twl.dart';
import 'package:get/get_utils/get_utils.dart';
import 'package:sizer/sizer.dart';



class HireStaffScreenBody extends StatelessWidget {
  const HireStaffScreenBody({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: ThemeConstants.transparentAppBar,
      body: InternetConnectionWrapper(
        child: ListView(
          shrinkWrap: true,
          scrollDirection: Axis.vertical,
          physics: const ClampingScrollPhysics(),
          children: [
            Stack(
              children: [
                ProfileDetailsCard(
                  profileName: 'Hello John!',
                  loactionDetails: 'Current Location',
                  searchTap: () {
                    Twl.navigateToScreenAnimated(HireStaffSearchScreen(),
                        context: context);
                  },
                  notificationTap: () {},
                  filterTap: () {},
                 
                ),
              ],
            ),

            //------------ jobs part ----------------------------
            Transform.translate(
              offset: Offset(0, -3.h),
              child: Container(
                height: 6.h,
                decoration: const BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.only(
                        topRight: Radius.circular(25),
                        topLeft: Radius.circular(25))),
                child: Padding(
                  padding: EdgeInsets.symmetric(horizontal: 1.h),
                  child: Column(
                    children: [
                      SizedBox(
                        height: 2.4.h,
                      ),
                      Row(
                        children: [
                          Image.asset(
                            ImageConstants.jobFilter,
                            height: 3.h,
                          ),
                          SizedBox(
                            width: 2.w,
                          ),
                          Expanded(
                            child: SizedBox(
                              height: 3.5.h,
                              child: ListView.builder(
                                  shrinkWrap: true,
                                  itemCount: 10,
                                  scrollDirection: Axis.horizontal,
                                  physics: const ScrollPhysics(),
                                  itemBuilder: (_, index) {
                                    return const FilterCardWidget(
                                      filterName: 'Work From Home',
                                    );
                                  }),
                            ),
                          )
                        ],
                      ),
                    ],
                  ),
                ),
              ),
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
                      Twl.navigateToScreenAnimated(const StaffDetailsScreen(),
                          context: context);
                    },
                    child: HireStaffListsCard(
                      skills: "figma, adobe, illustrator",
                      amount: "5",
                      experience: 1,
                      avatarHeight: 5.5.h,
                      avatarLeft: 3.w,
                      avatarTop: 1.h,
                      avatarWidth: 12.w,
                      imageUrl: ImageConstants.pavan,
                      title: 'UI/UX Designer',
                      subtitle: 'Pavan Reddy',
                      location: 'Madhapur, Hyderabad',
                      bookmarkTap: () {},
                      viewStatus: 'Viewed',
                      postedOn: 'April 10, 2025',
                      postDetailsView: '2 days ago',
                    ),
                  );
                }),
            SizedBox(
              height: 2.h,
            ),
            Container(
              height: 27.h,
              decoration: BoxDecoration(
                gradient: ThemeConstants.containerBackgroundGradient,
              ),
              child: Padding(
                padding: EdgeInsets.only(left: 2.w, top: 2.h),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Padding(
                      padding: EdgeInsets.only(left: 4.w),
                      child: GlobalText(
                        fontSize: 14.sp,
                        fontWeight: FontWeight.w500,
                        text: "Explore More Categories",
                      ),
                    ),
                    SizedBox(
                      height: 21.h,
                      child: ListView.builder(
                          itemCount: 10,
                          scrollDirection: Axis.horizontal,
                          physics: const BouncingScrollPhysics(),
                          shrinkWrap: true,
                          itemBuilder: (_, i) {
                            final screenWidth =
                                MediaQuery.of(context).size.width;
                            return SizedBox(
                              width: screenWidth *
                                  0.55, // 👈 Viewport effect (like viewportFraction)
                              child: GestureDetector(
                                onTap: () {
                                  Twl.navigateToScreenAnimated(
                                      const JobCatergoriesScreen(),
                                      context: context);
                                },
                                child: CategoryExploreCard(
                                  imageUrl:
                                      "https://images.pexels.com/photos/31832305/pexels-photo-31832305/free-photo-of-construction-worker-carrying-blue-cable-in-wellington.jpeg?auto=compress&cs=tinysrgb&w=1260&h=750&dpr=1",
                                  title: 'Data Entry'.tr,
                                  jobsCount: '450',
                                  rating: '4.2',
                                ),
                              ),
                            );
                          }),
                    ),
                  ],
                ),
              ),
            ),
            SizedBox(
              height: 2.h,
            ),
            ListView.builder(
                shrinkWrap: true,
                scrollDirection: Axis.vertical,
                itemCount: 3,
                padding: EdgeInsets
                    .zero, // Remove any default padding of the ListView
                physics: const ClampingScrollPhysics(),
                itemBuilder: (_, index) {
                  return HireStaffListsCard(
                    skills: "figma, adobe, illustrator",
                    experience: 1,
                    amount: "5",
                    avatarHeight: 5.5.h,
                    avatarLeft: 3.w,
                    avatarTop: 1.h,
                    avatarWidth: 12.w,
                    imageUrl: ImageConstants.profile,
                    title: 'UI/UX Designer',
                    subtitle: 'Lavanya Reddy',
                    location: 'Madhapur, Hyderabad',
                    bookmarkTap: () {},
                    viewStatus: 'Viewed',
                    postedOn: 'April 10, 2025',
                    postDetailsView: '2 days ago',
                  );
                }),
            SizedBox(
              height: 2.h,
            ),
            Container(
              height: 35.h,
              color: ThemeConstants.urgentHiringBgColor,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Padding(
                    padding: EdgeInsets.only(left: 4.w, top: 2.h),
                    child: GlobalText(
                      text: "Actively looking",
                      fontSize: 14.sp,
                      fontWeight: FontWeight.bold,
                      color: Colors.red,
                    ),
                  ),
                  SizedBox(
                    height: 2.h,
                  ),
                  Expanded(
                    child: PageView.builder(
                      itemCount: 5,
                      controller: PageController(viewportFraction: 0.9),
                      padEnds: false,
                      itemBuilder: (_, index) {
                        return HireStaffListsCard(
                          skills: "figma, adobe, illustrator",
                          amount: "5",
                          experience: 1,
                          avatarHeight: 5.1.h,
                          avatarLeft: 1.2.w,
                          avatarTop: 1.2.h,
                          avatarWidth: 12.w,
                          imageUrl: ImageConstants.profile,
                          title: 'UI/UX Designer',
                          subtitle: 'techWeblabs',
                          location: 'Madhapur, Hyderabad',
                          bookmarkTap: () {},
                          viewStatus: 'Viewed',
                          postedOn: 'April 10, 2025',
                          postDetailsView: '2 days ago',
                        );
                      },
                    ),
                  ),
                ],
              ),
            ),
            SizedBox(
              height: 5.h,
            ),
          ],
        ),
      ),
    );
  }
}
