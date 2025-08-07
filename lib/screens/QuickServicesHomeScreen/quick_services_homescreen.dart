import 'package:cached_network_image/cached_network_image.dart';
import 'package:carousel_slider/carousel_slider.dart';
import 'package:flutter/material.dart';
import 'package:flutter_starter_kit/components/loaders/shimmer_loading.dart';
import 'package:flutter_starter_kit/components/text/text_widget.dart';
import 'package:flutter_starter_kit/providers/quick_services_favourites_provider.dart';
import 'package:flutter_starter_kit/providers/service_list_provider.dart';
import 'package:flutter_starter_kit/screens/QuickServicesHomeScreen/components/appbar.dart';
import 'package:provider/provider.dart';
import 'package:shimmer/shimmer.dart';
import 'package:sizer/sizer.dart';
import '../../constants/image_constants.dart';
import '../../constants/theme_constants.dart';
import '../../providers/quick_services_categories_provider.dart';
import '../../utils/helpers/twl.dart';
import '../DomesticJobCategoriesScreen/components/domestic_shimmer.dart';
import '../MainHomeScreen/components/beauty_glow_card.dart';
import '../ServicesScreen/full_services.dart';
import 'components/grooming_section.dart';
import 'components/home_appliances.dart';
import 'components/homefixes.dart';
import 'components/most_used_services.dart';
import 'components/top_services.dart';

class QuickServicesHomeScreen extends StatefulWidget {
  const QuickServicesHomeScreen({Key? key}) : super(key: key);

  @override
  _QuickServicesHomeScreenState createState() =>
      _QuickServicesHomeScreenState();
}

class _QuickServicesHomeScreenState extends State<QuickServicesHomeScreen> {
  // Current selected index (assuming 0 is Home)
  int currentIndex = 0;

  /// Handle navigation based on tapped index
  ///
  @override
  void initState() {
    WidgetsBinding.instance.addPostFrameCallback((_) async {
      // This callback is called after the widget is built
      // You can perform any actions here that require the widget to be built first
      // For example, you can call a method or update the state
      await context
          .read<QuickServicesCategoriesProvider>()
          .getBannersQuickService(context);

      // await context
      //     .read<QuickServicesCategoriesProvider>()
      //     .GetMostServiceCategories();
    });
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        FocusScope.of(context).unfocus(); // Dismiss the keyboard
      },
      child: Scaffold(
        extendBody: true,
        appBar: ThemeConstants.transparentAppBar,
        backgroundColor: Colors.white,
        body: Column(
          children: [
            // Fixed profile header that does not scroll
            ChangeNotifierProvider(
                create: (BuildContext context) =>
                    QuickServicesCategoriesProvider(),
                child: ProfileHeaderBar()),
            // Expanded scrollable content
            Expanded(
              child: SingleChildScrollView(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    SizedBox(
                      height: 2.h,
                    ),
                    Padding(
                      padding: EdgeInsets.symmetric(horizontal: 4.w),
                      child: GlobalText(
                        text: "Top Services",
                        fontSize: 13.sp,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    SizedBox(
                      height: 1.h,
                    ),
                    const TopServicesWidget(),
                    SizedBox(
                      height: 2.h,
                    ),
                    Consumer<QuickServicesCategoriesProvider>(
                      builder: (BuildContext context, value, Widget? child) {
                        if (value.getLoading) {
                          return const Center(child: ShimmerJobCard());
                        }

                        if (value.getquickServiceBannersList.isEmpty) {
                          return const Center(
                              child: Text('No banners available'));
                        }

                        return Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Padding(
                              padding: EdgeInsets.symmetric(horizontal: 2.w),
                              child: CarouselSlider.builder(
                                itemBuilder: (context, index, realIndex) {
                                  final banner =
                                      value.getquickServiceBannersList[index];
                                  return GestureDetector(
                                    onTap: () {
                                      context
                                              .read<ServiceListProvider>()
                                              .setServiceIdFun =
                                          banner['id'].toString();
                                      Twl.navigateToScreenAnimated(
                                        ServiceListScreen(),
                                        context: context,
                                      );
                                    },
                                    child: ClipRRect(
                                      borderRadius: BorderRadius.circular(20.0),
                                      child: CachedNetworkImage(
                                        imageUrl: banner['image_url'] ?? '',
                                        fit: BoxFit.fill,
                                        width:
                                            MediaQuery.of(context).size.width,
                                        height:
                                            MediaQuery.of(context).size.height *
                                                0.25,
                                        placeholder: (context, url) =>
                                            Shimmer.fromColors(
                                          baseColor: Colors.grey[300]!,
                                          highlightColor: Colors.grey[100]!,
                                          child: Container(
                                            width: MediaQuery.of(context)
                                                .size
                                                .width,
                                            height: MediaQuery.of(context)
                                                    .size
                                                    .height *
                                                0.25,
                                            color: Colors.white,
                                          ),
                                        ),
                                        errorWidget: (context, url, error) =>
                                            Container(
                                          width:
                                              MediaQuery.of(context).size.width,
                                          height: MediaQuery.of(context)
                                                  .size
                                                  .height *
                                              0.25,
                                          color: Colors.grey[300],
                                          child: Column(
                                            mainAxisAlignment:
                                                MainAxisAlignment.center,
                                            children: [
                                              Icon(Icons.error,
                                                  color: Colors.grey[400],
                                                  size: 32),
                                              const SizedBox(height: 8),
                                              // Text(
                                              //   'Images not available',
                                              //   style: TextStyle(
                                              //       color: Colors.grey[600]),
                                              // ),
                                            ],
                                          ),
                                        ),
                                      ),
                                    ),
                                  );
                                },
                                itemCount:
                                    value.getquickServiceBannersList.length,
                                options: CarouselOptions(
                                  aspectRatio: 2.5,
                                  viewportFraction: 1.0,
                                  initialPage: 0,
                                  enableInfiniteScroll: true,
                                  autoPlay: true,
                                  autoPlayInterval: const Duration(seconds: 5),
                                  autoPlayAnimationDuration:
                                      const Duration(milliseconds: 800),
                                  autoPlayCurve: Curves.fastOutSlowIn,
                                  enlargeCenterPage: true,
                                  scrollDirection: Axis.horizontal,
                                  onPageChanged: (index, reason) {
                                    setState(() {
                                      currentIndex = index;
                                    });
                                  },
                                ),
                              ),
                            ),
                            SizedBox(height: 1.h),
                            Row(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: List.generate(
                                  value.getquickServiceBannersList.length,
                                  (index) {
                                bool isActive = currentIndex == index;
                                return AnimatedContainer(
                                  duration: const Duration(milliseconds: 10),
                                  margin:
                                      EdgeInsets.symmetric(horizontal: 0.6.w),
                                  width: isActive ? 1.4.w : 1.4.w,
                                  height: isActive ? 0.5.h : 0.5.h,
                                  decoration: BoxDecoration(
                                    borderRadius: BorderRadius.circular(10),
                                    gradient: isActive
                                        ? ThemeConstants.kAppGradient
                                        : null,
                                    color: !isActive ? Colors.grey[400] : null,
                                  ),
                                );
                              }),
                            ),
                          ],
                        );
                      },
                    ),
                    SizedBox(
                      height: 2.h,
                    ),
                    const ServicesCard(),
                    ChangeNotifierProvider(
                      create: (BuildContext context) =>
                          QuickServicesCategoriesProvider()
                            ..GroupedServiceCategories(),
                      child: Consumer<QuickServicesCategoriesProvider>(
                        builder:
                            (BuildContext context, catProvider, Widget? child) {
                          return ListView.builder(
                              shrinkWrap: true,
                              physics: NeverScrollableScrollPhysics(),
                              itemCount:
                                  catProvider.getgroupedServicesList.length,
                              itemBuilder: (_, mainindex) {
                                return Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    (catProvider.getgroupedServicesList[
                                                    mainindex]['layout']
                                                .toString() ==
                                            "circular-cards")
                                        ? Column(
                                            crossAxisAlignment:
                                                CrossAxisAlignment.start,
                                            children: [
                                              Padding(
                                                padding: EdgeInsets.symmetric(
                                                    horizontal: 4.w),
                                                child: GlobalText(
                                                  text: catProvider
                                                      .getgroupedServicesList[
                                                          mainindex]['title']
                                                      .toString(),
                                                  fontSize: 12.sp,
                                                  fontWeight: FontWeight.w600,
                                                ),
                                              ),
                                              Padding(
                                                padding: EdgeInsets.symmetric(
                                                    horizontal: 4.w,
                                                    vertical: 2.h),
                                                child: SizedBox(
                                                  height: 20.h,
                                                  child: ListView.builder(
                                                    itemCount: catProvider
                                                        .getgroupedServicesList[
                                                            mainindex]
                                                            ['categories']
                                                        .length,
                                                    scrollDirection:
                                                        Axis.horizontal,
                                                    itemBuilder:
                                                        (context, index) {
                                                      final categories =
                                                          catProvider.getgroupedServicesList[
                                                                      mainindex]
                                                                  ['categories']
                                                              as List;
                                                      final category =
                                                          categories[index];
                                                      return MakeupImageCard(
                                                        imagePath: category[
                                                                'image_url']
                                                            .toString(),
                                                        title: category['name']
                                                            .toString(),
                                                      );
                                                    },
                                                  ),
                                                ),
                                              ),
                                            ],
                                          )
                                        : (catProvider.getgroupedServicesList[
                                                        mainindex]['layout']
                                                    .toString() ==
                                                "square-grid")
                                            ? Column(
                                                crossAxisAlignment:
                                                    CrossAxisAlignment.start,
                                                children: [
                                                  Padding(
                                                    padding:
                                                        EdgeInsets.symmetric(
                                                            horizontal: 4.w),
                                                    child: GlobalText(
                                                      text: catProvider
                                                          .getgroupedServicesList[
                                                              mainindex]
                                                              ['title']
                                                          .toString(),
                                                      fontSize: 12.sp,
                                                      fontWeight:
                                                          FontWeight.w600,
                                                    ),
                                                  ),
                                                  Padding(
                                                    padding:
                                                        EdgeInsets.symmetric(
                                                            horizontal: 4.w,
                                                            vertical: 2.h),
                                                    child: SizedBox(
                                                      height: 20.h,
                                                      child: ListView.builder(
                                                        itemCount: catProvider
                                                            .getgroupedServicesList[
                                                                mainindex]
                                                                ['categories']
                                                            .length,
                                                        scrollDirection:
                                                            Axis.horizontal,
                                                        itemBuilder:
                                                            (context, index) {
                                                          final categories =
                                                              catProvider.getgroupedServicesList[
                                                                          mainindex]
                                                                      [
                                                                      'categories']
                                                                  as List;
                                                          final category =
                                                              categories[index];
                                                          return GroomingImageCard(
                                                            imagePath: category[
                                                                    'image_url']
                                                                .toString(),
                                                            title:
                                                                category['name']
                                                                    .toString(),
                                                          );
                                                        },
                                                      ),
                                                    ),
                                                  ),
                                                ],
                                              )
                                            :

//quick homes
                                            (catProvider.getgroupedServicesList[
                                                            mainindex]['layout']
                                                        .toString() ==
                                                    "rounded-shadow-cards")
                                                ? Column(
                                                    crossAxisAlignment:
                                                        CrossAxisAlignment
                                                            .start,
                                                    children: [
                                                      Padding(
                                                        padding: EdgeInsets
                                                            .symmetric(
                                                                horizontal:
                                                                    4.w),
                                                        child: GlobalText(
                                                          text: catProvider
                                                              .getgroupedServicesList[
                                                                  mainindex]
                                                                  ['title']
                                                              .toString(),
                                                          fontSize: 12.sp,
                                                          fontWeight:
                                                              FontWeight.w600,
                                                        ),
                                                      ),
                                                      Padding(
                                                        padding: EdgeInsets
                                                            .symmetric(
                                                                horizontal: 4.w,
                                                                vertical: 2.h),
                                                        child: SizedBox(
                                                          height: 20.h,
                                                          child:
                                                              ListView.builder(
                                                            itemCount: catProvider
                                                                .getgroupedServicesList[
                                                                    mainindex][
                                                                    'categories']
                                                                .length,
                                                            scrollDirection:
                                                                Axis.horizontal,
                                                            itemBuilder:
                                                                (context,
                                                                    index) {
                                                              final categories =
                                                                  catProvider.getgroupedServicesList[
                                                                              mainindex]
                                                                          [
                                                                          'categories']
                                                                      as List;
                                                              final category =
                                                                  categories[
                                                                      index];
                                                              return HomeFixes(
                                                                title: category[
                                                                        'name']
                                                                    .toString(),
                                                                imagePath: category[
                                                                        'image_url']
                                                                    .toString(),
                                                                onPressed: () {
                                                                  // Your logic here
                                                                },
                                                              );
                                                            },
                                                          ),
                                                        ),
                                                      ),
                                                    ],
                                                  )
                                                :

                                                //home appliances

                                                // if (catProvider
                                                //         .getgroupedServicesList[mainindex]
                                                //             ['layout']
                                                //         .toString() ==
                                                //     "horizontal-scroll")
                                                Column(
                                                    crossAxisAlignment:
                                                        CrossAxisAlignment
                                                            .start,
                                                    children: [
                                                      Padding(
                                                        padding: EdgeInsets
                                                            .symmetric(
                                                                horizontal:
                                                                    4.w),
                                                        child: GlobalText(
                                                          text: catProvider
                                                              .getgroupedServicesList[
                                                                  mainindex]
                                                                  ['title']
                                                              .toString(),
                                                          fontSize: 12.sp,
                                                          fontWeight:
                                                              FontWeight.w600,
                                                        ),
                                                      ),
                                                      Padding(
                                                        padding: EdgeInsets
                                                            .symmetric(
                                                                horizontal: 4.w,
                                                                vertical: 2.h),
                                                        child: SizedBox(
                                                          height: 20.h,
                                                          child:
                                                              ListView.builder(
                                                            itemCount: catProvider
                                                                .getgroupedServicesList[
                                                                    mainindex][
                                                                    'categories']
                                                                .length,
                                                            scrollDirection:
                                                                Axis.horizontal,
                                                            itemBuilder:
                                                                (context,
                                                                    index) {
                                                              final categories =
                                                                  catProvider.getgroupedServicesList[
                                                                              mainindex]
                                                                          [
                                                                          'categories']
                                                                      as List;
                                                              final category =
                                                                  categories[
                                                                      index];
                                                              return HomeAppliances(
                                                                imagePath: category[
                                                                        'image_url']
                                                                    .toString(),
                                                                title: category[
                                                                        'name']
                                                                    .toString(),
                                                              );
                                                            },
                                                          ),
                                                        ),
                                                      ),
                                                    ],
                                                  ),
                                  ],
                                );
                              });
                        },
                      ),
                    ),
                    SizedBox(
                      height: 20.h,
                    )
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildShimmerCarousel() {
    return Shimmer.fromColors(
      baseColor: Colors.grey[300]!,
      highlightColor: Colors.grey[100]!,
      child: Container(
        margin: EdgeInsets.symmetric(horizontal: 4.w),
        height: MediaQuery.of(context).size.height * 0.25,
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(2.w),
        ),
      ),
    );
  }
}
