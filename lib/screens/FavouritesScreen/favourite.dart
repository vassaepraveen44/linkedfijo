import 'dart:ui';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_starter_kit/components/loaders/shimmer_loading.dart';
import 'package:flutter_starter_kit/constants/theme_constants.dart';
import 'package:flutter_starter_kit/providers/quick_services_categories_provider.dart';
import 'package:flutter_starter_kit/providers/quick_services_favourites_provider.dart';
import 'package:flutter_starter_kit/screens/DomesticJobCategoriesScreen/components/domestic_shimmer.dart';
import 'package:get/get_utils/get_utils.dart';
import 'package:provider/provider.dart';
import 'package:sizer/sizer.dart';
import '../../components/text/text_widget.dart';
import '../../constants/image_constants.dart';

class Favourites extends StatelessWidget {
  const Favourites({Key? key}) : super(key: key);

  // @override
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: ThemeConstants.whiteBackgroundCLR,
      appBar: AppBar(
        automaticallyImplyLeading: false,
        backgroundColor: ThemeConstants.whiteBackgroundCLR,
        surfaceTintColor: ThemeConstants.whiteBackgroundCLR,
        title: GlobalText(
          text: 'favourites'.tr,
          color: Colors.black,
          fontSize: 15.sp,
          fontWeight: FontWeight.w600,
        ),
        elevation: 0,
      ),
      body: ListView(
        children: [
          ChangeNotifierProvider(
            create: (BuildContext context) =>
                QuickServicesFavouritesProvider()..GetFavoriteCategories(),
            child: Consumer<QuickServicesFavouritesProvider>(
              builder: (BuildContext context,
                  QuickServicesFavouritesProvider value, Widget? child) {
                if (value.getLoading) {
                  return ListView.builder(
                      shrinkWrap: true,
                      itemCount: 10,
                      physics: AlwaysScrollableScrollPhysics(),
                      itemBuilder: (_, i) {
                        return ShimmerJobCard();
                      });
                }

                if (value.getquickServiceFavList.isEmpty) {
                  return Center(
                    child: GlobalText(
                      text: 'No favourites found',
                      fontSize: 12.sp,
                      color: Colors.grey,
                    ),
                  );
                }

                return ListView.separated(
                    shrinkWrap: true,
                    physics: NeverScrollableScrollPhysics(),
                    itemCount: value.getquickServiceFavList.length,
                    separatorBuilder: (context, index) => Padding(
                          padding: EdgeInsets.symmetric(horizontal: 5.w),
                          child: const Divider(
                            color: Color.fromARGB(255, 229, 226, 226),
                          ),
                        ),
                    itemBuilder: (_, i) {
                      final favourite = value.getquickServiceFavList[i];
                      return ServiceCard(
                        title: favourite['name'].toString() ?? '',
                        description:
                            (favourite['description'].toString().isEmpty ||
                                    favourite['description'].toString() == "")
                                ? ""
                                : favourite['description'].toString() ?? '',
                        rating:
                            double.parse(favourite['avg_rating'].toString()),
                        reviewCount:
                            int.parse(favourite['total_reviews'].toString()),
                        imageUrl: favourite['image_url'].toString(),
                      );
                    });
              },
            ),
          ),
          // Padding(
          //   padding: EdgeInsets.symmetric(horizontal: 5.w),
          //   child: const Divider(
          //     color: Color.fromARGB(255, 229, 226, 226),
          //   ),
          // ),
        ],
      ),
    );
  }
}

String formatReviewCount(int count) {
  if (count >= 1000) {
    double inThousands = count / 1000;
    return '${inThousands.toStringAsFixed(inThousands.truncateToDouble() == inThousands ? 0 : 1)}k';
  }
  return count.toString();
}

class ServiceCard extends StatelessWidget {
  final String title, imageUrl;
  final String description;
  final double rating;
  final int reviewCount;
  final bool isMostBooked;
  final bool hasAffordablePricing;

  const ServiceCard({
    Key? key,
    required this.title,
    required this.description,
    required this.rating,
    required this.reviewCount,
    this.isMostBooked = false,
    this.hasAffordablePricing = false,
    required this.imageUrl,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 3.w, vertical: 0.5.h),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Left side - Image with proper rounded corners on all sides
          // Padding(
          //   padding: EdgeInsets.all(2.w),
          //   child: ClipRRect(
          //     borderRadius: BorderRadius.circular(5.w),
          //     child: SizedBox(
          //       width: 28.w,
          //       height: 8.5.h,
          //       child: Image.network(
          //         imageUrl,
          //         fit: BoxFit.contain,
          //         errorBuilder: (context, error, stackTrace) => Container(
          //           color: Colors.grey[300],
          //         ),
          //       ),
          //     ),
          //   ),
          // ),
          Padding(
            padding: EdgeInsets.all(2.w),
            child: ClipRRect(
              borderRadius: BorderRadius.circular(5.w),
              child: SizedBox(
                width: 28.w,
                height: 8.5.h,
                child: CachedNetworkImage(
                  imageUrl: imageUrl,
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
          ),

          // Right side - Content
          Expanded(
            child: Padding(
              padding: EdgeInsets.symmetric(vertical: 2.w),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        // Title row with favorite button
                        GlobalText(
                          text: title,
                          fontSize: 11.sp,
                          fontWeight: FontWeight.bold,
                        ),

                        // Description
                        GlobalText(
                          text: description,
                          fontSize: 7.sp,
                          color: Colors.black,
                          maxLines: 2,
                          overflow: TextOverflow.ellipsis,
                          fontWeight: FontWeight.w500,
                        ),

                        // Tags or badges
                        Padding(
                          padding: EdgeInsets.only(top: 0.5.h),
                          child: Row(
                            children: [
                              if (isMostBooked)
                                _mostbooked(
                                  'Most Booked',
                                ),
                              if (hasAffordablePricing)
                                _buildTag(
                                  'Affordable Pricing',
                                ),
                            ],
                          ),
                        ),

                        // Rating and review count
                      ],
                    ),
                  ),
                  Column(
                    children: [
                      Image.asset(
                        ImageConstants.favourite2,
                        height: 2.6.h,
                      ),
                      SizedBox(
                        height: 2.h,
                      ),
                      Row(
                        children: [
                          Image.asset(
                            ImageConstants.star,
                            height: 1.5.h,
                          ),
                          SizedBox(width: 1.w),
                          GlobalText(
                            text: '$rating (${formatReviewCount(reviewCount)})',
                            fontSize: 7.5.sp,
                            color: Colors.grey[700],
                          ),
                        ],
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
  }

  // Helper method to get appropriate image based on service type
  String _getImageForService(String service) {
    switch (service.toLowerCase()) {
      case 'car mechanic':
        return ImageConstants.favourite; // Replace with actual mechanic image
      case 'pet grooming':
        return ImageConstants.favourite; // Replace with pet grooming image
      case 'carpenter':
        return ImageConstants.favourite; // Replace with carpenter image
      case 'cctv setup':
        return ImageConstants.favourite; // Replace with CCTV setup image
      case 'computer operator':
        return ImageConstants.favourite; // Replace with computer operator image
      default:
        return ImageConstants.favourite;
    }
  }

  // Helper method to get appropriate icon based on service type

  Widget _buildTag(
    String text,
  ) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Image.asset(
          ImageConstants.affordablepricing,
          width: 2.w,
        ),
        SizedBox(width: 1.w),
        GlobalText(
          text: text,
          fontSize: 8.sp,
          color: Colors.black, // Purple text
          fontWeight: FontWeight.w500,
        ),
      ],
    );
  }
}

Widget _mostbooked(
  String text,
) {
  return Row(
    mainAxisSize: MainAxisSize.min,
    children: [
      Image.asset(
        ImageConstants.mostbooked,
        width: 2.w,
      ),
      SizedBox(width: 1.w),
      GlobalText(
        text: text,
        fontSize: 8.sp,
        color: Colors.black, // Purple text
        fontWeight: FontWeight.w500,
      ),
    ],
  );
}
