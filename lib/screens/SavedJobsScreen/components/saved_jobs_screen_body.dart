import 'package:flutter/material.dart';
import 'package:flutter_starter_kit/components/text/text_widget.dart';
import 'package:flutter_starter_kit/constants/image_constants.dart';
import 'package:flutter_starter_kit/constants/theme_constants.dart';
import 'package:flutter_starter_kit/screens/DomesticJobCategoriesScreen/components/domestic_shimmer.dart';
import 'package:flutter_starter_kit/screens/SavedJobsScreen/components/saved_job_list_card.dart';
import 'package:provider/provider.dart';
import 'package:sizer/sizer.dart';

import '../../../providers/home_job_listings_provider.dart';

class SavedJobsScreenBody extends StatefulWidget {
  const SavedJobsScreenBody({super.key});

  @override
  State<SavedJobsScreenBody> createState() => _SavedJobsScreenBodyState();
}

class _SavedJobsScreenBodyState extends State<SavedJobsScreenBody> {
  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) async {
      await context.read<HomeJobListingsProvider>().ListBookmarkedJobs();
    });
  }

  int currentIndex = 0;
  Set<int> bookmarkedIndices = {};

  @override
  Widget build(BuildContext context) {
    return Consumer<HomeJobListingsProvider>(
      builder: (BuildContext context, savedProv, Widget? child) {
        if (savedProv.isLoading) {
          return ListView.builder(
              shrinkWrap: true,
              itemCount: 6,
              itemBuilder: (_, i) {
                return ShimmerJobCard(
                  height: 20.2.h,
                );
              });
        }
        if (savedProv.getSavedJobsList == null ||
            savedProv.getSavedJobsList.isEmpty) {
          return Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Center(
                child: GlobalText(
                  text: "No Saved Jobs",
                  fontSize: 12.sp,
                  color: ThemeConstants.blackColor,
                  fontWeight: FontWeight.bold,
                ),
              )
            ],
          );
        }

        return SingleChildScrollView(
          child: Column(
            children: [
              ListView.builder(
                shrinkWrap: true,
                scrollDirection: Axis.vertical,
                itemCount: savedProv.getSavedJobsList.length,
                padding: EdgeInsets.zero,
                physics: const ClampingScrollPhysics(),
                itemBuilder: (_, index) {
                  final savedJobs = savedProv.getSavedJobsList[index];

                  return GestureDetector(
                    onTap: () {
                      // Navigate to job details if needed
                    },
                    child: SavedJobsListsCard(
                      isviewed: savedJobs['viewed'] ?? false,
                      avatarHeight: 5.h,
                      avatarLeft: 3.5.w,
                      avatarTop: 0.6.h,
                      avatarWidth: 5.h,
                      imageUrl: savedJobs['company_logo'] ?? "",
                      title: savedJobs['job_title'] ?? "",
                      subtitle: savedJobs['company_name'] ?? "",
                      location: savedJobs['address'] ?? "",
                      amountRate: (savedJobs['salary_range'] == null ||
                              savedJobs['salary_range'] == "")
                          ? savedJobs['salary_range'] ?? ""
                          : '₹ ${savedJobs['salary_range'] ?? ""}',
                      bookmarkTap: () {
                        setState(() {
                          if (bookmarkedIndices.contains(index)) {
                            bookmarkedIndices.remove(index);
                          } else {
                            bookmarkedIndices.add(index);
                          }
                        });
                        context.read<HomeJobListingsProvider>().setjobIdFun =
                            savedJobs['job_id'].toString();
                        savedProv.ToggleBookmarkJob();
                      },
                      workDescription: savedJobs['work_mode'] ?? "",
                      worktypeDescription: savedJobs['job_type'] ?? "",
                      workExperienceDescription:
                          savedJobs['experience_required'] ?? "",
                      viewStatus: 'Viewed',
                      postStatus: 'recruiter is interested in You',
                      postDetailsView: savedJobs['created_on'] ?? "",
                      imageIcon: !bookmarkedIndices.contains(index)
                          ? Icons.bookmark
                          : Icons.bookmark_border_outlined,
                    ),
                  );
                },
              ),
            ],
          ),
        );
      },
    );
  }
}
