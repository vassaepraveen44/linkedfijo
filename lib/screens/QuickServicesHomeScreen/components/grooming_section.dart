import 'package:flutter/material.dart';
import 'package:sizer/sizer.dart';
import '../../../components/text/text_widget.dart';

class GroomingImageCard extends StatelessWidget {
  final String imagePath;
  final String title;

  const GroomingImageCard({
    Key? key,
    required this.imagePath,
    required this.title,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.only(right: 3.w),
      child: SizedBox(
        width: 38.w,
        height: 20.h,
        child: ClipRRect(
          borderRadius: BorderRadius.only(
            topRight: Radius.circular(6.w),
            bottomLeft: Radius.circular(20),
          ),
          child: Stack(
            children: [
              // Background image
              Image.network(
                imagePath,
                width: double.infinity,
                height: double.infinity,
                fit: BoxFit.cover,
              ),

              // Gradient background for the text at the top
              Positioned(
                top: 0,
                left: 0,
                right: 0,
                child: Container(
                  padding: EdgeInsets.symmetric(vertical: 1.h),
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      begin: Alignment.topCenter,
                      end: Alignment.bottomCenter,
                      colors: [
                        Colors.black.withOpacity(0.6),
                        Colors.transparent,
                      ],
                    ),
                  ),
                  child: Center(
                    child: GlobalText(
                      text: title,
                      fontSize: 9.sp,
                      fontWeight: FontWeight.w600,
                      color: Colors.white,
                    ),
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
