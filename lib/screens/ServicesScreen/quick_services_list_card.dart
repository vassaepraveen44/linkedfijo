import 'package:flutter/material.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter_starter_kit/constants/image_constants.dart';
import 'package:flutter_starter_kit/constants/theme_constants.dart';
import 'package:sizer/sizer.dart';
import '../../components/text/text_widget.dart';

class QuickServicesListCard extends StatelessWidget {
  final String title;
  final String rating;
  final String providers;
  final String imageUrl; // Added new parameter

  const QuickServicesListCard({
    Key? key,
    this.title = 'Data Entry',
    this.rating = '4.2',
    this.providers = '450 Providers',
    required this.imageUrl, // Make it required
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16.0),
        border: Border.all(
          color: Colors.grey.withOpacity(0.2),
          width: 1.5,
        ),
        boxShadow: const [ThemeConstants.customBoxShadow],
      ),
      child: Padding(
        padding: EdgeInsets.all(3.w),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisSize: MainAxisSize.min,
          children: [
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Replaced Image.asset with CachedNetworkImage
                Center(
                  child: CachedNetworkImage(
                    imageUrl: imageUrl,
                    width: 8.w,
                    height: 8.w,
                    placeholder: (context, url) => SizedBox(
                      width: 8.w,
                      height: 8.w,
                      child: const Center(
                        child: CircularProgressIndicator(
                          strokeWidth: 2,
                        ),
                      ),
                    ),
                    errorWidget: (context, url, error) => Image.asset(
                      ImageConstants.dataentry,
                      width: 8.w,
                      height: 8.w,
                    ),
                  ),
                ),
                SizedBox(width: 3.w),
                Expanded(
                  child: GlobalText(
                    text: title,
                    maxLines: 2,
                    color: Colors.black,
                    fontSize: 10.sp,
                    fontWeight: FontWeight.w600,
                    // overflow: TextOverflow.ellipsis,
                  ),
                ),
              ],
            ),
            SizedBox(height: 3.h),
            Row(
              children: [
                SizedBox(width: 1.w),
                Image.asset(
                  ImageConstants.ratings,
                  width: 4.w,
                  height: 4.w,
                ),
                SizedBox(width: 1.w),
                GlobalText(
                  text: rating,
                  color: Colors.black,
                  fontSize: 9.sp,
                  fontWeight: FontWeight.w600,
                  overflow: TextOverflow.ellipsis,
                ),
                SizedBox(width: 1.5.w),
                Expanded(
                  child: GlobalText(
                    text: '($providers)',
                    fontSize: 8.sp,
                    color: Colors.grey[600],
                    fontWeight: FontWeight.w400,
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
