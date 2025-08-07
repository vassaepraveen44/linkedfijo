import 'package:flutter/material.dart';
import 'package:flutter_starter_kit/components/text/gradient_text_widget.dart';
import 'package:flutter_starter_kit/components/text/text_widget.dart';
import 'package:flutter_starter_kit/constants/image_constants.dart';
import 'package:flutter_starter_kit/constants/theme_constants.dart';
import 'package:sizer/sizer.dart';

class JobPreferencesCard extends StatelessWidget {
  final List<String> preferences;
  final VoidCallback onEditTap;

  const JobPreferencesCard({
    super.key,
    required this.preferences,
    required this.onEditTap,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      decoration: ThemeConstants.gradientBorderDecoration,
      child: Padding(
        padding: const EdgeInsets.all(12.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              padding: EdgeInsets.symmetric(horizontal: 4.w, vertical: 1.h),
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
                    text: "Job Preferences",
                    fontSize: 11.sp,
                    fontWeight: FontWeight.w600,
                  ),
                  GestureDetector(
                    onTap: onEditTap,
                    child: Row(
                      children: [
                        Image.asset(
                          ImageConstants.editIcon,
                          height: 1.h,
                        ),
                        SizedBox(width: 0.5.w),
                        GradientText(
                          text: "Edit",
                          fontSize: 9.sp,
                          fontWeight: FontWeight.w500,
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
            SizedBox(height: 1.5.h),
            Wrap(
              spacing: 2.w,
              runSpacing: 1.h,
              children: preferences
                  .map((preference) => _buildPreferenceChip(preference))
                  .toList(),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildPreferenceChip(String preference) {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 3.w, vertical: 0.4.h),
      decoration: BoxDecoration(
        color: Colors.transparent,
        borderRadius: BorderRadius.circular(10),
        border: Border.all(
          color: ThemeConstants.greytext,
          width: 1,
        ),
      ),
      child: GlobalText(
        text: preference,
        fontSize: 9.sp,
        color: ThemeConstants.greytext,
        fontWeight: FontWeight.w400,
      ),
    );
  }
}
