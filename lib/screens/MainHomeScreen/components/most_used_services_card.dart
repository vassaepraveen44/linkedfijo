import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:sizer/sizer.dart';

import '../../../constants/theme_constants.dart';
import '../../../components/text/text_widget.dart';

class MostUsedServices extends StatelessWidget {
  /// The asset path for the top image.
  final String imageAsset;

  /// The title text to display (for example, a professional's name or service type).
  final String title;

  /// The rating value (e.g., 4.9).
  final double rating;

  /// The rating count or additional info (e.g., "19k").
  final String ratingCount;

  const MostUsedServices({
    Key? key,
    required this.imageAsset,
    required this.title,
    required this.rating,
    required this.ratingCount,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(8.0),
      child: Container(
        width: 35.w,
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(12),
          boxShadow: const [
            BoxShadow(
              color: Colors.black12,
              blurRadius: 6,
              offset: Offset(0, 3),
            ),
          ],
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Top image.
            Padding(
              padding: const EdgeInsets.all(8.0),
              child: ClipRRect(
                borderRadius: BorderRadius.circular(10),
                child: CachedNetworkImage(
                  imageUrl: imageAsset,
                  width: double.infinity,
                  height: 13.h,
                  fit: BoxFit.cover,
                  placeholder: (context, url) => Center(
                    child: CircularProgressIndicator(),
                  ),
                  errorWidget: (context, url, error) => Icon(Icons.error),
                ),
              ),
            ),
            // Padding(
            //   padding: const EdgeInsets.all(8.0),
            //   child: ClipRRect(
            //     borderRadius: BorderRadius.circular(10),
            //     child: Image.network(
            //       imageAsset,
            //       width: double.infinity,
            //       height: 13.h,
            //       fit: BoxFit.cover,
            //     ),
            //   ),
            // ),
            // Spacing below image.
            SizedBox(height: 1.h),
            // Text and rating information.
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 8.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Display title text using GlobalText.
                  GlobalText(
                    overflow: TextOverflow.ellipsis,
                    maxLines: 2,
                    text: title,
                    fontSize: 9.sp,
                    color: Colors.blue.shade700,
                  ),
                  SizedBox(height: 1.h),
                  // Rating row.
                  Row(
                    children: [
                      Icon(
                        Icons.star,
                        color: Colors.amber,
                        size: 1.6.h,
                      ),
                      SizedBox(width: 1.w),
                      // Display rating text dynamically.
                      GlobalText(
                        text: '$rating($ratingCount)',
                        fontSize: 8.sp,
                        color: ThemeConstants.secondaryTextColorLight,
                      ),
                    ],
                  ),
                ],
              ),
            ),
            // SizedBox(height: 1.5.h),
          ],
        ),
      ),
    );
  }
}
