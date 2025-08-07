import 'package:flutter/material.dart';
import 'package:flutter_starter_kit/components/text/text_widget.dart';
import 'package:flutter_starter_kit/constants/image_constants.dart';
import 'package:flutter_starter_kit/constants/theme_constants.dart';
import 'package:get/get.dart';
import 'package:sizer/sizer.dart';

class RecentListingCard extends StatefulWidget {
  final String mainTitle,
      locationName,
      imageUrl,
      priceAmount,
      restuarntSpclType,
      estYear,
      capacityNum,
      sizeofResturant;
  final VoidCallback bookMarkTap;

  const RecentListingCard({
    super.key,
    required this.mainTitle,
    required this.locationName,
    required this.priceAmount,
    required this.restuarntSpclType,
    required this.estYear,
    required this.capacityNum,
    required this.sizeofResturant,
    required this.imageUrl,
    required this.bookMarkTap,
  });

  @override
  State<RecentListingCard> createState() => _RecentListingCardState();
}

class _RecentListingCardState extends State<RecentListingCard> {
  bool isBookmark = false;
  @override
  Widget build(BuildContext context) {
    return Container(
      height: 37.2.h,
      decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(15),
          color: Colors.white,
          border: Border.all(width: 0.2.w, color: ThemeConstants.primary)),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          //image and bookmark
          Container(
            decoration: BoxDecoration(
                borderRadius: const BorderRadius.only(
                    topLeft: Radius.circular(15),
                    topRight: Radius.circular(15)),
                image: DecorationImage(
                    image: AssetImage(widget.imageUrl), fit: BoxFit.cover)),
            width: 130.w,
            height: 20.1.h,
            child: Row(
              mainAxisAlignment: MainAxisAlignment.end,
              children: [
                InkWell(
                  onTap: () => setState(() => isBookmark = !isBookmark),
                  child: Padding(
                    padding: EdgeInsets.only(bottom: 13.1.h, right: 3.1.w),
                    child: isBookmark
                        ? ShaderMask(
                            shaderCallback: (Rect bounds) {
                              return ThemeConstants.kAppGradient
                                  .createShader(bounds);
                            },
                            child: Icon(
                              Icons.bookmark,
                              size: 3.h,
                              color: Colors.white,
                            ),
                          )
                        : Icon(
                            Icons.bookmark_outline,
                            color: ThemeConstants.whiteBackgroundCLR,
                            size: 3.h,
                          ),
                  ),
                ),
              ],
            ),
          ),
          SizedBox(
            height: 1.9.h,
          ),
          Padding(
            padding: EdgeInsets.symmetric(horizontal: 2.3.w),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                SizedBox(
                  width: 60.1.w,
                  child: GlobalText(
                    text: widget.mainTitle,
                    fontSize: 9.sp,
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                    fontWeight: FontWeight.w600,
                    color: ThemeConstants.blackColor,
                  ),
                ),
                GlobalText(
                  text: widget.priceAmount,
                  fontSize: 9.sp,
                  fontWeight: FontWeight.w400,
                  color: ThemeConstants.primaryColorLight,
                ),
              ],
            ),
          ),
          SizedBox(
            height: 1.1.h,
          ),
          Padding(
            padding: EdgeInsets.symmetric(horizontal: 2.3.w),
            child: Row(
              children: [
                Icon(
                  Icons.location_on_outlined,
                  size: 2.5.h,
                  color: ThemeConstants.greytext,
                ),
                SizedBox(
                  width: 60.1.w,
                  child: GlobalText(
                    text: widget.locationName,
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
          SizedBox(
            height: 1.2.h,
          ),
          Padding(
            padding: EdgeInsets.symmetric(horizontal: 2.5.w),
            child: SizedBox(
              width: 100.1.w,
              child: GlobalText(
                text: widget.restuarntSpclType,
                fontSize: 8.sp,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                fontWeight: FontWeight.w400,
                color: ThemeConstants.greytext,
              ),
            ),
          ),
          SizedBox(
            height: 2.1.h,
          ),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: [
              Row(
                children: [
                  GlobalText(
                    text: "Est year : ",
                    fontSize: 8.sp,
                    fontWeight: FontWeight.w400,
                    color: ThemeConstants.greytext,
                  ),
                  GlobalText(
                    text: widget.estYear,
                    fontSize: 8.sp,
                    fontWeight: FontWeight.w500,
                    color: ThemeConstants.blackColor,
                  )
                ],
              ),

              //seating capacity
              Row(
                children: [
                  GlobalText(
                    text: "Seating Capacity : ",
                    fontSize: 8.sp,
                    fontWeight: FontWeight.w400,
                    color: ThemeConstants.greytext,
                  ),
                  GlobalText(
                    text: widget.capacityNum,
                    fontSize: 8.sp,
                    fontWeight: FontWeight.w500,
                    color: ThemeConstants.blackColor,
                  )
                ],
              ),
              //size
              Row(
                children: [
                  GlobalText(
                    text: "Size : ",
                    fontSize: 8.sp,
                    fontWeight: FontWeight.w400,
                    color: ThemeConstants.greytext,
                  ),
                  GlobalText(
                    text: widget.capacityNum,
                    fontSize: 8.sp,
                    fontWeight: FontWeight.w500,
                    color: ThemeConstants.blackColor,
                  )
                ],
              ),
            ],
          )
        ],
      ),
    );
  }
}
