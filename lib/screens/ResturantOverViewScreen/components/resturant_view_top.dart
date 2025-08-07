import 'package:flutter/material.dart';
import 'package:flutter_starter_kit/constants/image_constants.dart';
import 'package:get/get.dart';
import 'package:sizer/sizer.dart';

import '../../../components/text/text_widget.dart';
import '../../../constants/theme_constants.dart';

class OverViewTopCard extends StatefulWidget {
  final String imageUrl;
  final String restuarntName, locationName;
  final VoidCallback backTap, sharetap;
  const OverViewTopCard(
      {super.key,
      required this.imageUrl,
      required this.backTap,
      required this.sharetap,
      required this.restuarntName,
      required this.locationName});

  @override
  State<OverViewTopCard> createState() => _OverViewTopCardState();
}

class _OverViewTopCardState extends State<OverViewTopCard> {
  bool isbooked = false;
  @override
  Widget build(BuildContext context) {
    return Container(
      height: 28.3.h,
      width: Get.width,
      decoration: BoxDecoration(
          image: DecorationImage(
              image: AssetImage(widget.imageUrl), fit: BoxFit.fill)),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: EdgeInsets.symmetric(horizontal: 3.5.w, vertical: 3.5.h),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                GestureDetector(
                  onTap: widget.backTap,
                  child: Padding(
                    padding: EdgeInsets.only(bottom: 4.1.h),
                    child: Image.asset(
                      ImageConstants.backArrowTrans,
                      height: 4.5.h,
                    ),
                  ),
                ),
                Column(
                  children: [
                    InkWell(
                      onTap: () => setState(() => isbooked = !isbooked),
                      child: isbooked
                          ? ShaderMask(
                              shaderCallback: (Rect bounds) {
                                return ThemeConstants.kAppGradient
                                    .createShader(bounds);
                              },
                              child: Icon(
                                Icons.bookmark,
                                size: 4.h,
                                color: Colors.white,
                              ),
                            )
                          : Icon(
                              Icons.bookmark_outline,
                              color: ThemeConstants.whiteBackgroundCLR,
                              size: 4.h,
                            ),
                    ),
                    SizedBox(
                      height: 2.1.h,
                    ),
                    InkWell(
                      onTap: widget.sharetap,
                      child: Image.asset(
                        ImageConstants.share,
                        height: 2.3.h,
                      ),
                    )
                  ],
                )
              ],
            ),
          ),
          SizedBox(
            height: 2.1.h,
          ),
          Padding(
            padding: EdgeInsets.symmetric(horizontal: 4.8.w),
            child: GlobalText(
              text: widget.restuarntName,
              fontSize: 13.sp,
              color: ThemeConstants.whiteBackgroundCLR,
              fontWeight: FontWeight.w600,
            ),
          ),
          SizedBox(
            height: 2.1.h,
          ),
          //location
          Padding(
            padding: EdgeInsets.symmetric(horizontal: 4.8.w),
            child: Row(
              children: [
                Icon(
                  Icons.location_on_outlined,
                  color: ThemeConstants.whiteBackgroundCLR,
                  size: 2.5.h,
                ),
                GlobalText(
                  text: widget.locationName,
                  fontSize: 9.sp,
                  color: ThemeConstants.whiteBackgroundCLR,
                  fontWeight: FontWeight.w600,
                ),
              ],
            ),
          )
        ],
      ),
    );
  }
}

//top view
class TopScrollCard extends StatelessWidget {
  final String titleText;
  const TopScrollCard({super.key, required this.titleText});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: EdgeInsets.only(right: 4.1.w),
      decoration: BoxDecoration(
          color: ThemeConstants.colorgreyshade200,
          borderRadius: BorderRadius.circular(15)),
      child: Padding(
        padding: EdgeInsets.symmetric(horizontal: 2.1.w, vertical: 0.9.h),
        child: Center(
          child: GlobalText(
            text: titleText,
            fontSize: 7.sp,
            fontWeight: FontWeight.w500,
            color: ThemeConstants.primary,
          ),
        ),
      ),
    );
  }
}
