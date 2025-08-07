import 'package:flutter/material.dart';
import 'package:flutter_starter_kit/components/text/text_widget.dart';
import 'package:flutter_starter_kit/constants/image_constants.dart';
import 'package:flutter_starter_kit/constants/theme_constants.dart';
import 'package:gradient_borders/gradient_borders.dart';
import 'package:sizer/sizer.dart';

class JobOptionCard extends StatelessWidget {
  final String title;
  final String subtitle;
  final String imagePath;
  final VoidCallback onTap;

  const JobOptionCard({
    Key? key,
    required this.title,
    required this.subtitle,
    required this.imagePath,
    required this.onTap,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(4.w),
      child: Stack(
        children: [
          Padding(
            padding: EdgeInsets.symmetric(horizontal: 4.w, vertical: 3.w),
            child: Container(
              height: 16.h,
              padding: EdgeInsets.symmetric(horizontal: 4.w, vertical: 0.h),
              decoration: BoxDecoration(
                  color: const Color(0xFFF7F4FF),
                  borderRadius: BorderRadius.circular(4.w),
                  border: const GradientBoxBorder(
                      gradient: ThemeConstants.kAppGradient)),
              child: Row(
                children: [
                  Image.asset(
                    height: 9.h,
                    width: 30.w,
                    imagePath,
                  ),
                  SizedBox(width: 6.w),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        GlobalText(
                            text: title,
                            fontSize: 14.sp,
                            fontWeight: FontWeight.w600,
                            color: ThemeConstants.primary),
                        SizedBox(height: 0.5.h),
                        GlobalText(
                          text: subtitle,
                          fontSize: 9.sp,
                          color: ThemeConstants.greytext,
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
          Positioned(
            right: 2.w,
            top: 15.h,
            bottom: 0,
            child: Image.asset(
              ImageConstants.forwardarrow,
            ),
          ),
        ],
      ),
    );
  }
}
