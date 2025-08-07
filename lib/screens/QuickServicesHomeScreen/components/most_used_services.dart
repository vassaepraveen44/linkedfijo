import 'package:flutter/material.dart';
import 'package:flutter_starter_kit/providers/quick_services_categories_provider.dart';
import 'package:provider/provider.dart';
import 'package:sizer/sizer.dart';

import '../../../components/text/text_widget.dart';
import '../../../constants/image_constants.dart';
import '../../../constants/theme_constants.dart';
import '../../../providers/service_list_provider.dart';
import '../../../utils/helpers/twl.dart';
import '../../QuickServiceSearchScreen/Providers/quick_service_filter_provider.dart';
import '../../ServicesScreen/full_services.dart';

class ServicesCard extends StatelessWidget {
  const ServicesCard({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 35.h,
      width: double.infinity,
      child: Stack(
        children: [
          // Purple container background
          Container(
            height: 20.h,
            width: double.infinity,
            decoration: const BoxDecoration(
              gradient:
                  ThemeConstants.kAppGradient, // Use your defined gradient
            ),
            child: Padding(
              padding: EdgeInsets.only(left: 4.w, top: 2.h),
              child: GlobalText(
                text: "Most used services",
                fontSize: 14.sp,
                fontWeight: FontWeight.w600,
                color: Colors.white,
              ),
            ),
          ),

          // Service cards positioned to overflow
          Positioned(
            top: 8.h, // Position cards to start in the purple container
            left: 0,
            right: 0,
            child: ChangeNotifierProvider(
              create: (BuildContext context) =>
                  QuickServicesCategoriesProvider()..GetMostServiceCategories(),
              child: Consumer<QuickServicesCategoriesProvider>(
                builder: (BuildContext context,
                    QuickServicesCategoriesProvider value, Widget? child) {
                  return SizedBox(
                    height: 25.h,
                    child: ListView.builder(
                      scrollDirection: Axis.horizontal,
                      padding: EdgeInsets.symmetric(horizontal: 2.w),
                      itemCount: value.getMostUsedServicesList.length,
                      itemBuilder: (context, index) {
                        final services = value.getMostUsedServicesList[index];
                        return GestureDetector(
                          onTap: () {
                            context
                                .read<ServiceListProvider>()
                                .setServiceIdFun = services['id'].toString();
                            context.read<FilterProvider>().skillIdFun =
                                services['id'].toString();

                            Twl.navigateToScreenAnimated(
                              const ServiceListScreen(),
                              context: context,
                            );
                          },
                          child: ServiceCard(
                            title: services["name"] ?? '',
                            subtitle: services["description"] ?? '',
                            imagePath: services["image_url"] ?? '',
                            rating:
                                "${(services["avg_rating"] != null ? double.tryParse(services["avg_rating"].toString()) ?? 0.0 : 0.0)} (${services["total_reviews"]?.toString() ?? '0'})",
                            tag: "Most Booked",
                          ),
                        );
                      },
                    ),
                  );
                },
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class ServiceCard extends StatelessWidget {
  final String title;
  final String subtitle;
  final String imagePath;
  final String rating;
  final String tag;

  const ServiceCard({
    Key? key,
    required this.title,
    required this.subtitle,
    required this.imagePath,
    required this.rating,
    required this.tag,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 40.w,
      margin: EdgeInsets.symmetric(horizontal: 2.w, vertical: 1.h),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        boxShadow: const [
          BoxShadow(
            color: Colors.black12,
            blurRadius: 6,
            offset: Offset(0, 3),
          ),
        ],
      ),
      child: Padding(
        padding: EdgeInsets.symmetric(vertical: 1.h),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Center(
              child: GlobalText(
                textAlign: TextAlign.center,
                text: title,
                fontSize: 10.sp,
                fontWeight: FontWeight.w600,
                color: Colors.black87,
              ),
            ),
            SizedBox(height: 0.5.h),
            Center(
              child: GlobalText(
                overflow: TextOverflow.ellipsis,
                textAlign: TextAlign.center,
                text: subtitle,
                fontSize: 7.sp,
                fontWeight: FontWeight.w400,
                color: Colors.black54,
                maxLines: 1,
              ),
            ),
            SizedBox(height: 0.8.h),
            Center(
              child: Image.network(
                imagePath,
                height: 10.1.h,
                width: 18.5.w,
                fit: BoxFit.cover,
              ),
            ),
            SizedBox(height: 2.h),
            Padding(
              padding: EdgeInsets.symmetric(horizontal: 1.w),
              child: Row(
                children: [
                  Row(
                    children: [
                      Image.asset(
                        ImageConstants.mostbooked,
                        width: 3.w,
                      ),
                      SizedBox(width: 1.w),
                      GlobalText(
                        text: tag,
                        fontSize: 7.sp,
                        fontWeight: FontWeight.w500,
                        color: Colors.black87,
                      ),
                    ],
                  ),
                  const Spacer(),
                  Row(
                    children: [
                      Image.asset(
                        ImageConstants.star,
                        width: 3.w,
                      ),
                      SizedBox(width: 0.5.w),
                      GlobalText(
                        text: rating.toString(),
                        fontSize: 7.sp,
                        fontWeight: FontWeight.w500,
                        color: Colors.grey,
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
