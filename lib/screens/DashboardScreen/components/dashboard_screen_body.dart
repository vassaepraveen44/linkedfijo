// lib/screens/dashboard/dashboard_body.dart
import 'dart:math';

import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_advanced_switch/flutter_advanced_switch.dart';
import 'package:flutter_starter_kit/components/loaders/shimmer_loading.dart';
import 'package:flutter_starter_kit/screens/DomesticJobCategoriesScreen/components/domestic_shimmer.dart';
import 'package:flutter_starter_kit/screens/FeedbackScreen/feed_back_screen.dart';
import 'package:flutter_starter_kit/screens/ServicesScreen/full_services.dart';
import 'package:flutter_switch/flutter_switch.dart';
import 'package:provider/provider.dart';
import 'package:sizer/sizer.dart';
import '../../../components/text/text_widget.dart';
import '../../../constants/image_constants.dart';
import '../../../constants/theme_constants.dart';
import '../../../providers/dashboard_active_provider.dart';
import '../../../utils/helpers/twl.dart';
import '../../EditQuickServiceDetailsScreen/edit_quick_screen_details_screen.dart';

/// your updated JobModel
///
class MainDashboard extends StatefulWidget {
  const MainDashboard({Key? key}) : super(key: key);

  @override
  State<MainDashboard> createState() => _MainDashboardState();
}

class _MainDashboardState extends State<MainDashboard>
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
      await context.read<DashboardActiveProvider>().Dashboard();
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
                        context.read<DashboardActiveProvider>().Dashboard();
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
                          text: 'Active',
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
                            .read<DashboardActiveProvider>()
                            .DashboardDeactive();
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
                          text: 'InActive',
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
                ActiveDashBoardScreen(),

                // Closed Jobs Tab
                DashBoardInactiveScreen()
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class ActiveDashBoardScreen extends StatefulWidget {
  const ActiveDashBoardScreen({super.key});

  @override
  State<ActiveDashBoardScreen> createState() => _ActiveDashBoardScreenState();
}

class _ActiveDashBoardScreenState extends State<ActiveDashBoardScreen> {
  // final _controller = ValueNotifier<bool>(false);
  List<ValueNotifier<bool>> _controllers = [];
  List<bool> isOnList = [];
  @override
  void initState() {
    super.initState();

    WidgetsBinding.instance.addPostFrameCallback((_) async {
      await context.read<DashboardActiveProvider>().Dashboard();
      isOnList = List.generate(
          context.read<DashboardActiveProvider>().getDashboardActiveList.length,
          (index) => false); // all collapsed initially
      setState(() {}); // Trigger rebuild after data fetch
    });
  }

  @override
  Widget build(BuildContext context) {
    // final providerStatusProvider =
    //     Provider.of<DashboardActiveProvider>(context);
    final dashboardList =
        context.watch<DashboardActiveProvider>().getDashboardActiveList;
    return isOnList.length != dashboardList.length
        ? const Center(child: SmallLoader()) // or SizedBox.shrink()
        : Padding(
            padding: EdgeInsets.symmetric(horizontal: 2.1.w),
            child: Column(
              children: [
                Consumer<DashboardActiveProvider>(
                  builder:
                      (BuildContext context, activeprovider, Widget? child) {
                    if (activeprovider.getloading) {
                      return ListView.builder(
                          itemCount: 5,
                          shrinkWrap: true,
                          itemBuilder: (_, i) {
                            return ShimmerJobCard(
                              height: 10.1.h,
                            );
                          });
                    }
                    return Expanded(
                      child: ListView.builder(
                          shrinkWrap: true,
                          itemCount: dashboardList.length,
                          physics: BouncingScrollPhysics(),
                          itemBuilder: (_, index1) {
                            final item = dashboardList[index1];

                            return Container(
                              margin: const EdgeInsets.only(bottom: 12),
                              padding: EdgeInsets.all(3.w),
                              decoration: BoxDecoration(
                                color: Colors.white,
                                borderRadius: BorderRadius.circular(10),
                                boxShadow: const [
                                  ThemeConstants.customBoxShadow,
                                  // BoxShadow(
                                  //   color: Colors.grey.withOpacity(0.1),
                                  //   blurRadius: 4,
                                  //   offset: const Offset(0, 2),
                                  // ),
                                ],
                              ),
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  // title + location + menu
                                  Row(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      Expanded(
                                        child: Column(
                                          crossAxisAlignment:
                                              CrossAxisAlignment.start,
                                          children: [
                                            GlobalText(
                                              text: item['category_name'] ?? '',
                                              fontSize: 11.sp,
                                              fontWeight: FontWeight.w600,
                                            ),
                                            SizedBox(height: 0.5.h),
                                            Row(
                                              children: [
                                                Image.asset(
                                                    ImageConstants.location,
                                                    width: 3.w),
                                                SizedBox(width: 1.w),
                                                GlobalText(
                                                  text: item['area'] ?? '',
                                                  fontSize: 7.sp,
                                                  color: Colors.grey,
                                                  fontWeight: FontWeight.w500,
                                                ),
                                              ],
                                            ),
                                          ],
                                        ),
                                      ),
                                      // PopupMenuButton<String>(
                                      //   padding: EdgeInsets.zero,
                                      //   icon: Icon(Icons.more_vert,
                                      //       size: 6.w, color: Colors.grey),
                                      //   onSelected: (value) {
                                      //     // …
                                      //   },
                                      //   itemBuilder: (_) => [
                                      //     // …
                                      //   ],
                                      // ),
                                      PopupMenuButton<String>(
                                        color: Colors.white,
                                        surfaceTintColor: Colors.white,
                                        padding: EdgeInsets.zero,
                                        icon: Icon(Icons.more_vert,
                                            size: 24, color: Colors.grey),
                                        onSelected: (value) {
                                          if (value == 'edit') {
                                            print(
                                                "id>>>${item['id'].toString()}");
// set the provider service ID based on current item
                                            activeprovider.setEditDetailsId =
                                                item['id'].toString();

                                            // Navigate to Edit screen
                                            Twl.navigateToScreenAnimated(
                                                EditQuickServiceDetailsScreen(),
                                                context: context);
                                          } else if (value == 'delete') {
                                            // Handle delete logic
                                          }
                                        },
                                        itemBuilder: (BuildContext context) => [
                                          PopupMenuItem<String>(
                                            value: 'edit',
                                            child: Text('Edit'),
                                          ),
                                          PopupMenuItem<String>(
                                            value: 'inactive',
                                            child: Text('Inactive'),
                                          ),
                                        ],
                                      ),
                                    ],
                                  ),

                                  SizedBox(height: 1.h),

                                  // avatar + service + switch
                                  Row(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      ClipRRect(
                                        borderRadius:
                                            BorderRadius.circular(100),
                                        child: CachedNetworkImage(
                                          imageUrl: item['profile_image'] ?? '',
                                          width: 12.w,
                                          height: 12.w,
                                          fit: BoxFit.cover,
                                          placeholder: (context, url) =>
                                              Container(
                                            width: 12.w,
                                            height: 12.w,
                                            alignment: Alignment.center,
                                            decoration: BoxDecoration(
                                              color: Colors.grey[200],
                                              shape: BoxShape.circle,
                                            ),
                                            child: SizedBox(
                                              width: 4.w,
                                              height: 4.w,
                                              child: CircularProgressIndicator(
                                                  strokeWidth: 2),
                                            ),
                                          ),
                                          errorWidget: (context, url, error) =>
                                              Container(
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
                                      Expanded(
                                        child: Column(
                                          crossAxisAlignment:
                                              CrossAxisAlignment.start,
                                          children: [
                                            GlobalText(
                                              text: item['category_name'] ?? '',
                                              fontSize: 12.sp,
                                              fontWeight: FontWeight.w500,
                                            ),
                                            SizedBox(
                                              height: 0.1.h,
                                            ),
                                          ],
                                        ),
                                      ),
                                      SizedBox(
                                        width: 2.1.w,
                                      ),

                                      // Builder(builder: (context) {
                                      //   return FlutterSwitch(
                                      //     width: 70.0,
                                      //     height: 35.0,
                                      //     valueFontSize: 14.0,
                                      //     toggleSize: 30.0,
                                      //     value: isOn,
                                      //     activeColor: Colors.green,
                                      //     inactiveColor: Colors.grey,
                                      //     activeText: "ON",
                                      //     inactiveText: "OFF",
                                      //     showOnOff: true,
                                      //     onToggle: (val) async {
                                      //       // Set provider service ID based on current item
                                      //       // Set current provider_service_id for the API
                                      //       activeprovider.setProviderFun =
                                      //           item['id'].toString();

                                      //       // Call the API
                                      //       final result = await activeprovider
                                      //           .ToggleProviderStatus();

                                      //       if (result) {
                                      //         // Toggle only this item's is_active status
                                      //         activeprovider
                                      //                 .getDashboardActiveList[index1]
                                      //             ['is_active'] = val ? 1 : 0;

                                      //         // Notify listeners or rebuild UI
                                      //         activeprovider
                                      //             .notifyListeners(); // If you're using ChangeNotifier
                                      //       }
                                      //     },
                                      //   );
                                      // }),
                                      FlutterSwitch(
                                        width: 70.0,
                                        height: 35.0,
                                        valueFontSize: 14.0,
                                        toggleSize: 30.0,
                                        value: item['is_toggled_on'] ==
                                            1, // bind to item's status
                                        activeColor: Colors.green,
                                        inactiveColor: Colors.grey,
                                        activeText: "ON",
                                        inactiveText: "OFF",
                                        showOnOff: true,
                                        onToggle: (val) async {
                                          activeprovider.setProviderFun =
                                              item['id'].toString();

                                          final result = await activeprovider
                                              .ToggleProviderStatus();

                                          if (result) {
                                            // Update the list item only
                                            item['is_toggled_on'] = val ? 1 : 0;
                                            activeprovider.notifyListeners();
                                          } else {
                                            // Show error message or revert if needed
                                            Twl.showErrorSnackbar(
                                              "Failed to update status",
                                            );
                                          }
                                        },
                                      ),
                                    ],
                                  ),

                                  // SizedBox(height: 1.h),
// timeslots show
                                  GestureDetector(
                                    onTap: () {
                                      setState(() {
                                        isOnList[index1] = !isOnList[index1];
                                      });
                                    },
                                    child: Center(
                                      child: Row(
                                        mainAxisAlignment:
                                            MainAxisAlignment.center,
                                        children: [
                                          GlobalText(
                                            text: ' Day and Time Slots',
                                            color: Colors.black,
                                            fontSize: 9.sp,
                                            fontWeight: FontWeight.w500,
                                          ),
                                          SizedBox(
                                            width: 0.2.w,
                                          ),
                                          isOnList[index1]
                                              ? Icon(
                                                  Icons.arrow_drop_down_rounded,
                                                  size: 4.h,
                                                  color: Colors.black,
                                                )
                                              : Icon(
                                                  Icons.arrow_drop_up_sharp,
                                                  size: 4.h,
                                                  color: Colors.black,
                                                )
                                        ],
                                      ),
                                    ),
                                  ),
                                  isOnList[index1]
                                      ? Container(
                                          decoration: BoxDecoration(
                                            color: Colors.grey[200],
                                            borderRadius:
                                                BorderRadius.circular(10),
                                          ),
                                          child: ListView.builder(
                                              shrinkWrap: true,
                                              itemCount: activeprovider
                                                  .getDashboardActiveList[
                                                      index1]
                                                      ['availability_slots']
                                                  .length,
                                              itemBuilder: (_, i) {
                                                return Padding(
                                                  padding: EdgeInsets.only(
                                                      top: 1.1.h,
                                                      left: 2.1.w,
                                                      right: 2.1.w,
                                                      bottom: 1.1.h),
                                                  child: Column(
                                                    crossAxisAlignment:
                                                        CrossAxisAlignment
                                                            .start,
                                                    children: [
                                                      Row(
                                                        mainAxisAlignment:
                                                            MainAxisAlignment
                                                                .spaceBetween,
                                                        children: [
                                                          GlobalText(
                                                            text:
                                                                "Day : ${activeprovider.getDashboardActiveList[index1]['availability_slots'][i]['day'].toString() ?? ''}",
                                                            fontSize: 7.sp,
                                                            fontWeight:
                                                                FontWeight.w500,
                                                          ),
                                                          GlobalText(
                                                            text:
                                                                "slot : ${activeprovider.getDashboardActiveList[index1]['availability_slots'][i]['time_slot'].toString() ?? ''}",
                                                            fontSize: 7.sp,
                                                            fontWeight:
                                                                FontWeight.w500,
                                                          ),
                                                        ],
                                                      ),
                                                    ],
                                                  ),
                                                );
                                              }),
                                        )
                                      : SizedBox.shrink(),

                                  SizedBox(
                                    height: 1.h,
                                  ),
                                  // posted date
                                  GlobalText(
                                    text:
                                        'Posted On: ${activeprovider.dashBoardActiveList[index1]['created_on'] ?? ''} ',
                                    fontSize: 7.sp,
                                    color: Colors.grey,
                                    fontWeight: FontWeight.w400,
                                  ),
                                ],
                              ),
                            );
                          }),
                    );
                  },
                )
              ],
            ),
          );
  }
}

class DashBoardInactiveScreen extends StatefulWidget {
  const DashBoardInactiveScreen({super.key});

  @override
  State<DashBoardInactiveScreen> createState() =>
      _DashBoardInactiveScreenState();
}

class _DashBoardInactiveScreenState extends State<DashBoardInactiveScreen> {
  final _controller = ValueNotifier<bool>(false);
  List<bool> isBelowList = [];

  @override
  void initState() {
    super.initState();

    _controller.addListener(() {
      bool isOn = _controller.value;
      print("Toggle is now: $isOn");
      // You can perform actions here based on toggle value
    });

    WidgetsBinding.instance.addPostFrameCallback((_) async {
      await context.read<DashboardActiveProvider>().DashboardDeactive();
      isBelowList = List.generate(
          context
              .read<DashboardActiveProvider>()
              .getDashboarddeActiveList
              .length,
          (index) => false); // all collapsed initially
    });
  }

  @override
  Widget build(BuildContext context) {
    final dashboardInactiveList =
        context.watch<DashboardActiveProvider>().getDashboarddeActiveList;
    return isBelowList.length != dashboardInactiveList.length
        ? const Center(child: SmallLoader()) // or SizedBox.shrink()
        : Padding(
            padding: EdgeInsets.symmetric(horizontal: 2.1.w),
            child: Column(
              children: [
                Consumer<DashboardActiveProvider>(
                  builder:
                      (BuildContext context, deActivevalue, Widget? child) {
                    if (deActivevalue.getloading) {
                      return ListView.builder(
                          itemCount: 5,
                          shrinkWrap: true,
                          itemBuilder: (_, i) {
                            return ShimmerJobCard(
                              height: 10.1.h,
                            );
                          });
                    }

                    if (deActivevalue.getDashboarddeActiveList.isEmpty) {
                      return Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          SizedBox(
                            height: 15.h,
                          ),
                          Center(child: GlobalText(text: "NO DATA FOUND"))
                        ],
                      );
                    }

                    return Expanded(
                      child: ListView.builder(
                          shrinkWrap: true,
                          itemCount:
                              deActivevalue.getDashboarddeActiveList.length,
                          physics: BouncingScrollPhysics(),
                          itemBuilder: (_, index2) {
                            final item =
                                deActivevalue.getDashboardActiveList[index2];
                            return Container(
                              margin: const EdgeInsets.only(bottom: 12),
                              padding: EdgeInsets.all(3.w),
                              decoration: BoxDecoration(
                                color: Colors.white,
                                borderRadius: BorderRadius.circular(10),
                                boxShadow: const [
                                  ThemeConstants.customBoxShadow,
                                  // BoxShadow(
                                  //   color: Colors.grey.withOpacity(0.1),
                                  //   blurRadius: 4,
                                  //   offset: const Offset(0, 2),
                                  // ),
                                ],
                              ),
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  // title + location + menu
                                  Row(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      Expanded(
                                        child: Column(
                                          crossAxisAlignment:
                                              CrossAxisAlignment.start,
                                          children: [
                                            GlobalText(
                                              text: deActivevalue
                                                          .getDashboarddeActiveList[
                                                      index2]['category_name'] ??
                                                  '',
                                              fontSize: 11.sp,
                                              fontWeight: FontWeight.w600,
                                            ),
                                            SizedBox(height: 0.5.h),
                                            Row(
                                              children: [
                                                Image.asset(
                                                    ImageConstants.location,
                                                    width: 3.w),
                                                SizedBox(width: 1.w),
                                                GlobalText(
                                                  text: deActivevalue
                                                              .getDashboarddeActiveList[
                                                          index2]['area'] ??
                                                      '',
                                                  fontSize: 7.sp,
                                                  color: Colors.grey,
                                                  fontWeight: FontWeight.w500,
                                                ),
                                              ],
                                            ),
                                          ],
                                        ),
                                      ),
                                      // PopupMenuButton<String>(
                                      //   padding: EdgeInsets.zero,
                                      //   icon: Icon(Icons.more_vert,
                                      //       size: 6.w, color: Colors.grey),
                                      //   onSelected: (value) {
                                      //     // …
                                      //   },
                                      //   itemBuilder: (_) => [
                                      //     // …
                                      //   ],
                                      // ),
                                      PopupMenuButton<String>(
                                        color: Colors.white,
                                        surfaceTintColor: Colors.white,
                                        padding: EdgeInsets.zero,
                                        icon: Icon(Icons.more_vert,
                                            size: 24, color: Colors.grey),
                                        onSelected: (value) {
                                          if (value == 'edit') {
                                            print(
                                                "id>>>${deActivevalue.getDashboardActiveList[index2]['id'].toString()}");
// set the provider service ID based on current item
                                            deActivevalue.setEditDetailsId =
                                                deActivevalue
                                                    .getDashboardActiveList[
                                                        index2]['id']
                                                    .toString();

                                            // Navigate to Edit screen
                                            Twl.navigateToScreenAnimated(
                                                EditQuickServiceDetailsScreen(),
                                                context: context);
                                          } else if (value == 'delete') {
                                            // Handle delete logic
                                          }
                                        },
                                        itemBuilder: (BuildContext context) => [
                                          PopupMenuItem<String>(
                                            value: 'edit',
                                            child: Text('Edit'),
                                          ),
                                          // PopupMenuItem<String>(
                                          //   value: '',
                                          //   child: Text(''),
                                          // ),
                                        ],
                                      ),
                                    ],
                                  ),

                                  SizedBox(height: 1.h),

                                  // avatar + service + switch
                                  Row(
                                    children: [
                                      ClipRRect(
                                        borderRadius:
                                            BorderRadius.circular(100),
                                        child: CachedNetworkImage(
                                          imageUrl: deActivevalue
                                                      .getDashboarddeActiveList[
                                                  index2]['profile_image'] ??
                                              '',
                                          width: 12.w,
                                          height: 12.w,
                                          fit: BoxFit.cover,
                                          placeholder: (context, url) =>
                                              Container(
                                            width: 12.w,
                                            height: 12.w,
                                            alignment: Alignment.center,
                                            decoration: BoxDecoration(
                                              color: Colors.grey[200],
                                              shape: BoxShape.circle,
                                            ),
                                            child: SizedBox(
                                              width: 4.w,
                                              height: 4.w,
                                              child: CircularProgressIndicator(
                                                  strokeWidth: 2),
                                            ),
                                          ),
                                          errorWidget: (context, url, error) =>
                                              Container(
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
                                      Expanded(
                                        child: GlobalText(
                                          text: deActivevalue
                                                      .getDashboarddeActiveList[
                                                  index2]['category_name'] ??
                                              '',
                                          fontSize: 12.sp,
                                          fontWeight: FontWeight.w500,
                                        ),
                                      ),
                                      // AdvancedSwitch(
                                      //   controller: _controller,
                                      //   activeColor: Colors.green,
                                      //   inactiveColor: Colors.red,
                                      //   activeChild: GlobalText(
                                      //     text: "ON",
                                      //     fontSize: 6.sp,
                                      //     color: Colors.white,
                                      //   ),
                                      //   inactiveChild: GlobalText(
                                      //     text: "OFF",
                                      //     fontSize: 6.sp,
                                      //     color: Colors.white,
                                      //   ),
                                      //   borderRadius: const BorderRadius.all(
                                      //       Radius.circular(15)),
                                      //   width: 12.w,
                                      //   height: 2.5.h,
                                      //   enabled: true,
                                      // ),
                                      FlutterSwitch(
                                        width: 70.0,
                                        height: 35.0,
                                        valueFontSize: 14.0,
                                        toggleSize: 30.0,
                                        value: item['is_toggled_on'] ==
                                            1, // bind to item's status
                                        activeColor: Colors.green,
                                        inactiveColor: Colors.grey,
                                        activeText: "ON",
                                        inactiveText: "OFF",
                                        showOnOff: true,
                                        onToggle: (val) async {
                                          deActivevalue.setProviderFun =
                                              item['id'].toString();

                                          final result = await deActivevalue
                                              .ToggleProviderStatus();

                                          if (result) {
                                            // Update the list item only
                                            item['is_toggled_on'] = val ? 1 : 0;
                                            deActivevalue.notifyListeners();
                                          } else {
                                            // Show error message or revert if needed
                                            Twl.showErrorSnackbar(
                                              "Failed to update status",
                                            );
                                          }
                                        },
                                      ),
                                    ],
                                  ),

                                  SizedBox(height: 1.h),
                                  GestureDetector(
                                    onTap: () {
                                      setState(() {
                                        isBelowList[index2] =
                                            !isBelowList[index2];
                                      });
                                    },
                                    child: Center(
                                      child: Row(
                                        mainAxisAlignment:
                                            MainAxisAlignment.center,
                                        children: [
                                          GlobalText(
                                            text: ' Day and Time Slots',
                                            color: Colors.black,
                                            fontSize: 9.sp,
                                            fontWeight: FontWeight.w500,
                                          ),
                                          SizedBox(
                                            width: 0.2.w,
                                          ),
                                          isBelowList[index2]
                                              ? Icon(
                                                  Icons.arrow_drop_down_rounded,
                                                  size: 4.h,
                                                  color: Colors.black,
                                                )
                                              : Icon(
                                                  Icons.arrow_drop_up_sharp,
                                                  size: 4.h,
                                                  color: Colors.black,
                                                )
                                        ],
                                      ),
                                    ),
                                  ),
                                  isBelowList[index2]
                                      ? Container(
                                          decoration: BoxDecoration(
                                            color: Colors.grey[200],
                                            borderRadius:
                                                BorderRadius.circular(10),
                                          ),
                                          child: ListView.builder(
                                              shrinkWrap: true,
                                              itemCount: deActivevalue
                                                  .getDashboardActiveList[
                                                      index2]
                                                      ['availability_slots']
                                                  .length,
                                              itemBuilder: (_, i) {
                                                return Padding(
                                                  padding: EdgeInsets.only(
                                                      top: 1.1.h,
                                                      left: 2.1.w,
                                                      right: 2.1.w,
                                                      bottom: 1.1.h),
                                                  child: Column(
                                                    crossAxisAlignment:
                                                        CrossAxisAlignment
                                                            .start,
                                                    children: [
                                                      Row(
                                                        mainAxisAlignment:
                                                            MainAxisAlignment
                                                                .spaceBetween,
                                                        children: [
                                                          GlobalText(
                                                            text:
                                                                "Day : ${deActivevalue.getDashboardActiveList[index2]['availability_slots'][i]['day'].toString() ?? ''}",
                                                            fontSize: 7.sp,
                                                            fontWeight:
                                                                FontWeight.w500,
                                                          ),
                                                          GlobalText(
                                                            text:
                                                                "slot : ${deActivevalue.getDashboardActiveList[index2]['availability_slots'][i]['time_slot'].toString() ?? ''}",
                                                            fontSize: 7.sp,
                                                            fontWeight:
                                                                FontWeight.w500,
                                                          ),
                                                        ],
                                                      ),
                                                    ],
                                                  ),
                                                );
                                              }),
                                        )
                                      : SizedBox.shrink(),
                                  // posted date
                                  GlobalText(
                                    text:
                                        'Posted On: ${deActivevalue.getDashboarddeActiveList[index2]['created_on'] ?? ''} ',
                                    fontSize: 7.sp,
                                    color: Colors.grey,
                                    fontWeight: FontWeight.w400,
                                  ),
                                ],
                              ),
                            );
                          }),
                    );
                  },
                )
              ],
            ),
          );
  }
}
