import 'package:cached_network_image/cached_network_image.dart';
import 'package:carousel_slider/carousel_slider.dart';
import 'package:flutter/material.dart';
import 'package:flutter_starter_kit/components/loaders/shimmer_loading.dart';
import 'package:flutter_starter_kit/components/text/custom_app_bar.dart';
import 'package:flutter_starter_kit/components/text/gradient_text_widget.dart';
import 'package:flutter_starter_kit/components/text/text_widget.dart';
import 'package:flutter_starter_kit/constants/image_constants.dart';
import 'package:flutter_starter_kit/providers/apiProvider.dart';
import 'package:flutter_starter_kit/providers/find_job_catgories_provider.dart';
import 'package:flutter_starter_kit/providers/main_home_provider.dart';
import 'package:flutter_starter_kit/providers/profile_provider.dart';
import 'package:flutter_starter_kit/screens/MainHomeScreen/components/beauty_glow_card.dart';
import 'package:flutter_starter_kit/screens/MainHomeScreen/components/quick_service.dart';
import 'package:flutter_starter_kit/screens/MainHomeScreen/components/quick_services_card.dart';
import 'package:get/get.dart';
import 'package:provider/provider.dart';
import 'package:shimmer/shimmer.dart';
import 'package:sizer/sizer.dart';
import 'package:url_launcher/url_launcher.dart';
import '../../../../components/no_internet_widget.dart';
import '../../constants/theme_constants.dart';
import '../../components/cards/categories_card.dart';
import '../../providers/help_profile_provider.dart';
import '../../providers/quick_services_categories_provider.dart';
import '../../providers/service_list_provider.dart';
import '../../utils/helpers/twl.dart';
import '../BottomNavigaionbarScreen/main_bottom_navigation_bar.dart';
import '../BottomNavigaionbarScreen/quick_services_bottom_navigation2.dart';
import '../JobCategoriesScreen/job_categories_screen.dart';
import '../QuickServiceSearchScreen/Providers/quick_service_filter_provider.dart';
import '../ServicesScreen/full_services.dart';
import '../ServicesScreen/service_profile_details.dart';
import 'components/fijo_app_bar.dart';
import 'components/most_used_services_card.dart';

class MainHomeScreen extends StatefulWidget {
  const MainHomeScreen({Key? key}) : super(key: key);

  @override
  State<MainHomeScreen> createState() => _MainHomeScreenState();
}

int currentIndex = 0;

class _MainHomeScreenState extends State<MainHomeScreen> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) async {
      await context
          .read<QuickServicesCategoriesProvider>()
          .getAllServiceCategories();
      await context
          .read<QuickServicesCategoriesProvider>()
          .GroupedServiceCategories();
      await context.read<apiProvider>().providerCheck(context);
      await context
          .read<FindJobCatgoriesProvider>()
          .fetchCategories(context: context, loadMore: false);
      await context.read<MainHomeProvider>().GetBannersMiddle();

      // Uncomment this line

      await context.read<MainHomeProvider>().GetBannersBottom();
    });
  }

  @override
  Widget build(BuildContext context) {
    final homeProvider = Provider.of<MainHomeProvider>(context);
    return Scaffold(
      backgroundColor: Colors.white,
    

      appBar: PreferredSize(
        preferredSize: Size.fromHeight(
            (homeProvider.getoverAllBannersTOPList == null ||
                    homeProvider.getoverAllBannersTOPList.isEmpty)
                ? 200
                : 380), // Default height
        child: Consumer<MainHomeProvider>(
          builder: (BuildContext context, value, Widget? child) {
            if (value.getoverAllBannersTOPList == null ||
                value.getoverAllBannersTOPList.isEmpty) {
              return CustomAppBar(profileonTap: () {
                print("Profile tapped");
                Twl.navigateToScreenAnimated(
                  MainBottomNavigation(selectedIndex: 3),
                  context: context,
                );
              });
            }
            // Now we can safely access value here
            final height = value.getoverAllBannersTOPList.isNotEmpty &&
                    value.getoverAllBannersTOPList[0]["position"] == "top"
                ? 380.0
                : 50.0;

            return SizedBox(
                height: height,
                child: value.getoverAllBannersTOPList.isNotEmpty &&
                        value.getoverAllBannersTOPList[0]["position"] == "top"
                    ? FijoAppBar(
                        logoPath: ImageConstants.appLogoPath,
                        profileImagePath: ImageConstants.profileimage,
                        onQuickServiceTap: () {},
                        profileonTap: () {
                          Twl.navigateToScreenAnimated(
                            MainBottomNavigation(selectedIndex: 3),
                            context: context,
                          );
                        },
                      )
                    : (value.getoverAllBannersTOPList == null ||
                            value.getoverAllBannersTOPList.isEmpty)
                        ? Column(
                            children: [
                              const QuickServicesCard(),
                              SizedBox(
                                height: 2.h,
                              ),
                            ],
                          )
                        : const SizedBox.shrink());
          },
        ),
      ),
      body: InternetConnectionWrapper(
        child: SingleChildScrollView(
          padding: EdgeInsets.all(3.w),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // const QuickServicesCard(),
              (homeProvider.getoverAllBannersTOPList == null ||
                      homeProvider.getoverAllBannersTOPList.isEmpty)
                  ? Column(
                      children: [
                        QuickServicesCard(),
                        SizedBox(
                          height: 2.h,
                        ),
                      ],
                    )
                  : SizedBox(
                      height: 10.h,
                    ),

              const JobCategoriesComponent(),
              SizedBox(
                height: 3.h,
              ),
              Consumer<MainHomeProvider>(
                builder: (BuildContext context, value, Widget? child) {
                  if (value.isLoading) {
                    return const Center(child: CircularProgressIndicator());
                  }

                  if (value.getoverAllBannersList == null ||
                      value.getoverAllBannersList.isEmpty) {
                    return const Center(child: Text('No banners available'));
                  }

                  return Column(
                    children: [
                 
                      CarouselSlider.builder(
                        itemBuilder: (context, index, realIndex) {
                          final banner = value.getoverAllBannersList[index];
                          return GestureDetector(
                            onTap: () {},
                            child: ClipRRect(
                              borderRadius: BorderRadius.circular(20.0),
                              child: CachedNetworkImage(
                                imageUrl: banner['image_url'] ?? '',
                                fit: BoxFit.fill,
                                width: MediaQuery.of(context).size.width,
                                height:
                                    MediaQuery.of(context).size.height * 0.25,
                                placeholder: (context, url) => Container(
                                  width: MediaQuery.of(context).size.width,
                                  height:
                                      MediaQuery.of(context).size.height * 0.25,
                                  color: Colors.grey[200],
                                  child: const Center(
                                      child: CircularProgressIndicator()),
                                ),
                                errorWidget: (context, url, error) => Container(
                                  width: MediaQuery.of(context).size.width,
                                  height:
                                      MediaQuery.of(context).size.height * 0.25,
                                  color: Colors.grey[300],
                                  child: const Center(child: Icon(Icons.error)),
                                ),
                              ),
                            ),
                          );
                        },
                        // ... rest of CarouselSlider options remain the same
                        itemCount: value.getoverAllBannersList.length,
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
                    ],
                  );
                },
              ),
              SizedBox(height: 1.h),
              Consumer<MainHomeProvider>(
                builder: (BuildContext context, MainHomeProvider value,
                    Widget? child) {
                  if (value.getoverAllBannersList == null ||
                      value.getoverAllBannersList.isEmpty) {
                    return const SizedBox.shrink();
                  }
                  return Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: List.generate(value.getoverAllBannersList!.length,
                        (index) {
                      bool isActive = currentIndex == index;
                      return AnimatedContainer(
                        duration: const Duration(milliseconds: 10),
                        margin: EdgeInsets.symmetric(horizontal: 0.6.w),
                        width: isActive ? 1.4.w : 1.4.w,
                        height: isActive ? 0.5.h : 0.5.h,
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(10),
                          gradient:
                              isActive ? ThemeConstants.kAppGradient : null,
                          color: !isActive ? Colors.grey[400] : null,
                        ),
                      );
                    }),
                  );
                },
              ),
              SizedBox(
                height: 3.h,
              ),
              GlobalText(
                fontWeight: FontWeight.bold,
                text: "Most Used Services",
                fontSize: 15.sp,
              ),
              SizedBox(
                height: 1.h,
              ),
              ChangeNotifierProvider(
                create: (BuildContext context) =>
                    QuickServicesCategoriesProvider()
                      ..GetMostServiceCategories(),
                child: Consumer<QuickServicesCategoriesProvider>(
                  builder: (BuildContext context, value, Widget? child) {
                    if (value.getLoading) {
                      // Show shimmer placeholders
                      return SizedBox(
                        height: 26.h,
                        child: ListView.separated(
                          scrollDirection: Axis.horizontal,
                          itemCount: 5, // number of placeholders
                          separatorBuilder: (_, __) => SizedBox(width: 12),
                          itemBuilder: (context, index) => Shimmer.fromColors(
                            baseColor: Colors.grey.shade300,
                            highlightColor: Colors.grey.shade100,
                            child: Container(
                              width: 100, // match your real item size
                              margin: EdgeInsets.symmetric(vertical: 8),
                              decoration: BoxDecoration(
                                color: Colors.white,
                                borderRadius: BorderRadius.circular(8),
                              ),
                              child: Column(
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  // circular icon placeholder
                                  Container(
                                    width: 50,
                                    height: 50,
                                    decoration: BoxDecoration(
                                      color: Colors.white,
                                      shape: BoxShape.circle,
                                    ),
                                  ),
                                  SizedBox(height: 8),
                                  // text line placeholders
                                  Container(
                                    width: 60,
                                    height: 10,
                                    color: Colors.white,
                                  ),
                                  SizedBox(height: 4),
                                  Container(
                                    width: 40,
                                    height: 10,
                                    color: Colors.white,
                                  ),
                                ],
                              ),
                            ),
                          ),
                        ),
                      );
                    }
                    if (value.getMostUsedServicesList.isEmpty) {
                      return Center(
                        child: GlobalText(
                          text: "NO Categories",
                          color: ThemeConstants.blackColor,
                        ),
                      );
                    }
                    return SizedBox(
                      height: 26.h,
                      child: ListView.builder(
                        itemCount: value.getMostUsedServicesList.length,
                        scrollDirection: Axis.horizontal,
                        itemBuilder: (context, index) {
                          final categories =
                              value.getMostUsedServicesList[index];
                          return GestureDetector(
                            onTap: () {
                              context
                                      .read<ServiceListProvider>()
                                      .setServiceIdFun =
                                  categories['id'].toString();
                              context.read<FilterProvider>().skillIdFun =
                                  categories['id'].toString();

                              Twl.navigateToScreenAnimated(
                                const ServiceListScreen(),
                                context: context,
                              );
                            },
                            child: MostUsedServices(
                                imageAsset: categories['image_url'] ?? '',
                                title: categories['name'] ?? '',
                                rating: double.parse(
                                    categories['avg_rating'].toString()),
                                ratingCount: int.parse(
                                        categories['total_reviews'].toString())
                                    .toString()),
                          );
                        },
                      ),
                    );
                  },
                ),
              ),
              SizedBox(
                height: 3.h,
              ),

              Consumer<QuickServicesCategoriesProvider>(
                builder: (BuildContext context, catProvider, Widget? child) {
                  if (catProvider.getLoading) {
                    return SizedBox(
                      height: 20.h,
                      child: ListView.builder(
                        itemBuilder: (_, index) {
                          return Shimmer.fromColors(
                            baseColor: Colors.grey.shade300,
                            highlightColor: Colors.grey.shade100,
                            child: Container(
                              width: 100, // match your real item size
                              margin: EdgeInsets.symmetric(vertical: 8),
                              decoration: BoxDecoration(
                                color: Colors.white,
                                borderRadius: BorderRadius.circular(8),
                              ),
                            ),
                          );
                        },
                        itemCount: 5,
                        scrollDirection: Axis.horizontal,
                      ),
                    );
                  }
                  if (catProvider.getgroupedServicesList == null ||
                      catProvider.getgroupedServicesList.isEmpty) {
                    return const Center(
                        child: Text('No grouped services available.'));
                  }

                  return Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Padding(
                        padding: EdgeInsets.symmetric(horizontal: 4.w),
                        child: GlobalText(
                          text: catProvider.getgroupedServicesList[0]['title']
                              .toString(),
                          fontSize: 12.sp,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                      Padding(
                        padding: EdgeInsets.symmetric(
                            horizontal: 4.w, vertical: 2.h),
                        child: SizedBox(
                            height: 20.h,
                            child: ListView.builder(
                              itemCount:
                                  catProvider.getgroupedServicesList.length,
                              scrollDirection: Axis.horizontal,
                              itemBuilder: (context, index) {
                                final category =
                                    catProvider.getgroupedServicesList[index]
                                        ['categories'];
                                return GestureDetector(
                                  onTap: () async {
                                    context
                                            .read<ServiceListProvider>()
                                            .setServiceIdFun =
                                        category[index]['id'].toString();
                                    context.read<FilterProvider>().skillIdFun =
                                        category[index]['id'].toString();

                                    Twl.navigateToScreenAnimated(
                                      const ServiceListScreen(),
                                      context: context,
                                    );
                                  },
                                  child: MakeupImageCard(
                                    imagePath:
                                        category[index]['image_url'].toString(),
                                    title: category[index]['name'].toString(),
                                  ),
                                );
                              },
                            )),
                      ),
                    ],
                  );
                },
              ),
              SizedBox(
                height: 3.h,
              ),
              GradientText(
                text: "Don’t Make Your Pocket Nill",
                fontSize: 13.sp,
                fontWeight: FontWeight.bold,
              ),
              SizedBox(
                height: 1.h,
              ),
              SizedBox(
                height: 20.h,
                child: Consumer<FindJobCatgoriesProvider>(
                  builder: (context, provider, _) {
                    if (provider.isLoading) {
                      return const Center(child: CircularProgressIndicator());
                    }
                    final list = provider.getFindJobCategoryList;
                    if (list.isEmpty) {
                      return const Center(
                          child: Text('No categories available.'));
                    }
                    return ListView.builder(
                      itemCount: list.length,
                      scrollDirection: Axis.horizontal,
                      physics: const BouncingScrollPhysics(),
                      shrinkWrap: true,
                      itemBuilder: (_, i) {
                        final findjobcat = list[i];
                        final screenWidth = MediaQuery.of(context).size.width;
                        return SizedBox(
                          width: screenWidth * 0.55,
                          child: GestureDetector(
                            onTap: () {
                              Twl.navigateToScreenAnimated(
                                const JobCatergoriesScreen(),
                                context: context,
                              );
                            },
                            child: CategoryExploreCard(
                              imageUrl: findjobcat['icon'] ?? '',
                              title: findjobcat['name'] ?? '',
                              jobsCount:
                                  findjobcat['no_of_jobs'].toString() ?? '',
                              rating: '4.2',
                            ),
                          ),
                        );
                      },
                    );
                  },
                ),
              ),
              const SizedBox(
                height: 12,
              ),
              //bottom banner
              Consumer<MainHomeProvider>(
                builder: (BuildContext context, homeprov, Widget? child) {
                  if (homeprov.isLoading) {
                    return SizedBox(
                      height: 25.h,
                      child: Center(
                        child: ShimmerLoading(height: 25.h),
                      ),
                    );
                  }
                  if (homeprov.getoverAllBannersBottomList == null ||
                      homeprov.getoverAllBannersBottomList.isEmpty) {
                    return const SizedBox.shrink();
                  }
                  final playStoreUrl =
                      'https://play.google.com/store/apps/details?id=com.example.app';
                  return GestureDetector(
                    onTap: () async {
                      if (await canLaunchUrl(Uri.parse(playStoreUrl))) {
                        await launchUrl(Uri.parse(playStoreUrl),
                            mode: LaunchMode.externalApplication);
                      } else {
                        print('Could not launch $playStoreUrl');
                      }
                      ;
                    },
                    child: ClipRRect(
                      borderRadius: BorderRadius.circular(5.w),
                      child: SizedBox(
                        width: Get.width,
                        height: 25.h,
                        child: CachedNetworkImage(
                          imageUrl: homeprov.getoverAllBannersBottomList[0]
                                      ['image_url']
                                  .toString() ??
                              '',
                          fit: BoxFit.contain,
                          placeholder: (context, url) => Center(
                            child: CircularProgressIndicator(strokeWidth: 2),
                          ),
                          errorWidget: (context, url, error) => Container(
                            color: Colors.grey[300],
                            child: Icon(Icons.broken_image, color: Colors.grey),
                          ),
                        ),
                      ),
                    ),
                  );
                },
              ),
              const SizedBox(
                height: 8,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
