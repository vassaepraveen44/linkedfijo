import 'package:flutter/material.dart';
import 'package:flutter_starter_kit/components/no_internet_widget.dart';
import 'package:flutter_starter_kit/components/text/text_widget.dart';
import 'package:flutter_starter_kit/providers/find_job_catgories_provider.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'package:sizer/sizer.dart';
import '../../../components/cards/categories_card.dart';
import '../../../constants/image_constants.dart';
import '../../../constants/theme_constants.dart';
import '../../../utils/helpers/twl.dart';
import '../../JobCategoriesViewScreen/JobCategories_view_screen.dart';
import '../../QuickServicesHomeScreen/components/appbar.dart';

class JobCatergoriesScreenBody extends StatefulWidget {
  const JobCatergoriesScreenBody({super.key});

  @override
  State<JobCatergoriesScreenBody> createState() =>
      _JobCatergoriesScreenBodyState();
}

class _JobCatergoriesScreenBodyState extends State<JobCatergoriesScreenBody> {
  late final ScrollController _scrollController;

  @override
  void initState() {
    super.initState();
    _scrollController = ScrollController()..addListener(_onScroll);
    WidgetsBinding.instance.addPostFrameCallback((_) {
      context.read<FindJobCatgoriesProvider>().fetchCategories(
            context: context,
            loadMore: false,
          );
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

  final TextEditingController servicesSearchController =
      TextEditingController();
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: InternetConnectionWrapper(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Stack(
              children: [
                // Background Image with curved corners
                SizedBox(
                  child: Image.asset(
                    ImageConstants.backgroundimage3,
                  ),
                ),
                // Overlay content
                Positioned.fill(
                  child: Padding(
                    padding:
                        EdgeInsets.symmetric(horizontal: 4.w, vertical: 2.h),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Consumer<FindJobCatgoriesProvider>(
                          builder:
                              (BuildContext context, value, Widget? child) {
                            return TextField(
                              onTap: () {
                                // Remove this if you want to keep keyboard open
                                // FocusScope.of(context).unfocus();
                              },
                              controller: servicesSearchController,
                              onChanged: (item) {
                                if (item.isEmpty) {
                                  value.setTitle(""); // Clear search
                                } else if (item.length >= 2) {
                                  value.setTitle(
                                      item); // Search when 2 or more characters
                                }
                              },
                              style: GoogleFonts.quicksand(
                                fontSize: 16.0,
                                color: Colors.black87,
                              ),
                              decoration: InputDecoration(
                                contentPadding: const EdgeInsets.symmetric(
                                  horizontal: 16.0,
                                  vertical: 12.0,
                                ),
                                hintText: "Search Services",
                                hintStyle: GoogleFonts.inter(
                                  fontSize: 10.sp,
                                  fontWeight: FontWeight.w600,
                                  color: Colors.grey,
                                ),
                                // suffixIcon: InkWell(
                                //   onTap: () {},
                                //   child: Padding(
                                //     padding: EdgeInsets.all(0.5.h),
                                //     child: Container(
                                //       decoration: BoxDecoration(
                                //         color: Colors.deepPurple.shade50,
                                //         borderRadius:
                                //             BorderRadius.circular(6 - 5),
                                //       ),
                                //       child: Padding(
                                //         padding: EdgeInsets.all(0.8.h),
                                //         child: Image.asset(
                                //           ImageConstants.filter,
                                //           height: 1.8.h,
                                //           width: 1.8.h,
                                //         ),
                                //       ),
                                //     ),
                                //   ),
                                // ),
                                filled: true,
                                fillColor: ThemeConstants.whiteBackgroundCLR,
                                prefixIcon: Icon(
                                  Icons.search,
                                  color: ThemeConstants.greytext,
                                ),
                                enabledBorder: OutlineInputBorder(
                                  borderSide: BorderSide(
                                      color: ThemeConstants.bordercolor),
                                  borderRadius: BorderRadius.circular(16),
                                ),
                                focusedBorder: OutlineInputBorder(
                                  borderSide: BorderSide(
                                      color: ThemeConstants.bordercolor,
                                      width: 1.5),
                                  borderRadius: BorderRadius.circular(16),
                                ),
                              ),
                            );
                          },
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
            SizedBox(
              height: 1.h,
            ),
            Padding(
              padding: EdgeInsets.symmetric(horizontal: 4.w),
              child: GlobalText(
                text: "Categories",
                fontSize: 14.sp,
                fontWeight: FontWeight.bold,
              ),
            ),
            SizedBox(
              height: 2.h,
            ),
            Consumer<FindJobCatgoriesProvider>(
              builder: (ctx, provider, _) {
                if (provider.isLoading) {
                  return const Center(child: CircularProgressIndicator());
                }
                final list = provider.getFindJobCategoryList;
                if (list.isEmpty) {
                  return const Center(child: Text('No categories available.'));
                }
                return Expanded(
                  child: GridView.builder(
                    controller: _scrollController,
                    itemCount: list.length + (provider.hasMore ? 1 : 0),
                    gridDelegate:
                        const SliverGridDelegateWithFixedCrossAxisCount(
                            childAspectRatio: 1.2, crossAxisCount: 2),
                    itemBuilder: (context, index) {
                      if (index >= list.length) {
                        // Show loading indicator at the bottom
                        return const Center(child: CircularProgressIndicator());
                      }
                      final findjobcat = list[index];
                      return GestureDetector(
                        onTap: () {
                          context
                              .read<FindJobCatgoriesProvider>()
                              .JobcategoryIdFun = findjobcat['id'].toString();
                          print(
                              "JobcategoryIdFun ${findjobcat['id'].toString()}");
                          Twl.navigateToScreenAnimated(
                              const JobcategoriesViewScreen(),
                              context: context);
                        },
                        child: CategoryExploreCard(
                          avatarLeft: 2.5.w,
                          avatarTop: 1.h,
                          imageUrl: findjobcat['icon'] ??
                              "https://images.pexels.com/photos/31832305/pexels-photo-31832305/free-photo-of-construction-worker-carrying-blue-cable-in-wellington.jpeg?auto=compress&cs=tinysrgb&w=1260&h=750&dpr=1",
                          title: findjobcat['name'] ?? '',
                          jobsCount:
                              findjobcat['jobsCount'].toString() == "null" ||
                                      findjobcat['jobsCount'].toString() == ''
                                  ? ""
                                  : findjobcat['jobsCount'].toString(),
                          rating: findjobcat['rating'].toString(),
                        ),
                      );
                    },
                  ),
                );
              },
            )
          ],
        ),
      ),
    );
  }
}
