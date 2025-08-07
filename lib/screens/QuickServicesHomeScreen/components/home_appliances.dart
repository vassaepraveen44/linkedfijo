import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:sizer/sizer.dart';
import '../../../components/text/text_widget.dart';

class HomeAppliances extends StatelessWidget {
  final String imagePath;
  final String title;

  const HomeAppliances({
    Key? key,
    required this.imagePath,
    required this.title,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(8.0),
      child: SizedBox(
        width: 38.w, // Increased width
        child: ClipRRect(
          borderRadius: BorderRadius.circular(5.w),
          child: Stack(
            children: [
              CachedNetworkImage(
                imageUrl: imagePath,
                height: 18.h,
                width: 38.w,
                fit: BoxFit.cover,
                placeholder: (context, url) => Container(
                  color: Colors.grey[200],
                  child: const Center(
                    child: CircularProgressIndicator(),
                  ),
                ),
                errorWidget: (context, url, error) => Container(
                  color: Colors.grey[300],
                  child: const Icon(
                    Icons.error_outline,
                    color: Colors.grey,
                  ),
                ),
              ),
              // Image.network(
              //   imagePath,
              //   width: 38.w, // Match the container width
              //   height: 18.h, // Reduced height
              //   fit: BoxFit.cover,
              // ),
              Positioned(
                bottom: 0,
                left: 0,
                right: 0,
                child: Container(
                  height: 4.h, // Adjusted gradient height
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      begin: Alignment.topCenter,
                      end: Alignment.bottomCenter,
                      colors: [
                        Colors.transparent,
                        Colors.black.withOpacity(0.9),
                      ],
                    ),
                    borderRadius: BorderRadius.vertical(
                      bottom: Radius.circular(5.w),
                    ),
                  ),
                ),
              ),
              Positioned(
                bottom: 0.7.h,
                left: 0,
                right: 0,
                child: Center(
                  child: GlobalText(
                    text: title,
                    fontSize: 8.sp,
                    fontWeight: FontWeight.w500,
                    color: Colors.white,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
