import 'package:flutter/material.dart';
import 'package:flutter_starter_kit/constants/theme_constants.dart';
import 'package:flutter_starter_kit/screens/QuickServicesHomeScreen/components/appbar.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'package:sizer/sizer.dart';

import '../../components/loaders/shimmer_loading.dart';
import '../../providers/find_job_catgories_provider.dart';
import '../../providers/home_job_listings_provider.dart';
import '../../utils/helpers/twl.dart';
import '../FindJobsScreen/components/job_lists_card.dart';
import '../JobViewScreen/job_view_screen.dart';

class JobcategoriesViewScreen extends StatefulWidget {
  const JobcategoriesViewScreen({super.key});

  @override
  State<JobcategoriesViewScreen> createState() =>
      _JobcategoriesViewScreenState();
}

class _JobcategoriesViewScreenState extends State<JobcategoriesViewScreen> {
  bool wishList = false;
  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) async {
      await context.read<FindJobCatgoriesProvider>().HomeJobViewListings();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: ThemeConstants.transparentAppBar,
      body: Column(
        children: [
          const CommonJobCategoryAppBar(),
          SizedBox(
            height: 2.h,
          ),
          Consumer<FindJobCatgoriesProvider>(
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

              if (jobProve.getJobCategoryList == null ||
                  jobProve.getJobCategoryList.isEmpty) {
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

              return Expanded(
                child: ListView.builder(
                    shrinkWrap: true,
                    scrollDirection: Axis.vertical,
                    itemCount: jobProve.getJobCategoryList.length,
                    padding: EdgeInsets
                        .zero, // Remove any default padding of the ListView
                    physics: const ClampingScrollPhysics(),
                    itemBuilder: (_, index) {
                      final job = jobProve.getJobCategoryList[index];

                      return GestureDetector(
                        onTap: () {
                          // context.read<HomeJobListingsProvider>().setjobIdFun =
                          //     job['id'].toString();
                          // print(
                          //     "Job id >>>>>>>>>${context.read<HomeJobListingsProvider>().jobId}");
                          // Twl.navigateToScreenAnimated(const JobViewScreen(),
                          //     context: context);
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
                          subtitle:
                              job['employer_details']['company_name'] ?? "",
                          location: job['employer_details']['address'] ?? "",
                          amountRate: '₹ ${job['salary_range']}',
                          bookmarkTap: () {
                            context
                                .read<FindJobCatgoriesProvider>()
                                .setjobViewIdFun = job['id'].toString();
                            print("Job id >>>>>>>>>${job['id'].toString()}");
                            context
                                .read<FindJobCatgoriesProvider>()
                                .setjobViewIdFun = job['id'].toString();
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
                    }),
              );
            },
          ),
          // const SizedBox(height: 50),
        ],
      ),
    );
  }
}
