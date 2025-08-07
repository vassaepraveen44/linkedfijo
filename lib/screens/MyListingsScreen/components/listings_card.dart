import 'package:flutter/material.dart';
import 'package:flutter_starter_kit/components/text/text_widget.dart';
import 'package:flutter_starter_kit/constants/image_constants.dart';
import 'package:flutter_starter_kit/constants/theme_constants.dart';
import 'package:sizer/sizer.dart';

class ListingsCard extends StatelessWidget {
  final String imageUrl, mainTitle, locationName, priceAmount, postedDate;
  final VoidCallback editTap;
  const ListingsCard(
      {super.key,
      required this.imageUrl,
      required this.mainTitle,
      required this.locationName,
      required this.priceAmount,
      required this.postedDate,
      required this.editTap});

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 19.1.h,
      decoration: BoxDecoration(
          color: ThemeConstants.whiteBackgroundCLR,
          borderRadius: BorderRadius.circular(8),
          boxShadow: [ThemeConstants.customBoxShadow]),
      child: Padding(
        padding: EdgeInsets.symmetric(horizontal: 2.1.w, vertical: 1.2.h),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              width: 26.1.w,
              decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(8),
                  image: DecorationImage(
                      image: AssetImage(imageUrl), fit: BoxFit.fill)),
            ),
            SizedBox(
              width: 1.9.w,
            ),
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    SizedBox(
                      width: 40.1.w,
                      child: GlobalText(
                        overflow: TextOverflow.ellipsis,
                        maxLines: 2,
                        text: mainTitle,
                        fontSize: 10.sp,
                        color: ThemeConstants.blackColor,
                        fontWeight: FontWeight.w500,
                      ),
                    ),

//edit
                    SizedBox(
                      width: 11.1.w,
                    ),
                    GestureDetector(
                      onTap: editTap,
                      child: Align(
                        alignment: Alignment.centerRight,
                        child: Row(
                          children: [
                            Image.asset(
                              ImageConstants.editIcon,
                              height: 1.5.h,
                            ),
                            GlobalText(
                              text: "Edit",
                              fontSize: 9.sp,
                              color: ThemeConstants.primary,
                              fontWeight: FontWeight.w500,
                            ),
                          ],
                        ),
                      ),
                    ),
                  ],
                ),

                //location
                Padding(
                  padding:
                      EdgeInsets.symmetric(horizontal: 0.3.w, vertical: 1.1.h),
                  child: Row(
                    children: [
                      Icon(
                        Icons.location_on_outlined,
                        size: 2.0.h,
                        color: ThemeConstants.greytext,
                      ),
                      SizedBox(
                        width: 40.1.w,
                        child: GlobalText(
                          text: locationName,
                          fontSize: 8.sp,
                          maxLines: 2,
                          overflow: TextOverflow.ellipsis,
                          fontWeight: FontWeight.w400,
                          color: ThemeConstants.greytext,
                        ),
                      ),
                    ],
                  ),
                ),
                //amount
                Padding(
                  padding:
                      EdgeInsets.symmetric(horizontal: 1.5.w, vertical: 1.1.h),
                  child: GlobalText(
                    text: priceAmount,
                    fontSize: 9.sp,
                    fontWeight: FontWeight.w400,
                    color: ThemeConstants.primaryColorLight,
                  ),
                ),
                //posted
                Padding(
                  padding:
                      EdgeInsets.symmetric(horizontal: 1.9.w, vertical: 1.1.h),
                  child: GlobalText(
                    text: postedDate,
                    fontSize: 8.sp,
                    fontWeight: FontWeight.w400,
                    color: ThemeConstants.greytext,
                  ),
                ),
              ],
            )
          ],
        ),
      ),
    );
  }
}
