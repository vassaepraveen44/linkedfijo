import 'package:flutter/material.dart';
import 'package:flutter_starter_kit/components/text/text_widget.dart';
import 'package:flutter_starter_kit/constants/image_constants.dart';
import 'package:flutter_starter_kit/constants/theme_constants.dart';
import 'package:flutter_starter_kit/components/cards/categories_card.dart';
import 'package:flutter_starter_kit/providers/find_job_catgories_provider.dart';
import 'package:flutter_starter_kit/providers/profile_provider.dart';
import 'package:flutter_starter_kit/screens/FindJobSearchScreen/components/find_job_filter_Component.dart';
import 'package:flutter_starter_kit/screens/FindJobSearchScreen/providers/find_job_search_provider.dart';
import 'package:flutter_starter_kit/screens/JobCategoriesScreen/job_categories_screen.dart';
import 'package:flutter_starter_kit/screens/JobViewScreen/job_view_screen.dart';
import 'package:flutter_starter_kit/utils/helpers/twl.dart';
import 'package:get/get.dart';
import 'package:get/get_utils/get_utils.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'package:sizer/sizer.dart';
import '../../components/loaders/shimmer_loading.dart';
import '../../providers/home_job_listings_provider.dart';
import '../FindJobSearchScreen/find_job_search_screen.dart';
import '../QuickServicesHomeScreen/components/appbar.dart';
import 'components/filter_card.dart';
import 'components/job_lists_card.dart';

class FindJobScreen extends StatefulWidget {
  const FindJobScreen({super.key});

  @override
  State<FindJobScreen> createState() => _FindJobScreenState();
}

class _FindJobScreenState extends State<FindJobScreen> {
  @override
  initState() {
    super.initState();
    // Fetch categories when the screen is initialized
    WidgetsBinding.instance.addPostFrameCallback((_) {
      Provider.of<HomeJobListingsProvider>(context, listen: false)
          .HomeJobListings(context: context);
      // context.read<FindJobSearchProvider>().HomeJobListingsFilter();
    });
  }

  bool wishList = false;
  @override
  Widget build(BuildContext context) {
    final provider = Provider.of<FindJobSearchProvider>(context);
    final categories = provider.filterOptions.keys.toList();
    // final options = provider.currentOptions;
    // final selectedOption = provider.selectedOption;
    final selectedCategory = provider.selectedCategory;
    // final selectedFilters = provider.selectedFilters;
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: ThemeConstants.transparentAppBar,
      body: ListView(
        shrinkWrap: true,
        scrollDirection: Axis.vertical,
        physics: const ClampingScrollPhysics(),
        children: [
          Stack(
            children: [
              ChangeNotifierProvider(
                create: (BuildContext context) {
                  return ProfileProvider()
                    ..MyProfile()
                    ..getCurrentLocation();
                },
                child: Consumer<ProfileProvider>(
                    builder: (BuildContext context, value, Widget? child) {
                  if (value.isLoading) {
                    return SmallLoader();
                  }
                  if (value.fullName == null || value.fullName.isEmpty) {
                    return Center(
                      child: GlobalText(text: "profile not found"),
                    );
                  }
                  return ProfileDetailsCard(
                    profileName: 'Hello ${value.fullName}',
                    loactionDetails: value.currentlocation != null
                        ? "${value.currentlocation['address'] ?? 'Location not available'},"
                        : "Location not available",
                    searchTap: () {
                      // Twl.navigateToScreenAnimated(FindJobSearchScreen(),
                      //     context: context);
                    },
                    notificationTap: () {},
                    filterTap: () async {
                      context.read<FindJobSearchProvider>().clearFilters();
                      //find job filter
                      showModalBottomSheet(
                        context: context,
                        isScrollControlled: true,
                        backgroundColor: Colors.transparent,
                        builder: (context) {
                          return FindJobSearchFilterComponent(
                            onClose: () {
                              Navigator.pop(context);
                            },
                          );
                        },
                      );
                    },
                  );
                }),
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
                        // Expanded(
                        //   child: SizedBox(
                        //     height: 3.5.h,
                        //     child: ListView.builder(
                        //         shrinkWrap: true,
                        //         itemCount: 10,
                        //         scrollDirection: Axis.horizontal,
                        //         physics: const ScrollPhysics(),
                        //         itemBuilder: (_, index) {
                        //           return const FilterCardWidget(
                        //             filterName: 'Work From Home',
                        //           );
                        //         }),
                        //   ),
                        // )
                        Consumer<FindJobSearchProvider>(
                          builder: (BuildContext context,
                                  FindJobSearchProvider value, Widget? child) =>
                              Expanded(
                            child: SizedBox(
                              height: 3.5.h, // Adjust height based on your UI
                              child: ListView.builder(
                                scrollDirection: Axis.horizontal,
                                itemCount: categories.length,
                                itemBuilder: (context, index) {
                                  final category = categories[index];
                                  final isSelected =
                                      category == selectedCategory;

                                  return GestureDetector(
                                    onTap: () {
                                      provider.selectCategory(category);
                                      print("category: $category");
                                      context
                                          .read<FindJobSearchProvider>()
                                          .clearFilters();
                                      //find job filter
                                      showModalBottomSheet(
                                          context: context,
                                          isScrollControlled: true,
                                          backgroundColor: Colors.transparent,
                                          builder: (context) {
                                            return FindJobSearchFilterComponent(
                                              onClose: () {
                                                Navigator.pop(context);
                                              },
                                            );
                                          });
                                    },
                                    child: Container(
                                      padding: EdgeInsets.symmetric(
                                          horizontal: 3.w, vertical: 0.5.h),
                                      margin:
                                          EdgeInsets.symmetric(horizontal: 1.w),
                                      decoration: BoxDecoration(
                                        color: isSelected
                                            ? ThemeConstants.primary
                                                .withOpacity(0.1)
                                            : ThemeConstants.whiteBackgroundCLR,
                                        border: Border.all(
                                          color: isSelected
                                              ? ThemeConstants.primary
                                              : ThemeConstants.greytext,
                                        ),
                                        borderRadius: BorderRadius.circular(20),
                                      ),
                                      child: Center(
                                        child: GlobalText(
                                          text: category,
                                          fontSize: 9.sp,
                                          color: isSelected
                                              ? ThemeConstants.primary
                                              : ThemeConstants.blackColor,
                                          fontWeight: isSelected
                                              ? FontWeight.w500
                                              : FontWeight.normal,
                                        ),
                                      ),
                                    ),
                                  );
                                },
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
          ),

          Consumer<HomeJobListingsProvider>(
            builder: (BuildContext context, jobProve, Widget? child) {
              if (jobProve.isLoading) {
                return SizedBox(
                  height: 50.h,
                  child: Center(
                    child: ShimmerLoading(
                      width: 90.w,
                      height: 20.h,
                    ),
                  ),
                );
              }

              if (jobProve.getfindJobHomeList == null ||
                  jobProve.getfindJobHomeList.isEmpty) {
                return SizedBox(
                  height: 50.h,
                  child: Center(
                    child: Text(
                      'No jobs found',
                      style: GoogleFonts.poppins(
                        fontSize: 16.sp,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ),
                );
              }

              return ListView.builder(
                  shrinkWrap: true,
                  scrollDirection: Axis.vertical,
                  itemCount: jobProve.getfindJobHomeList.length,
                  padding: EdgeInsets
                      .zero, // Remove any default padding of the ListView
                  physics: const ClampingScrollPhysics(),
                  itemBuilder: (_, index) {
                    final job = jobProve.getfindJobHomeList[index];

                    return GestureDetector(
                      onTap: () {
                        context.read<HomeJobListingsProvider>().setjobIdFun =
                            job['id'].toString();
                        print(
                            "Job id >>>>>>>>>${context.read<HomeJobListingsProvider>().jobId}");
                        Twl.navigateToScreenAnimated(const JobViewScreen(),
                            context: context);
                      },
                      child: JobListsCard(
                        wishList: jobProve.isBookmarked(job['id'].toString()),
                        isViewed: job['viewed'] ?? false,
                        avatarHeight: 5.5.h,
                        avatarLeft: 3.w,
                        avatarTop: 0.8.h,
                        avatarWidth: 12.w,
                        imageUrl: job['employer_details']['logo'] ?? "",
                        title: job['job_title'] ?? "",
                        subtitle: job['employer_details']['company_name'] ?? "",
                        location: job['employer_details']['address'] ?? "",
                        amountRate: '₹ ${job['salary_range']}',
                        bookmarkTap: () {
                          // context.read<HomeJobListingsProvider>().setjobIdFun =
                          //     job['id'].toString();
                          // print("Job id >>>>>>>>>${job['id'].toString()}");
                          context.read<HomeJobListingsProvider>().setjobIdFun =
                              job['id'].toString();
                          jobProve.ToggleBookmarkJob();

                          setState(() {
                            wishList = !wishList;
                          });
                        },
                        workDescription: job['work_mode'] ?? "",
                        worktypeDescription: job['job_duration'] ?? "",
                        workExperienceDescription:
                            job['experience_required'] ?? "",
                        viewStatus: 'Viewed',
                        postStatus: ' urgently hiring',
                        postDetailsView: job['created_on'] ?? "",
                      ),
                    );
                  });
            },
          ),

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
                    child: Consumer<FindJobCatgoriesProvider>(
                      builder: (context, provider, _) {
                        if (provider.isLoading) {
                          return const Center(
                              child: CircularProgressIndicator());
                        }
                        final list = provider.getFindJobCategoryList;
                        if (list.isEmpty) {
                          return const Center(
                              child: Text('No categories available.'));
                        }
                        return ListView.builder(
                          itemCount: 10,
                          scrollDirection: Axis.horizontal,
                          physics: const BouncingScrollPhysics(),
                          shrinkWrap: true,
                          itemBuilder: (_, i) {
                            final findjobcat = list[i];
                            final screenWidth =
                                MediaQuery.of(context).size.width;
                            return SizedBox(
                              width: screenWidth * 0.55,
                              child: GestureDetector(
                                onTap: () {
                                  Twl.navigateToScreenAnimated(
                                    const JobCatergoriesScreen(),
                                    context: context,
                                  );
                                },
                                child: CategoryExploreCard(
                                  imageUrl: findjobcat['icon'] ?? '',
                                  title: findjobcat['name'] ?? '',
                                  jobsCount:
                                      findjobcat['no_of_jobs'].toString() ??
                                          "0",
                                  rating: '4.2',
                                ),
                              ),
                            );
                          },
                        );
                      },
                    ),
                  ),
                ],
              ),
            ),
          ),
          SizedBox(
            height: 2.h,
          ),
          Consumer<HomeJobListingsProvider>(
            builder: (BuildContext context, jobProve, Widget? child) {
              return ListView.builder(
                  shrinkWrap: true,
                  scrollDirection: Axis.vertical,
                  itemCount: jobProve.getfindJobHomeList.length,
                  padding: EdgeInsets
                      .zero, // Remove any default padding of the ListView
                  physics: const ClampingScrollPhysics(),
                  itemBuilder: (_, index) {
                    final job = jobProve.getfindJobHomeList[index];

                    return GestureDetector(
                      onTap: () {
                        context.read<HomeJobListingsProvider>().setjobIdFun =
                            job['id'].toString();
                        print(
                            "Job id >>>>>>>>>${context.read<HomeJobListingsProvider>().jobId}");
                        Twl.navigateToScreenAnimated(const JobViewScreen(),
                            context: context);
                      },
                      child: JobListsCard(
                        wishList: wishList,
                        isViewed: job['viewed'],
                        avatarHeight: 5.5.h,
                        avatarLeft: 3.w,
                        avatarTop: 0.8.h,
                        avatarWidth: 12.w,
                        imageUrl: job['employer_details']['logo'] ?? "",
                        title: job['job_title'] ?? "",
                        subtitle: job['employer_details']['company_name'] ?? "",
                        location: job['employer_details']['address'] ?? "",
                        amountRate: '₹ ${job['salary_range']}',
                        bookmarkTap: () {},
                        workDescription: job['work_mode'] ?? "",
                        worktypeDescription: job['job_duration'] ?? "",
                        workExperienceDescription:
                            job['experience_required'] ?? "",
                        viewStatus: 'Viewed',
                        postStatus: ' urgently hiring',
                        postDetailsView: job['created_on'] ?? "",
                      ),
                    );
                  });
            },
          ),
          SizedBox(
            height: 2.h,
          ),
          Container(
            height: 35.6.h,
            color: ThemeConstants.urgentHiringBgColor,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Padding(
                  padding: EdgeInsets.only(left: 4.w, top: 2.h),
                  child: GlobalText(
                    text: "Urgently Hiring",
                    fontSize: 14.sp,
                    fontWeight: FontWeight.bold,
                    color: Colors.red,
                  ),
                ),
                SizedBox(
                  height: 2.h,
                ),
                Consumer<HomeJobListingsProvider>(
                  builder: (BuildContext context, jobProv, Widget? child) {
                    return Expanded(
                      child: PageView.builder(
                        itemCount: jobProv.getfindJobHomeList.length,
                        controller: PageController(viewportFraction: 0.9),
                        padEnds: false,
                        itemBuilder: (_, index) {
                          final job = jobProv.getfindJobHomeList[index];
                          return GestureDetector(
                            onTap: () {
                              context
                                  .read<HomeJobListingsProvider>()
                                  .setjobIdFun = job['id'].toString();
                              print(
                                  "Job id >>>>>>>>>${context.read<HomeJobListingsProvider>().jobId}");
                              Twl.navigateToScreenAnimated(
                                  const JobViewScreen(),
                                  context: context);
                            },
                            child: JobListsCard(
                              wishList: wishList,
                              isViewed: job['viewed'],
                              avatarHeight: 5.1.h,
                              avatarLeft: 1.2.w,
                              avatarTop: 1.2.h,
                              avatarWidth: 12.w,
                              imageUrl: job['employer_details']['logo'] ?? "",
                              title: job['job_title'] ?? "",
                              subtitle:
                                  job['employer_details']['company_name'] ?? "",
                              location:
                                  job['employer_details']['address'] ?? "",
                              amountRate: '₹ ${job['salary_range']}',
                              bookmarkTap: () {},
                              workDescription: job['work_mode'] ?? "",
                              worktypeDescription: job['job_duration'] ?? "",
                              workExperienceDescription:
                                  job['experience_required'] ?? "",
                              viewStatus: 'Viewed',
                              postStatus: 'urgently hiring',
                              postDetailsView: job['created_on'] ?? "",
                            ),
                          );
                        },
                      ),
                    );
                  },
                ),
              ],
            ),
          ),

          SizedBox(
            height: 5.h,
          ),
        ],
      ),
    );
  }
}
