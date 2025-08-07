import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_starter_kit/components/buttons/global_button.dart';
import 'package:flutter_starter_kit/components/buttons/global_button2.dart';
import 'package:flutter_starter_kit/components/loaders/shimmer_loading.dart';
import 'package:flutter_starter_kit/providers/apiProvider.dart';
import 'package:flutter_starter_kit/providers/find_job_catgories_provider.dart';
import 'package:flutter_starter_kit/screens/DomesticJobCategoriesScreen/components/domestic_shimmer.dart';
import 'package:flutter_starter_kit/screens/PostNewJobsScreen/Post_new_jobs.dart';
import 'package:provider/provider.dart';
import 'package:sizer/sizer.dart';

// Assuming these are your imports based on your GlobalText widget
import '../../components/text/text_widget.dart';
import '../../constants/image_constants.dart';
import '../../constants/theme_constants.dart';
import '../../utils/helpers/twl.dart';
import '../CustomerDetailsScreen/customer_details_screen.dart';

class JobModel {
  final String name;
  final String location;
  final String bookingTime;
  final String bookingDate;
  final String avatar;
  final bool isCompleted;

  JobModel({
    required this.name,
    required this.location,
    required this.bookingTime,
    required this.bookingDate,
    required this.avatar,
    this.isCompleted = false,
  });
}

class ManageJobsScreen extends StatefulWidget {
  const ManageJobsScreen({Key? key}) : super(key: key);

  @override
  State<ManageJobsScreen> createState() => _ManageJobsScreenState();
}

class _ManageJobsScreenState extends State<ManageJobsScreen>
    with SingleTickerProviderStateMixin {
  late TabController _tabController;
  // List<JobModel> activeJobs = [];
  // List<JobModel> closedJobs = [];

  @override
  void initState() {
    super.initState();

    _tabController = TabController(length: 2, vsync: this);
    _tabController.addListener(() {
      setState(() {}); // Rebuilds the widget when the tab index changes
    });
    WidgetsBinding.instance.addPostFrameCallback((_) async {
      // Load initial data for both tabs
      await context.read<FindJobCatgoriesProvider>().ManageJobs();
      // context.read<FindJobCatgoriesProvider>().ManageClosedJobs();
    });
    // _loadSampleData();
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[50],
      appBar: AppBar(
        backgroundColor: ThemeConstants.whiteBackgroundCLR,
        surfaceTintColor: ThemeConstants.whiteBackgroundCLR,
        elevation: 0,
        leadingWidth: 9.w, // Adjust width as needed
        leading: GestureDetector(
          onTap: () {
            Twl.navigateBack();
          },
          child: Padding(
            padding: EdgeInsets.symmetric(horizontal: 2.w),
            child: Image.asset(
              ImageConstants.blackarrow,
              height: 2.h,
              fit: BoxFit.contain,
            ),
          ),
        ),
        title: GlobalText(
          text: 'Manage Jobs',
          fontSize: 11.sp,
          fontWeight: FontWeight.w600,
          color: Colors.black,
        ),
        centerTitle: false,
      ),
      body: Column(
        children: [
          SizedBox(height: 2.h),
          Padding(
            padding: EdgeInsets.symmetric(horizontal: 4.w),
            child: Container(
              height: 6.h,
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(100),
                border: Border.all(color: Colors.grey.shade300),
              ),
              child: Row(
                children: [
                  // Active Jobs Tab
                  Expanded(
                    child: GestureDetector(
                      onTap: () {
                        _tabController.animateTo(0);
                        context.read<FindJobCatgoriesProvider>().ManageJobs();
                        setState(() {});
                      },
                      child: Container(
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(100),
                          gradient: _tabController.index == 0
                              ? ThemeConstants.kAppGradient
                              : null,
                        ),
                        alignment: Alignment.center,
                        child: GlobalText(
                          text: 'Active Jobs',
                          fontSize: 11.sp,
                          fontWeight: FontWeight.w500,
                          color: _tabController.index == 0
                              ? Colors.white
                              : Colors.black,
                        ),
                      ),
                    ),
                  ),

                  // Closed Jobs Tab
                  Expanded(
                    child: GestureDetector(
                      onTap: () {
                        _tabController.animateTo(1);
                        context
                            .read<FindJobCatgoriesProvider>()
                            .ManageClosedJobs();
                        setState(() {});
                      },
                      child: Container(
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(100),
                          gradient: _tabController.index == 1
                              ? const LinearGradient(
                                  begin: Alignment.topLeft,
                                  end: Alignment.bottomRight,
                                  colors: [
                                    Color(0xFFADA0FF),
                                    Color(0xFF4B3ABC),
                                  ],
                                )
                              : null,
                        ),
                        alignment: Alignment.center,
                        child: GlobalText(
                          text: 'Closed Jobs',
                          fontSize: 11.sp,
                          fontWeight: FontWeight.w500,
                          color: _tabController.index == 1
                              ? Colors.white
                              : Colors.black,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),

          // TabBarView for the content (place this below the custom tab bar)
          SizedBox(height: 2.h),
          Expanded(
            child: TabBarView(
              controller: _tabController,
              children: const [
                // Active Jobs Tab
                ActiveJobsPartWidget(),

                // Closed Jobs Tab
                ClosedJobsWidget()
              ],
            ),
          ),
        ],
      ),
      bottomNavigationBar: Container(
        padding: EdgeInsets.all(5.w),
        child: GlobalNormalButton(
            text: 'Post a new job',
            onPressed: () {
              Twl.navigateToScreenAnimated(const PostnewJobs(),
                  context: context);
            }),
      ),
    );
  }
}

Widget _buildJobsList(List<JobModel> jobs, bool isActiveTab) {
  return ListView.builder(
    padding: EdgeInsets.symmetric(horizontal: 5.w, vertical: 1.h),
    itemCount: jobs.length,
    itemBuilder: (context, index) {
      final job = jobs[index];
      return _buildJobCard(job, isActiveTab, context);
    },
  );
}

Widget _buildJobCard(JobModel job, bool isActiveTab, BuildContext context) {
  return GestureDetector(
    onTap: () {
      Twl.navigateToScreenAnimated(CustomerDetailsScreen(), context: context);
    },
    child: Container(
      margin: EdgeInsets.only(bottom: 2.h),
      padding: EdgeInsets.all(3.w),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(10),
        boxShadow: [
          BoxShadow(
            color: Colors.grey.withOpacity(0.1),
            blurRadius: 4,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          // Avatar
          ClipRRect(
            borderRadius: BorderRadius.circular(100),
            child: Image.asset(
              ImageConstants.profileimage,
              width: 12.w,
              height: 12.w,
              fit: BoxFit.cover,
              errorBuilder: (context, error, stackTrace) => Container(
                width: 12.w,
                height: 12.w,
                decoration: BoxDecoration(
                  color: Colors.grey[300],
                  shape: BoxShape.circle,
                ),
                child: Icon(Icons.person, size: 6.w, color: Colors.grey),
              ),
            ),
          ),
          SizedBox(width: 3.w),

          // Details
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                GlobalText(
                  text: job.name,
                  fontSize: 10.sp,
                  fontWeight: FontWeight.w600,
                ),
                SizedBox(height: 0.5.h),
                Row(
                  children: [
                    Image.asset(
                      ImageConstants.location,
                      width: 3.w,
                    ),
                    SizedBox(width: 1.w),
                    GlobalText(
                      text: job.location,
                      fontSize: 7.sp,
                      color: Colors.grey,
                      fontWeight: FontWeight.w500,
                    ),
                  ],
                ),
                SizedBox(height: 0.5.h),
                Row(
                  children: [
                    GlobalText(
                      text: 'Booked on ',
                      fontSize: 7.sp,
                      color: Colors.grey,
                      fontWeight: FontWeight.w500,
                    ),
                    GlobalText(
                      text: '${job.bookingDate} ${job.bookingTime}',
                      fontSize: 7.sp,
                      fontWeight: FontWeight.w500,
                    ),
                  ],
                ),
              ],
            ),
          ),

          // Actions
          Column(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              IconButton(
                icon: Icon(Icons.more_vert, color: Colors.black, size: 5.w),
                onPressed: () {
                  // Show options
                },
              ),
              SizedBox(height: 0.5.h),
              Container(
                padding: EdgeInsets.symmetric(horizontal: 3.w, vertical: 0.8.h),
                decoration: BoxDecoration(
                  // If isActiveTab is true, use the gradient; otherwise, use a grey color.
                  gradient: isActiveTab ? ThemeConstants.kAppGradient : null,
                  color: isActiveTab ? null : Colors.grey,
                  borderRadius: BorderRadius.circular(2.w),
                ),
                child: GlobalText(
                  text: isActiveTab ? 'Completed' : 'Closed',
                  fontSize: 8.sp,
                  color: Colors.white,
                  fontWeight: FontWeight.w500,
                ),
              ),
            ],
          ),
        ],
      ),
    ),
  );
}

class ActiveJobsPartWidget extends StatefulWidget {
  const ActiveJobsPartWidget({super.key});

  @override
  State<ActiveJobsPartWidget> createState() => _ActiveJobsPartWidgetState();
}

class _ActiveJobsPartWidgetState extends State<ActiveJobsPartWidget> {
  @override
  Widget build(BuildContext context) {
    return Consumer<FindJobCatgoriesProvider>(
      builder: (BuildContext context, jobProvider, Widget? child) {
        if (jobProvider.isLoading) {
          return ListView.builder(
              itemCount: 10,
              shrinkWrap: true,
              physics: const BouncingScrollPhysics(),
              itemBuilder: (_, i) {
                return Padding(
                  padding: EdgeInsets.symmetric(horizontal: 2.h, vertical: 0.h),
                  child: ShimmerJobCard(
                    height: 15.h,
                    width: double.infinity,
                  ),
                );
              });
        }
        if (jobProvider.getManageJobList.isEmpty) {
          return Center(
            child: GlobalText(
              text: 'No active jobs found',
              fontSize: 10.sp,
              fontWeight: FontWeight.w500,
              color: Colors.black,
            ),
          );
        }

        return ListView.builder(
            shrinkWrap: true,
            physics: const BouncingScrollPhysics(),
            itemCount: jobProvider.getManageJobList.length,
            itemBuilder: (_, jobindex) {
              return Padding(
                padding: EdgeInsets.symmetric(horizontal: 2.h, vertical: 0.h),
                child: Column(
                  children: [
                    GestureDetector(
                      onTap: () {
                        Twl.navigateToScreenAnimated(CustomerDetailsScreen(),
                            context: context);
                      },
                      child: Container(
                        margin: EdgeInsets.only(bottom: 2.h),
                        padding: EdgeInsets.all(3.w),
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(10),
                          boxShadow: [
                            BoxShadow(
                              color: Colors.grey.withOpacity(0.1),
                              blurRadius: 4,
                              offset: const Offset(0, 2),
                            ),
                          ],
                        ),
                        child: Row(
                          crossAxisAlignment: CrossAxisAlignment.center,
                          children: [
                            // Avatar
                            ClipRRect(
                              borderRadius: BorderRadius.circular(100),
                              child: CachedNetworkImage(
                                imageUrl: jobProvider.getManageJobList[jobindex]
                                        ['user_pic'] ??
                                    '',
                                width: 12.w,
                                height: 12.w,
                                fit: BoxFit.cover,
                                placeholder: (context, url) => Container(
                                  width: 12.w,
                                  height: 12.w,
                                  alignment: Alignment.center,
                                  child:
                                      CircularProgressIndicator(strokeWidth: 2),
                                ),
                                errorWidget: (context, url, error) => Container(
                                  width: 12.w,
                                  height: 12.w,
                                  decoration: BoxDecoration(
                                    color: Colors.grey[300],
                                    shape: BoxShape.circle,
                                  ),
                                  child: Icon(Icons.person,
                                      size: 6.w, color: Colors.grey),
                                ),
                              ),
                            ),
                            SizedBox(width: 3.w),

                            // Details
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  GlobalText(
                                    text: jobProvider.getManageJobList[jobindex]
                                            ['user_name'] ??
                                        '',
                                    fontSize: 10.sp,
                                    fontWeight: FontWeight.w600,
                                  ),
                                  SizedBox(height: 0.5.h),
                                  (jobProvider.getManageJobList[jobindex]
                                                  ['user_location'] ==
                                              null ||
                                          jobProvider
                                              .getManageJobList[jobindex]
                                                  ['user_location']
                                              .isEmpty)
                                      ? GlobalText(
                                          text: '',
                                          fontSize: 7.sp,
                                          color: Colors.grey,
                                          fontWeight: FontWeight.w500,
                                        )
                                      : Row(
                                          children: [
                                            Image.asset(
                                              ImageConstants.location,
                                              width: 3.w,
                                            ),
                                            SizedBox(width: 1.w),
                                            GlobalText(
                                              text:
                                                  jobProvider.getManageJobList[
                                                              jobindex]
                                                          ['user_location'] ??
                                                      '',
                                              fontSize: 7.sp,
                                              color: Colors.grey,
                                              fontWeight: FontWeight.w500,
                                            ),
                                          ],
                                        ),
                                  SizedBox(height: 0.5.h),
                                  Row(
                                    children: [
                                      GlobalText(
                                        text: 'Booked on ',
                                        fontSize: 7.sp,
                                        color: Colors.grey,
                                        fontWeight: FontWeight.w500,
                                      ),
                                      GlobalText(
                                        text: jobProvider
                                                    .getManageJobList[jobindex]
                                                ['hired_at'] ??
                                            '',
                                        fontSize: 7.sp,
                                        fontWeight: FontWeight.w500,
                                      ),
                                    ],
                                  ),
                                ],
                              ),
                            ),

                            // Actions
                            Column(
                              crossAxisAlignment: CrossAxisAlignment.end,
                              children: [
                                // IconButton(
                                //   icon: Icon(Icons.more_vert,
                                //       color: Colors.black, size: 5.w),
                                //   onPressed: () async {},
                                // ),
                                SizedBox(height: 0.5.h),
                                jobProvider.isLoading
                                    ? Center(child: SmallLoader())
                                    : GestureDetector(
                                        onTap: () async {
                                          context
                                              .read<FindJobCatgoriesProvider>()
                                              .setJobIdFun = jobProvider
                                                  .getManageJobList[jobindex]
                                                      ['id']
                                                  .toString() ??
                                              '';

                                          // Show options
                                          await context
                                              .read<FindJobCatgoriesProvider>()
                                              .UpdateJobStatus();
                                        },
                                        child: Container(
                                          padding: EdgeInsets.symmetric(
                                              horizontal: 3.w, vertical: 0.8.h),
                                          decoration: BoxDecoration(
                                            // If isActiveTab is true, use the gradient; otherwise, use a grey color.
                                            gradient:
                                                ThemeConstants.kAppGradient,
                                            color: Colors.grey,
                                            borderRadius:
                                                BorderRadius.circular(2.w),
                                          ),
                                          child: GlobalText(
                                            text: 'Completed',
                                            fontSize: 8.sp,
                                            color: Colors.white,
                                            fontWeight: FontWeight.w500,
                                          ),
                                        ),
                                      ),
                              ],
                            ),
                          ],
                        ),
                      ),
                    ),
                  ],
                ),
              );
            });
      },
    );
  }
}

class ClosedJobsWidget extends StatefulWidget {
  const ClosedJobsWidget({super.key});

  @override
  State<ClosedJobsWidget> createState() => _ClosedJobsWidgetState();
}

class _ClosedJobsWidgetState extends State<ClosedJobsWidget> {
  @override
  Widget build(BuildContext context) {
    return Consumer<FindJobCatgoriesProvider>(
      builder: (BuildContext context, clsProvider, Widget? child) {
        if (clsProvider.isLoading) {
          return ListView.builder(
              itemCount: 10,
              shrinkWrap: true,
              physics: const BouncingScrollPhysics(),
              itemBuilder: (_, i) {
                return Padding(
                  padding: EdgeInsets.symmetric(horizontal: 2.h, vertical: 0.h),
                  child: ShimmerJobCard(
                    height: 15.h,
                    width: double.infinity,
                  ),
                );
              });
        }
        if (clsProvider.getClosedJobList.isEmpty) {
          return Center(
            child: GlobalText(
              text: 'No closed jobs found',
              fontSize: 10.sp,
              fontWeight: FontWeight.w500,
              color: Colors.black,
            ),
          );
        }

        return ListView.builder(
            shrinkWrap: true,
            physics: const BouncingScrollPhysics(),
            itemCount: clsProvider.getClosedJobList.length,
            itemBuilder: (_, jobindex) {
              return Padding(
                padding: EdgeInsets.symmetric(horizontal: 2.h, vertical: 0.h),
                child: Column(
                  children: [
                    Container(
                      margin: EdgeInsets.only(bottom: 2.h),
                      padding: EdgeInsets.all(3.w),
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(10),
                        boxShadow: [
                          BoxShadow(
                            color: Colors.grey.withOpacity(0.1),
                            blurRadius: 4,
                            offset: const Offset(0, 2),
                          ),
                        ],
                      ),
                      child: Row(
                        crossAxisAlignment: CrossAxisAlignment.center,
                        children: [
                          // Avatar
                          ClipRRect(
                            borderRadius: BorderRadius.circular(100),
                            child: CachedNetworkImage(
                              imageUrl: clsProvider.getClosedJobList[jobindex]
                                      ['user_pic'] ??
                                  '',
                              width: 12.w,
                              height: 12.w,
                              fit: BoxFit.cover,
                              placeholder: (context, url) => Container(
                                width: 12.w,
                                height: 12.w,
                                alignment: Alignment.center,
                                child:
                                    CircularProgressIndicator(strokeWidth: 2),
                              ),
                              errorWidget: (context, url, error) => Container(
                                width: 12.w,
                                height: 12.w,
                                decoration: BoxDecoration(
                                  color: Colors.grey[300],
                                  shape: BoxShape.circle,
                                ),
                                child: Icon(Icons.person,
                                    size: 6.w, color: Colors.grey),
                              ),
                            ),
                          ),
                          SizedBox(width: 3.w),

                          // Details
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                GlobalText(
                                  text: clsProvider.getClosedJobList[jobindex]
                                          ['user_name'] ??
                                      '',
                                  fontSize: 10.sp,
                                  fontWeight: FontWeight.w600,
                                ),
                                SizedBox(height: 0.5.h),
                                (clsProvider.getClosedJobList[jobindex]
                                                ['user_location'] ==
                                            null ||
                                        clsProvider
                                            .getClosedJobList[jobindex]
                                                ['user_location']
                                            .isEmpty)
                                    ? GlobalText(
                                        text: '',
                                        fontSize: 7.sp,
                                        color: Colors.grey,
                                        fontWeight: FontWeight.w500,
                                      )
                                    : Row(
                                        children: [
                                          Image.asset(
                                            ImageConstants.location,
                                            width: 3.w,
                                          ),
                                          SizedBox(width: 1.w),
                                          GlobalText(
                                            text: clsProvider.getClosedJobList[
                                                        jobindex]
                                                    ['user_location'] ??
                                                '',
                                            fontSize: 7.sp,
                                            color: Colors.grey,
                                            fontWeight: FontWeight.w500,
                                          ),
                                        ],
                                      ),
                                SizedBox(height: 0.5.h),
                                Row(
                                  children: [
                                    GlobalText(
                                      text: 'Booked on ',
                                      fontSize: 7.sp,
                                      color: Colors.grey,
                                      fontWeight: FontWeight.w500,
                                    ),
                                    GlobalText(
                                      text:
                                          clsProvider.getClosedJobList[jobindex]
                                                  ['hired_at'] ??
                                              '',
                                      fontSize: 7.sp,
                                      fontWeight: FontWeight.w500,
                                    ),
                                  ],
                                ),
                              ],
                            ),
                          ),

                          // Actions
                          Column(
                            crossAxisAlignment: CrossAxisAlignment.end,
                            children: [
                              // IconButton(
                              //   icon: Icon(Icons.more_vert,
                              //       color: Colors.black, size: 5.w),
                              //   onPressed: () {
                              //     // Show options
                              //   },
                              // ),
                              SizedBox(height: 0.5.h),
                              Container(
                                padding: EdgeInsets.symmetric(
                                    horizontal: 3.w, vertical: 0.8.h),
                                decoration: BoxDecoration(
                                  // If isActiveTab is true, use the gradient; otherwise, use a grey color.

                                  color: Colors.grey,
                                  borderRadius: BorderRadius.circular(2.w),
                                ),
                                child: GlobalText(
                                  text: 'Closed',
                                  fontSize: 8.sp,
                                  color: Colors.white,
                                  fontWeight: FontWeight.w500,
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              );
            });
      },
    );
  }
}
