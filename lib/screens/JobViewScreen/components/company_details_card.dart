import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:sizer/sizer.dart';

import '../../../components/text/text_widget.dart';
import '../../../constants/image_constants.dart';
import '../../../constants/theme_constants.dart';

class CompanyDetailsCard extends StatelessWidget {
  final String imageUrl, companyName, industryType, orgSize, address;
  const CompanyDetailsCard(
      {super.key,
      required this.imageUrl,
      required this.companyName,
      required this.industryType,
      required this.orgSize,
      required this.address});

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
          border: Border.all(width: 0.05.w, color: ThemeConstants.greytext),
          color: ThemeConstants.whiteBackgroundCLR,
          borderRadius: BorderRadius.circular(1.5.h),
          boxShadow: [ThemeConstants.customBoxShadow]),
      child: Padding(
        padding: EdgeInsets.symmetric(horizontal: 3.5.w, vertical: 2.3.h),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Image.asset(
                  imageUrl,
                  height: 3.1.h,
                ),
                SizedBox(
                  width: 3.8.w,
                ),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    GlobalText(
                      text: "Name",
                      style: GoogleFonts.inter(
                          fontSize: 10.sp,
                          color: ThemeConstants.greytext,
                          fontWeight: FontWeight.w400),
                    ),
                    SizedBox(
                      height: 1.2.h,
                    ),
                    GlobalText(
                      overflow: TextOverflow.ellipsis,
                      maxLines: 2,
                      text: companyName,
                      style: GoogleFonts.inter(
                          fontSize: 10.sp,
                          color: ThemeConstants.blackColor,
                          fontWeight: FontWeight.w600),
                    ),
                  ],
                ),
              ],
            ),

            //industry type
            SizedBox(
              height: 1.5.h,
            ),
            Row(
              children: [
                Image.asset(
                  ImageConstants.industryTypeIcon,
                  height: 3.1.h,
                ),
                SizedBox(
                  width: 3.8.w,
                ),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    GlobalText(
                      text: "Industry type",
                      style: GoogleFonts.inter(
                          fontSize: 10.sp,
                          color: ThemeConstants.greytext,
                          fontWeight: FontWeight.w400),
                    ),
                    SizedBox(
                      height: 1.2.h,
                    ),
                    GlobalText(
                      overflow: TextOverflow.ellipsis,
                      maxLines: 2,
                      text: industryType,
                      style: GoogleFonts.inter(
                          fontSize: 10.sp,
                          color: ThemeConstants.blackColor,
                          fontWeight: FontWeight.w600),
                    ),
                  ],
                ),
              ],
            ),

            //organization size
            SizedBox(
              height: 1.5.h,
            ),
            Row(
              children: [
                Image.asset(
                  ImageConstants.vaccanyPersons,
                  height: 3.1.h,
                ),
                SizedBox(
                  width: 3.8.w,
                ),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    GlobalText(
                      text: "Organisation Size",
                      style: GoogleFonts.inter(
                          fontSize: 10.sp,
                          color: ThemeConstants.greytext,
                          fontWeight: FontWeight.w400),
                    ),
                    SizedBox(
                      height: 1.2.h,
                    ),
                    GlobalText(
                      overflow: TextOverflow.ellipsis,
                      maxLines: 2,
                      text: orgSize,
                      style: GoogleFonts.inter(
                          fontSize: 10.sp,
                          color: ThemeConstants.blackColor,
                          fontWeight: FontWeight.w600),
                    ),
                  ],
                ),
              ],
            ),

            //Company address
            SizedBox(
              height: 1.5.h,
            ),
            Row(
              children: [
                Image.asset(
                  ImageConstants.loactionCheck,
                  height: 3.1.h,
                ),
                SizedBox(
                  width: 3.8.w,
                ),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    GlobalText(
                      text: "Company Address",
                      style: GoogleFonts.inter(
                          fontSize: 10.sp,
                          color: ThemeConstants.greytext,
                          fontWeight: FontWeight.w400),
                    ),
                    SizedBox(
                      height: 1.2.h,
                    ),
                    GlobalText(
                      overflow: TextOverflow.ellipsis,
                      maxLines: 2,
                      text: address,
                      style: GoogleFonts.inter(
                          fontSize: 10.sp,
                          color: ThemeConstants.blackColor,
                          fontWeight: FontWeight.w600),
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
