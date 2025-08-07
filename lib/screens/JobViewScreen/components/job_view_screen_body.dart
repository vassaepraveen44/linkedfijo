import 'dart:math';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'package:sizer/sizer.dart';
import '../../../components/text/text_widget.dart';
import '../../../constants/image_constants.dart';
import '../../../constants/theme_constants.dart';
import '../../../providers/home_job_listings_provider.dart';
import 'company_details_tab.dart';
import 'job_details_tab.dart';
import 'job_portal_card.dart';
import 'package:timeago/timeago.dart' as timeago;

class JobViewScreenBody extends StatefulWidget {
  const JobViewScreenBody({Key? key}) : super(key: key);

  @override
  _JobViewScreenBodyState createState() => _JobViewScreenBodyState();
}

class _JobViewScreenBodyState extends State<JobViewScreenBody>
    with SingleTickerProviderStateMixin {
  final ScrollController _outerController = ScrollController();
  final ScrollController _innerJobDetailsController = ScrollController();
  late TabController _tabController;
  bool _handlingSwipe = false;

  bool wishList = false;

  @override
  void initState() {
    super.initState();

    // Initialize TabController
    _tabController = TabController(length: 2, vsync: this);

    // Intercept both taps and horizontal swipes toward Company Details (index 1)
    _tabController.addListener(() {
      // User attempted to switch to index 1
      if (_tabController.index == 1 && !_handlingSwipe) {
        _handlingSwipe = true;

        // Jump back instantly to Job Details
        _tabController.index = 0;

        // After frame, scroll both outer & inner to bottom if attached
        WidgetsBinding.instance.addPostFrameCallback((_) async {
          if (_outerController.hasClients) {
            _outerController.animateTo(
              _outerController.position.maxScrollExtent,
              duration: const Duration(milliseconds: 300),
              curve: Curves.easeOut,
            );
          }
          if (_innerJobDetailsController.hasClients) {
            _innerJobDetailsController.animateTo(
              _innerJobDetailsController.position.maxScrollExtent,
              duration: const Duration(milliseconds: 300),
              curve: Curves.easeOut,
            );
          }

//apis call
        });
      }
      // Reset flag once we're back at index 0
      else if (_tabController.index == 0 && _handlingSwipe) {
        _handlingSwipe = false;
      }
    });
  }

  @override
  void dispose() {
    _outerController.dispose();
    _innerJobDetailsController.dispose();
    _tabController.dispose();
    super.dispose();
  }

// Convert your string to DateTime and use timeago
  String getTimeAgo(String? dateStr) {
    if (dateStr == null || dateStr.isEmpty) return 'N/A';
    try {
      final dateTime = DateTime.parse(dateStr);
      return timeago.format(dateTime);
    } catch (e) {
      return 'N/A';
    }
  }

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 2,
      child: Consumer<HomeJobListingsProvider>(
        builder: (BuildContext context, detailsProv, Widget? child) {
          return NestedScrollView(
            controller: _outerController,
            headerSliverBuilder: (context, innerScrolled) => [
              // … your existing slivers for logo/title, time/applicants, spacing, card …
              SliverToBoxAdapter(
                child: Padding(
                  padding: EdgeInsets.symmetric(horizontal: 4.w, vertical: 2.h),
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      ClipRRect(
                        borderRadius: BorderRadius.circular(2.h),
                        child: CachedNetworkImage(
                          imageUrl:
                              detailsProv.getViewJobDetails['employer_details']
                                      ['logo'] ??
                                  '',
                          height: 8.h,
                          fit: BoxFit.cover,
                          placeholder: (context, url) => Center(
                            child: CircularProgressIndicator(strokeWidth: 2),
                          ),
                          errorWidget: (context, url, error) =>
                              Icon(Icons.broken_image, size: 8.h),
                        ),
                      ),
                      SizedBox(width: 3.w),
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          GlobalText(
                            text: detailsProv.getViewJobDetails['job_title'] ??
                                '',
                            style: GoogleFonts.inter(
                              color: ThemeConstants.backgroundColorDark,
                              fontWeight: FontWeight.w600,
                              fontSize: 14.sp,
                            ),
                          ),
                          GlobalText(
                            text: detailsProv
                                        .getViewJobDetails['employer_details']
                                    ['company_name'] ??
                                '',
                            fontWeight: FontWeight.w400,
                            fontSize: 10.sp,
                          ),
                        ],
                      ),
                      const Spacer(),
                      Column(
                        children: [
                          GestureDetector(
                            onTap: () => setState(() => wishList = !wishList),
                            child: wishList
                                ? ShaderMask(
                                    shaderCallback: (Rect bounds) {
                                      return ThemeConstants.kAppGradient
                                          .createShader(bounds);
                                    },
                                    child: Icon(
                                      Icons.bookmark,
                                      size: 3.h,
                                      color: Colors.white,
                                    ),
                                  )
                                : Image.asset(
                                    ImageConstants.wishlist,
                                    height: 3.h,
                                  ),
                          ),
                          SizedBox(
                            height: 2.h,
                          ),
                          Image.asset(
                            ImageConstants.share,
                            height: 2.h,
                            color: ThemeConstants.greytext,
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ),
              SliverToBoxAdapter(
                child: Padding(
                  padding: EdgeInsets.symmetric(horizontal: 3.w),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      GlobalText(
                        text: getTimeAgo(
                            detailsProv.getViewJobDetails['created_on'] ?? ''),
                        fontWeight: FontWeight.w500,
                        fontSize: 9.2.sp,
                      ),
                      GlobalText(
                        text:
                            '${detailsProv.getViewJobDetails['total_applicants'] ?? "0"} applicants',
                        style: GoogleFonts.inter(
                          color: ThemeConstants.greytext,
                          fontWeight: FontWeight.w500,
                          fontSize: 9.2.sp,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              SliverToBoxAdapter(child: SizedBox(height: 3.h)),
              SliverToBoxAdapter(
                child: Padding(
                  padding: EdgeInsets.symmetric(horizontal: 3.w),
                  child: const JobPortalCard(),
                ),
              ),
              SliverToBoxAdapter(child: SizedBox(height: 1.h)),
              SliverPersistentHeader(
                pinned: true,
                delegate: _SliverTabBarDelegate(
                  TabBar(
                    controller: _tabController,
                    onTap: (i) {
                      // Intercept taps explicitly
                      if (i == 1) {
                        _tabController.index = 0;
                        WidgetsBinding.instance.addPostFrameCallback((_) {
                          if (_outerController.hasClients) {
                            _outerController.animateTo(
                              _outerController.position.maxScrollExtent,
                              duration: const Duration(milliseconds: 300),
                              curve: Curves.easeOut,
                            );
                          }
                          if (_innerJobDetailsController.hasClients) {
                            _innerJobDetailsController.animateTo(
                              _innerJobDetailsController
                                  .position.maxScrollExtent,
                              duration: const Duration(milliseconds: 300),
                              curve: Curves.easeOut,
                            );
                          }
                        });
                      }
                    },
                    labelColor: ThemeConstants.blackColor,
                    unselectedLabelColor: ThemeConstants.greytext,
                    unselectedLabelStyle: TextStyle(
                      fontSize: 12.sp,
                      fontWeight: FontWeight.w600,
                    ),
                    indicatorColor: ThemeConstants.blackColor,
                    indicatorWeight: 2,
                    indicatorSize: TabBarIndicatorSize.label,
                    dividerColor: Colors.transparent,
                    tabs: [
                      Tab(
                        child: GlobalText(
                          text: 'Job Details',
                          fontSize: 12.sp,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                      Tab(
                        child: GlobalText(
                          text: 'Company Details',
                          fontSize: 12.sp,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ],
            body: GestureDetector(
              onHorizontalDragEnd: (details) {
                // Swipe toward Company Details
                if (details.primaryVelocity! < 0) {
                  if (_outerController.hasClients) {
                    _outerController.animateTo(
                      _outerController.position.maxScrollExtent,
                      duration: const Duration(milliseconds: 300),
                      curve: Curves.easeOut,
                    );
                  }
                  if (_innerJobDetailsController.hasClients) {
                    _innerJobDetailsController.animateTo(
                      _innerJobDetailsController.position.maxScrollExtent,
                      duration: const Duration(milliseconds: 300),
                      curve: Curves.easeOut,
                    );
                  }
                }
              },
              child: TabBarView(
                controller: _tabController,
                physics: const NeverScrollableScrollPhysics(),
                children: [
                  // Job Details (with pull-down/scroll-up preserved)
                  NotificationListener<ScrollNotification>(
                    onNotification: (notification) {
                      if (notification is OverscrollNotification &&
                          notification.overscroll < 0 &&
                          _innerJobDetailsController.offset <= 0) {
                        final delta = -notification.overscroll;
                        final newOffset = (_outerController.offset - delta)
                            .clamp(
                                0.0, _outerController.position.maxScrollExtent);
                        _outerController.jumpTo(newOffset);
                        return true;
                      }
                      if (notification is ScrollUpdateNotification &&
                          notification.scrollDelta! > 0 &&
                          _outerController.offset <
                              _outerController.position.maxScrollExtent) {
                        final delta = notification.scrollDelta!;
                        final newOffset = min(
                          _outerController.offset + delta,
                          _outerController.position.maxScrollExtent,
                        );
                        _outerController.jumpTo(newOffset);
                        return true;
                      }
                      return false;
                    },
                    child: SingleChildScrollView(
                      controller: _innerJobDetailsController,
                      padding:
                          EdgeInsets.symmetric(horizontal: 3.w, vertical: 2.h),
                      child: const JobDetailsTab(),
                    ),
                  ),

                  // Company Details: never actually shown
                  SingleChildScrollView(
                    padding:
                        EdgeInsets.symmetric(horizontal: 3.w, vertical: 2.h),
                    child: const CompanyDetailsTab(),
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}

class _SliverTabBarDelegate extends SliverPersistentHeaderDelegate {
  final TabBar _tabBar;
  _SliverTabBarDelegate(this._tabBar);

  @override
  double get minExtent => _tabBar.preferredSize.height;
  @override
  double get maxExtent => _tabBar.preferredSize.height;

  @override
  Widget build(
      BuildContext context, double shrinkOffset, bool overlapsContent) {
    return Container(color: Colors.white, child: _tabBar);
  }

  @override
  bool shouldRebuild(covariant _SliverTabBarDelegate oldDelegate) =>
      oldDelegate._tabBar != _tabBar;
}
