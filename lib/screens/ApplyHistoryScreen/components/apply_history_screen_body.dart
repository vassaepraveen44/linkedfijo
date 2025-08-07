import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'package:sizer/sizer.dart';

import '../../../constants/theme_constants.dart';
import '../../../providers/hire_history_provider.dart';
import '../../../utils/helpers/twl.dart';
import '../../DomesticJobCategoriesScreen/components/domestic_shimmer.dart';
import 'history_list_component.dart';
import 'rate_your_experience_screen.dart';

class ApplyHistoryScreenBody extends StatefulWidget {
  const ApplyHistoryScreenBody({super.key});

  @override
  State<ApplyHistoryScreenBody> createState() => _ApplyHistoryScreenBodyState();
}

class _ApplyHistoryScreenBodyState extends State<ApplyHistoryScreenBody> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) async {
      await context.read<HireHistoryProvider>().HiredHistory();
    });
  }

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: CustomScrollView(
        slivers: [
          SliverToBoxAdapter(
            child: Consumer<HireHistoryProvider>(
              builder: (BuildContext context, value, Widget? child) {
                return Padding(
                  padding:
                      EdgeInsets.symmetric(horizontal: 2.1.w, vertical: 3.1.h),
                  child: TextFormField(
                    decoration: InputDecoration(
                      hintText: "Search history Services....",
                      prefixIcon: Icon(
                        Icons.search,
                        size: 2.8.h,
                        color: ThemeConstants.blackColor,
                      ),
                      hintStyle: GoogleFonts.inter(
                        fontSize: 9.sp,
                        fontWeight: FontWeight.w400,
                        color: ThemeConstants.greytext,
                      ),
                      filled: true,
                      fillColor: ThemeConstants.whiteBackgroundCLR,
                      contentPadding: EdgeInsets.symmetric(
                          vertical: 12.0, horizontal: 16.0),
                      border: InputBorder.none,
                      enabledBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(5),
                        borderSide: BorderSide.none,
                      ),
                      focusedBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(5),
                        borderSide: BorderSide.none,
                      ),
                    ),
                    style: TextStyle(color: Colors.black),
                    onChanged: (item) {
                      if (item.isEmpty) {
                        value.setSearchTitle("");
                      } else if (item.length >= 2) {
                        value.setSearchTitle(item);
                      }
                    },
                  ),
                );
              },
            ),
          ),
          SliverToBoxAdapter(
            child: SizedBox(height: 2.1.h),
          ),
          Consumer<HireHistoryProvider>(
            builder: (BuildContext context, hireProvider, Widget? child) {
              if (hireProvider.getIsLoading) {
                return SliverList(
                  delegate: SliverChildBuilderDelegate(
                    (context, i) => Padding(
                      padding: EdgeInsets.symmetric(
                          horizontal: 2.1.w, vertical: 1.h),
                      child: ShimmerJobCard(
                        height: 12.h,
                        width: double.infinity,
                      ),
                    ),
                    childCount: 5,
                  ),
                );
              }

              if (hireProvider.getHiredHistoryList.isEmpty) {
                return SliverFillRemaining(
                  hasScrollBody: false,
                  child: Center(
                    child: Text(
                      "No history found",
                      style: TextStyle(
                        fontSize: 12.sp,
                        fontWeight: FontWeight.w500,
                        color: ThemeConstants.greytext,
                      ),
                    ),
                  ),
                );
              }

              return SliverList(
                delegate: SliverChildBuilderDelegate(
                  (context, i) {
                    var item = hireProvider.getHiredHistoryList[i];
                    return Padding(
                      padding: EdgeInsets.symmetric(
                          horizontal: 2.1.w, vertical: 1.h),
                      child: HistoryListComponent(
                        name: item['provider_name']?.toString() ?? 'John Doe',
                        location:
                            item['provider_location']?.toString() ?? 'Nampally',
                        profession: item['category_name']?.toString() ??
                            'category_name',
                        status: item['status']?.toString() ?? 'status',
                        dateTime: item['hired_at']?.toString() ?? 'hired_at',
                        onRehire: () => print("Rehire clicked"),
                        onChat: () => print("Chat clicked"),
                        onReview: () {
                          hireProvider.setProviderIdFun =
                              item['provider_id'].toString();
                          hireProvider.setServiceIdFun =
                              item['service_id'].toString();
                          Twl.navigateToScreenAnimated(
                            RateYourExperienceScreen(),
                            context: context,
                          );
                        },
                      ),
                    );
                  },
                  childCount: hireProvider.getHiredHistoryList.length,
                ),
              );
            },
          ),
        ],
      ),
    );
  }
}
