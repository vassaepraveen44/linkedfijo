import 'package:flutter/material.dart';
import 'package:flutter_starter_kit/components/text/text_widget.dart';
import 'package:flutter_starter_kit/constants/image_constants.dart';
import 'package:flutter_starter_kit/constants/theme_constants.dart';
import 'package:flutter_starter_kit/screens/DomesticJobCategoriesScreen/domestic_job_categories_screen.dart';
import 'package:get/get.dart';
import 'package:sizer/sizer.dart';

import '../../../components/text/gradient_text_widget.dart';

class RecruiterProfileCard extends StatelessWidget {
  final String imageUrl, companyTitle, subTitle;
  final VoidCallback editTap;
  final String typeOne, typeTwo, typeThree, typeFour;
  final String description;
  final String valueOne, valueTwo, valueThree, valueFour;
  final bool isHeadings;
  final String recuritTitle;
  const RecruiterProfileCard(
      {super.key,
      required this.imageUrl,
      required this.companyTitle,
      required this.subTitle,
      required this.editTap,
      required this.typeOne,
      required this.typeTwo,
      required this.typeThree,
      required this.typeFour,
      required this.description,
      required this.valueOne,
      required this.valueTwo,
      required this.valueThree,
      required this.valueFour,
      required this.isHeadings,
      required this.recuritTitle});

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
          color: ThemeConstants.whiteBackgroundCLR,
          borderRadius: BorderRadius.circular(8),
          boxShadow: [ThemeConstants.customBoxShadow]),
      child: Padding(
        padding: EdgeInsets.symmetric(horizontal: 3.2.w, vertical: 3.2.h),
        child: Column(
          children: [
            isHeadings
                ? Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Row(
                        children: [
                          CircleAvatar(
                            radius: 35,
                            backgroundImage: AssetImage(imageUrl),
                          ),
                          SizedBox(
                            width: 0.8.w,
                          ),
                          Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              SizedBox(
                                width: 60.0.w,
                                child: GlobalText(
                                  text: companyTitle,
                                  color: ThemeConstants.blackColor,
                                  maxLines: 1,
                                  fontSize: 11.sp,
                                  fontWeight: FontWeight.w600,
                                ),
                              ),
                              GlobalText(
                                text: "“${subTitle}”",
                                color: ThemeConstants.greytext,
                                fontSize: 8.sp,
                                maxLines: 1,
                                fontWeight: FontWeight.w400,
                              ),
                            ],
                          ),
                        ],
                      ),

                      // edit Row
                      Padding(
                        padding: EdgeInsets.only(bottom: 2.1.h),
                        child: Row(
                          children: [
                            GestureDetector(
                              onTap: editTap,
                              child: Row(
                                children: [
                                  Image.asset(
                                    ImageConstants.editIcon,
                                    height: 1.2.h,
                                  ),
                                  SizedBox(width: 0.8.w),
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
                      )
                    ],
                  )
                : Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Container(),
                      Center(
                        child: GlobalText(
                          text: recuritTitle,
                          textAlign: TextAlign.center,
                          color: ThemeConstants.blackColor,
                          maxLines: 1,
                          fontSize: 11.sp,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                      Row(
                        children: [
                          GestureDetector(
                            onTap: editTap,
                            child: Row(
                              children: [
                                Image.asset(
                                  ImageConstants.editIcon,
                                  height: 1.2.h,
                                ),
                                SizedBox(width: 0.8.w),
                                GradientText(
                                  text: "Edit",
                                  fontSize: 9.sp,
                                  fontWeight: FontWeight.w500,
                                ),
                              ],
                            ),
                          ),
                        ],
                      )
                    ],
                  ),
            SizedBox(
              height: 2.1.h,
            ),
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                GlobalText(
                  text: "Industry: ",
                  fontSize: 10.sp,
                  color: ThemeConstants.blackColor,
                  fontWeight: FontWeight.w500,
                ),
                SizedBox(
                  width: 60.0.w,
                  child: GlobalText(
                    textAlign: TextAlign.start,
                    text: "Information Technology",
                    maxLines: 2,
                    fontSize: 10.sp,
                    color: ThemeConstants.greytext,
                    fontWeight: FontWeight.w400,
                  ),
                )
              ],
            ),
            SizedBox(
              height: 1.2.h,
            ),
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                GlobalText(
                  text: "Loaction: ",
                  fontSize: 10.sp,
                  color: ThemeConstants.blackColor,
                  fontWeight: FontWeight.w500,
                ),
                SizedBox(
                  width: 60.0.w,
                  child: GlobalText(
                    textAlign: TextAlign.start,
                    text: "Madhapur, Hyderabad",
                    maxLines: 2,
                    fontSize: 10.sp,
                    color: ThemeConstants.greytext,
                    fontWeight: FontWeight.w400,
                  ),
                )
              ],
            ),
            //year established
            SizedBox(
              height: 1.2.h,
            ),
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                GlobalText(
                  text: "Year Established: ",
                  fontSize: 10.sp,
                  color: ThemeConstants.blackColor,
                  fontWeight: FontWeight.w500,
                ),
                GlobalText(
                  textAlign: TextAlign.start,
                  text: "2010",
                  maxLines: 2,
                  fontSize: 10.sp,
                  color: ThemeConstants.greytext,
                  fontWeight: FontWeight.w400,
                )
              ],
            ),
            //company
            SizedBox(
              height: 1.2.h,
            ),
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                GlobalText(
                  text: "Company Size: ",
                  fontSize: 10.sp,
                  color: ThemeConstants.blackColor,
                  fontWeight: FontWeight.w500,
                ),
                GlobalText(
                  textAlign: TextAlign.start,
                  text: "500+ Employees",
                  maxLines: 2,
                  fontSize: 10.sp,
                  color: ThemeConstants.greytext,
                  fontWeight: FontWeight.w400,
                )
              ],
            ),
            SizedBox(
              height: 2.1.h,
            ),
            isHeadings
                ? GlobalText(
                    text: "About Company".tr,
                    fontSize: 10.sp,
                    color: ThemeConstants.blackColor,
                    fontWeight: FontWeight.w500,
                  )
                : const SizedBox.shrink(),
            SizedBox(
              height: 1.1.h,
            ),
            GlobalText(
              text:
                  "XYZ Technologies is a leading provider of cutting-edge software solutions, helping businesses across the globe optimize operations through innovative technology. We specialize in cloud computing, artificial intelligence, and cybersecurity services. Our mission is to drive digital transformation and deliver scalable, efficient solutions that meet the evolving needs of the modern business world.",
              fontSize: 9.sp,
              color: ThemeConstants.greytext,
              fontWeight: FontWeight.w400,
            ),
          ],
        ),
      ),
    );
  }
}
