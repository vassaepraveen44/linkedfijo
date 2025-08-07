import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'package:sizer/sizer.dart';
import '../../components/cards/categories_card.dart';
import '../../components/text/text_widget.dart';
import '../../constants/image_constants.dart';
import '../../constants/theme_constants.dart';
import '../../providers/find_job_catgories_provider.dart';
import '../../providers/quick_services_categories_provider.dart';
import '../../providers/service_list_provider.dart';
import '../../utils/helpers/twl.dart';
import '../QuickServiceSearchScreen/Providers/quick_service_filter_provider.dart';
import '../ServicesScreen/components/quick_services_shimmer_card.dart';
import '../ServicesScreen/full_services.dart';
import '../ServicesScreen/quick_services_list.dart';
import '../ServicesScreen/quick_services_list_card.dart';
import 'components/find_job_search_screen_body.dart';

class FindJobSearchScreen extends StatefulWidget {
  @override
  State<FindJobSearchScreen> createState() => _FindJobSearchScreenState();
}

class _FindJobSearchScreenState extends State<FindJobSearchScreen> {
  // Initialize ScrollController here instead of making it late
  final ScrollController _scrollController = ScrollController();

  @override
  void initState() {
    super.initState();
    // Add listener in initState
    _scrollController.addListener(_onScroll);

    WidgetsBinding.instance.addPostFrameCallback((_) async {
      context.read<QuickServicesCategoriesProvider>().serviceCategoryList = [];
      // Clear text and search filter
      Future.delayed(Duration.zero, () {
        final provider = Provider.of<QuickServicesCategoriesProvider>(context,
            listen: false);
        provider.searchFeildController.clear();
        provider.setTitle("");
      });
      await context
          .read<QuickServicesCategoriesProvider>()
          .getAllServiceCategories();
      // await context.read<FindJobCatgoriesProvider>().fetchCategories(
      //       context: context,
      //       loadMore: false,
      //     );
      await context.read<ServiceListProvider>().HomeSearch();
    });
  }

  void _onScroll() {
    final provider = context.read<FindJobCatgoriesProvider>();
    if (!_scrollController.hasClients ||
        provider.isLoadingMore ||
        !provider.hasMore) return;

    final threshold = 100.0; // pixels from bottom
    final maxScroll = _scrollController.position.maxScrollExtent;
    final current = _scrollController.position.pixels;
    if (maxScroll - current <= threshold) {
      provider.fetchCategories(
        context: context,
        loadMore: true,
      );
    }
  }

  @override
  void dispose() {
    _scrollController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        FocusScope.of(context).unfocus();
      },
      child: Scaffold(
        backgroundColor: ThemeConstants.whiteBackgroundCLR,
        appBar: AppBar(
          automaticallyImplyLeading: false,
          backgroundColor: Colors.white,
          surfaceTintColor: Colors.white,
          title: GlobalText(
            text: 'Find Search',
            fontSize: 13.sp,
            fontWeight: FontWeight.w600,
            color: Colors.black,
          ),
          leading: InkWell(
            onTap: () {
              Twl.navigateBack();
            },
            child: Padding(
              padding: EdgeInsets.all(1.9.h),
              child: Image.asset(
                ImageConstants.backarrow,
                color: ThemeConstants.blackColor,
              ),
            ),
          ),
        ),
        body: ListView(
          shrinkWrap: true,
          padding: EdgeInsets.symmetric(horizontal: 3.5.w, vertical: 2.6.h),
          physics: const AlwaysScrollableScrollPhysics(),
          children: [
            Consumer<QuickServicesCategoriesProvider>(
              builder: (BuildContext context, value, Widget? child) {
                return TextFormField(
                  controller: value
                      .searchFeildController, // Replace with your actual controller
                  autofocus: false,
                  readOnly: false, // or true if needed
                  onTap: () {},

                  onChanged: (item) {
                    // Handle changes
                    if (item.isEmpty) {
                      value.setTitle(""); // Clear search
                    } else if (item.length >= 2) {
                      value.setTitle(item); // Search when 2 or more characters
                    }
                  },
                  onFieldSubmitted: (value) {
                    // Handle submission
                  },
                  validator: (value) {
                    // Your validation logic
                    return null;
                  },
                  autovalidateMode: AutovalidateMode.onUserInteraction,
                  style: GoogleFonts.inter(
                    fontSize: 16.0,
                    color: Colors.black87,
                  ),
                  decoration: InputDecoration(
                    contentPadding: const EdgeInsets.symmetric(
                      horizontal: 16.0,
                      vertical: 12.0,
                    ),
                    hintText: 'Search Services..',
                    hintStyle: GoogleFonts.inter(
                      fontSize: 10.sp,
                      fontWeight: FontWeight.w600,
                      color: Colors.grey,
                    ),
                    filled: true,
                    fillColor: Colors.white,
                    prefixIcon: Icon(
                      Icons.search,
                      color: Colors.grey,
                    ),
                    enabledBorder: OutlineInputBorder(
                      borderSide: BorderSide(color: Color(0xFFE0E0E0)),
                      borderRadius: BorderRadius.circular(16.0),
                    ),
                    focusedBorder: OutlineInputBorder(
                      borderSide:
                          BorderSide(color: Color(0xFFE0E0E0), width: 1.5),
                      borderRadius: BorderRadius.circular(16.0),
                    ),
                    errorBorder: OutlineInputBorder(
                      borderSide: BorderSide(color: Colors.red),
                      borderRadius: BorderRadius.circular(16.0),
                    ),
                    focusedErrorBorder: OutlineInputBorder(
                      borderSide: BorderSide(color: Colors.red, width: 1.5),
                      borderRadius: BorderRadius.circular(16.0),
                    ),
                  ),
                );
              },
            ),
            SizedBox(height: 2.h),

            //quick service categories
            Consumer<QuickServicesCategoriesProvider>(
              builder: (ctx, provider, _) {
                if (provider.getLoading) {
                  return const QuickServicesShimmerCard();
                }
                final list = provider.getServiceCategoryList ?? "";
                if (list.isEmpty) {
                  return const Center(child: Text('No categories available.'));
                }
                return GridView.builder(
                  shrinkWrap: true,
                  padding: EdgeInsets.only(bottom: 20.h, left: 3.w, right: 3.w),
                  itemCount: list.length,
                  physics: NeverScrollableScrollPhysics(),
                  gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: 2,
                    crossAxisSpacing: 2.w,
                    mainAxisSpacing: 2.w,
                    childAspectRatio: 1.6,
                  ),
                  itemBuilder: (_, i) {
                    final cat = list[i];
                    return GestureDetector(
                      onTap: () {
                        context.read<ServiceListProvider>().setServiceIdFun =
                            cat['id'].toString();
                        context.read<FilterProvider>().skillIdFun =
                            cat['id'].toString();

                        Twl.navigateToScreenAnimated(
                          const ServiceListScreen(),
                          context: context,
                        );
                      },
                      child: QuickServicesListCard(
                        imageUrl: cat['icon'] ?? '',
                        title: cat['name'] ?? '',
                        rating: '4.2',
                        providers: '${cat['providerCount'] ?? 0} Providers',
                      ),
                    );
                  },
                );
              },
            ),

            SizedBox(
              height: 2.5.h,
            ),
            //categories
            // Consumer<FindJobCatgoriesProvider>(
            //   builder: (ctx, provider, _) {
            //     if (provider.isLoading) {
            //       return const Center(child: CircularProgressIndicator());
            //     }
            //     final list = provider.getFindJobCategoryList;
            //     if (list.isEmpty) {
            //       return const Center(child: Text('No categories available.'));
            //     }
            //     return SizedBox(
            //       height: 400,
            //       child: GridView.builder(
            //         physics: NeverScrollableScrollPhysics(),
            //         controller: _scrollController,
            //         itemCount: list.length + (provider.hasMore ? 1 : 0),
            //         gridDelegate:
            //             const SliverGridDelegateWithFixedCrossAxisCount(
            //                 childAspectRatio: 1.2, crossAxisCount: 2),
            //         itemBuilder: (context, index) {
            //           if (index >= list.length) {
            //             // Show loading indicator at the bottom
            //             return const Center(child: CircularProgressIndicator());
            //           }
            //           final findjobcat = list[index];
            //           return CategoryExploreCard(
            //             avatarLeft: 2.5.w,
            //             avatarTop: 1.h,
            //             imageUrl: findjobcat['icon'] ??
            //                 "https://images.pexels.com/photos/31832305/pexels-photo-31832305/free-photo-of-construction-worker-carrying-blue-cable-in-wellington.jpeg?auto=compress&cs=tinysrgb&w=1260&h=750&dpr=1",
            //             title: findjobcat['name'] ?? '',
            //             jobsCount:
            //                 findjobcat['jobsCount'].toString() == "null" ||
            //                         findjobcat['jobsCount'].toString() == ''
            //                     ? ""
            //                     : findjobcat['jobsCount'].toString(),
            //             rating: findjobcat['rating'].toString(),
            //           );
            //         },
            //       ),
            //     );
            //   },
            // )
          ],
        ),
      ),
    );
  }
}
