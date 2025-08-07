import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:sizer/sizer.dart';
import '../../../components/text/text_widget.dart';

class MakeupImageCard extends StatelessWidget {
  /// Path or URL to the image (e.g., asset or network).
  final String imagePath;

  /// Caption or title text to display at the bottom of the image.
  final String title;

  const MakeupImageCard({
    Key? key,
    required this.imagePath,
    required this.title,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    // Use MediaQuery to define a finite width
    final screenWidth = MediaQuery.of(context).size.width;

    return Padding(
      padding: const EdgeInsets.all(8.0),
      child: SizedBox(
        // Provide explicit sizing to the whole component
        // height: 10.h,
        width: 32.w,
        child: ClipRRect(
          // Creates an arched shape at the top
          borderRadius: const BorderRadius.only(
            topLeft: Radius.circular(100.0),
            topRight: Radius.circular(100.0),
          ),
          child: Stack(
            children: [
              // The main image

              // CachedNetworkImage(
              //   imageUrl: screenWidth.toString(),
              //   width: double.infinity,
              //   height: 20.h,
              //   fit: BoxFit.cover,
              //   placeholder: (context, url) => Center(
              //     child: CircularProgressIndicator(),
              //   ),
              //   errorWidget: (context, url, error) => Icon(Icons.error),
              // ),
              Image.network(
                imagePath,
                width: screenWidth,
                height: 20.h,
                fit: BoxFit.cover,
              ),
              // Text label positioned near the bottom
              Positioned(
                bottom: 0,
                left: 0,
                right: 0,
                child: Container(
                  height: 9.h, // Adjust the height of the gradient
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      begin: Alignment.topCenter,
                      end: Alignment.bottomCenter,
                      colors: [
                        Colors.transparent, // Start with transparent
                        Colors.black.withOpacity(0.9), // Fade to black
                      ],
                    ),
                    borderRadius: const BorderRadius.only(
                      bottomLeft: Radius.circular(5),
                      bottomRight: Radius.circular(5),
                    ),
                  ),
                ),
              ),
              Positioned(
                bottom: 1.h,
                left: 0,
                right: 0,
                child: Center(
                  child: GlobalText(
                    text: title,
                    fontSize: 10.sp,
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
