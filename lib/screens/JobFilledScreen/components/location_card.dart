import 'package:flutter/material.dart';
import 'package:flutter_starter_kit/components/text/gradient_text_widget.dart';
import 'package:flutter_starter_kit/components/text/text_widget.dart';
import 'package:flutter_starter_kit/constants/image_constants.dart';
import 'package:flutter_starter_kit/constants/theme_constants.dart';
import 'package:sizer/sizer.dart';

class LocationCard extends StatelessWidget {

  final String landmark;
  final String city;
  final String state;
  final String pincode;
  final String country;
  final VoidCallback onEditTap;

  const LocationCard({
    super.key,
  
    required this.landmark,
    required this.city,
    required this.state,
    required this.pincode,
    required this.country,
    required this.onEditTap,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      decoration: ThemeConstants.gradientBorderDecoration,
      child: Padding(
        padding: EdgeInsets.all(12.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              padding: EdgeInsets.symmetric(
                  horizontal: 4.w, vertical: 1.h), // Reduced padding
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(12),
                boxShadow: [
                  BoxShadow(
                    color: Colors.grey.withOpacity(0.1),
                    spreadRadius: 1,
                    blurRadius: 4,
                    offset: const Offset(0, 2),
                  ),
                ],
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  GlobalText(
                    text: 'Location',
                    fontSize: 11.sp, // Reduced from 11.sp
                    fontWeight: FontWeight.w600,
                  ),
                  GestureDetector(
                    onTap: onEditTap,
                    child: Row(
                      children: [
                        Image.asset(
                          ImageConstants.editIcon,
                          height: 1.h, // Reduced from 1.2.h
                        ),
                        SizedBox(width: 0.5.w),
                        GradientText(
                          text: "Edit",
                          fontSize: 9.sp, // Reduced from 9.sp
                          fontWeight: FontWeight.w500,
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
            SizedBox(height: 1.h),
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          GlobalText(
                            text: landmark,
                            color: Colors.grey[600],
                            fontSize: 9.sp,
                            fontWeight: FontWeight.w500,
                          ),
                        ],
                      ),
                    ),
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.end,
                      children: [
                        Text(
                          city,
                          style: TextStyle(
                            fontSize: 10.sp, // Reduced from 12.sp
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                        Text(
                          state,
                          style: TextStyle(
                            fontSize: 9.sp, // Reduced from 11.sp
                            color: Colors.grey[600],
                          ),
                        ),
                        Text(
                          pincode,
                          style: TextStyle(
                            fontSize: 9.sp, // Reduced from 11.sp
                            color: Colors.grey[600],
                          ),
                        ),
                        Text(
                          country,
                          style: TextStyle(
                            fontSize: 9.sp, // Reduced from 11.sp
                            color: Colors.grey[600],
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
