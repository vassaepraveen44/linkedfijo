import 'package:flutter/material.dart';
import 'package:flutter_starter_kit/components/text/text_widget.dart';
import 'package:flutter_starter_kit/constants/image_constants.dart';
import 'package:flutter_starter_kit/constants/theme_constants.dart';
import 'package:sizer/sizer.dart';

class PrefrenceOptionCard extends StatelessWidget {
  final String prefrenceText;
  final VoidCallback addtap;
  final bool isupload;
  const PrefrenceOptionCard(
      {super.key,
      required this.prefrenceText,
      required this.addtap,
      required this.isupload});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: addtap,
      child: Container(
        decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(12),
            color: ThemeConstants.whiteBackgroundCLR,
            boxShadow: [ThemeConstants.customBoxShadow]),
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: 2.5.w, vertical: 2.5.h),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              GlobalText(
                text: prefrenceText,
                fontSize: 9.sp,
                fontWeight: FontWeight.w600,
              ),
              isupload
                  ? Row(
                      // crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Image.asset(
                          ImageConstants.uploadingIcon,
                          height: 2.1.h,
                        ),
                        SizedBox(
                          width: 1.2.w,
                        ),
                        GlobalText(
                          text: "Upload",
                          fontSize: 9.sp,
                          fontWeight: FontWeight.w500,
                          color: ThemeConstants.addingColor,
                        ),
                      ],
                    )
                  : Row(
                      // crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Image.asset(
                          ImageConstants.addingIcon,
                          height: 2.1.h,
                        ),
                        SizedBox(
                          width: 1.2.w,
                        ),
                        GlobalText(
                          text: "Add",
                          fontSize: 9.sp,
                          fontWeight: FontWeight.w500,
                          color: ThemeConstants.addingColor,
                        ),
                      ],
                    )
            ],
          ),
        ),
      ),
    );
  }
}
