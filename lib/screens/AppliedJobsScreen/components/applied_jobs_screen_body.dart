import 'package:flutter/material.dart';
import 'package:flutter_starter_kit/constants/image_constants.dart';
import 'package:flutter_starter_kit/screens/AppliedJobsScreen/components/applied_job_list_card.dart';
import 'package:flutter_starter_kit/screens/DomesticJobCategoriesScreen/components/domestic_shimmer.dart';
import 'package:provider/provider.dart';
import 'package:sizer/sizer.dart';

import '../../../providers/home_job_listings_provider.dart';

class AppliedJobsScreenBody extends StatefulWidget {
  const AppliedJobsScreenBody({super.key});

  @override
  State<AppliedJobsScreenBody> createState() => _AppliedJobsScreenBodyState();
}

class _AppliedJobsScreenBodyState extends State<AppliedJobsScreenBody> {
  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) async {
      await context.read<HomeJobListingsProvider>().ListAppliedJobs();
    });
  }

  int currentIndex = 0;
  Set<int> bookmarkedIndices = {};
  bool wishList = false;

  final statusMap = {
    1: JobStatus.applied,
    2: JobStatus.shortlisted,
    3: JobStatus.rejected,
    4: JobStatus.selected,
    5: JobStatus.notSelected,
    6: JobStatus.hired,
    7: JobStatus.notHired,
  };

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      child: Column(
        children: [
          SizedBox(
            height: 1.h,
          ),
          Consumer<HomeJobListingsProvider>(
            builder: (BuildContext context, value, Widget? child) {
              if (value.isLoading) {
                return ListView.builder(
                    shrinkWrap: true,
                    itemCount: 5,
                    itemBuilder: (_, i) {
                      return ShimmerJobCard(
                        height: 20.h,
                      );
                    });
              }

              return ListView.builder(
                  shrinkWrap: true,
                  scrollDirection: Axis.vertical,
                  itemCount: value.getappliedList.length,
                  padding: EdgeInsets
                      .zero, // Remove any default padding of the ListView
                  physics: const ClampingScrollPhysics(),
                  itemBuilder: (_, index) {
                    final apl = value.getappliedList[index];
                    final jobStatus =
                        statusMap[apl['status']] ?? JobStatus.applied;
                    return GestureDetector(
                      onTap: () {
                        // Twl.navigateToScreenAnimated(const JobViewScreen(),
                        //     context: context);
                      },
                      child: AppliedJobListsCard(
                        jobStatus:
                            jobStatus, // or .shortlisted, .selected, .hired
                        avatarHeight: 5.h,
                        avatarLeft: 3.5.w,
                        avatarTop: 0.8.h,
                        avatarWidth: 5.h,
                        imageUrl: apl['company_logo'] ?? "",
                        title: apl['job_title'] ?? "",
                        subtitle: apl['company_name'] ?? "",
                        location: apl['address'] ?? "",
                        amountRate: (apl['salary_range'] == null ||
                                apl['salary_range'] == "")
                            ? apl['salary_range']
                            : "₹ ${apl['salary_range']}" ?? '',
                        bookmarkTap: () {
                          setState(() {
                            if (bookmarkedIndices.contains(index)) {
                              bookmarkedIndices.remove(index);
                            } else {
                              bookmarkedIndices.add(index);
                            }
                          });
                          context.read<HomeJobListingsProvider>().setjobIdFun =
                              apl['job_id'].toString();
                          value.ToggleBookmarkJob();
                        },
                        workDescription: '',
                        worktypeDescription: apl['job_type'] ?? "",
                        workExperienceDescription: 'min.exp 1-2 years',
                        viewStatus: 'Viewed',
                        postStatus: 'recruiter is intrested in You',
                        postDetailsView: '2 days ago',
                        isViewed: apl['viewed'] ?? false,
                        imageIcon: bookmarkedIndices.contains(index)
                            ? Icons.bookmark
                            : Icons.bookmark_border_outlined,
                      ),
                    );
                  });
            },
          ),
        ],
      ),
    );
  }
}
