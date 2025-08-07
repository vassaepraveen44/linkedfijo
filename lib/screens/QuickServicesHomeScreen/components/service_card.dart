import 'package:flutter/material.dart';
import 'package:flutter_starter_kit/components/text/text_widget.dart';
import 'package:sizer/sizer.dart';

class ServiceCardd extends StatelessWidget {
  final String iconPath;
  final String title;
  final String jobCount;
  final double rating;
  final String starIconPath;
  final MainAxisAlignment ratingAlignment; // New parameter for alignment

  const ServiceCardd({
    super.key,
    required this.iconPath,
    required this.title,
    required this.jobCount,
    required this.rating,
    required this.starIconPath,
    this.ratingAlignment = MainAxisAlignment.start, // Default to left alignment
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        SizedBox(height: 2.h),
        Center(
          child: SizedBox(
            height: 4.h,
            width: 4.h,
            child: Image.network(iconPath),
          ),
        ),
        Padding(
          padding: EdgeInsets.only(left: 10.w, top: 1.h),
          child: GlobalText(
            text: title,
            fontSize: 9.sp,
            fontWeight: FontWeight.bold,
          ),
        ),
        SizedBox(height: 1.h),
        Padding(
          padding: EdgeInsets.only(left: 12.w),
          child: GlobalText(
            text: "$jobCount",
            fontSize: 7.sp,
          ),
        ),
        SizedBox(height: 1.h),
        Padding(
          padding: EdgeInsets.only(left: 6.w, right: 4.w),
          child: Row(
            mainAxisAlignment: ratingAlignment, // Dynamic alignment
            children: [
              Padding(
                padding: EdgeInsets.only(bottom: 0.1.h),
                child: SizedBox(
                  width: 12.w,
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.start,
                    children: [
                      SizedBox(
                        height: 2.h,
                        width: 2.h,
                        child: Image.asset(starIconPath),
                      ),
                      SizedBox(width: 0.5.w),
                      GlobalText(
                        text: rating.toString(),
                        fontSize: 7.sp,
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}
