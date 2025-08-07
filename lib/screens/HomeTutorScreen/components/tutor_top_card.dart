import 'package:flutter/material.dart';
import 'package:sizer/sizer.dart';

import '../../../components/forms/global_search_filed.dart';
import '../../../components/text/text_widget.dart';
import '../../../constants/image_constants.dart';

class TutorTopCard extends StatelessWidget {
  final String profileName, loactionDetails;
  final VoidCallback searchTap, posttutorTap;
  const TutorTopCard(
      {Key? key,
      required this.profileName,
      required this.loactionDetails,
      required this.searchTap,
      required this.posttutorTap})
      : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        // Background Image with curved corners
        Image.asset(
          ImageConstants.backgroundimage2,
          height: 26.h,
          width: double.infinity,
          fit: BoxFit.cover,
        ),

        // Overlay content
        Positioned.fill(
          child: Padding(
            padding: EdgeInsets.symmetric(horizontal: 4.w, vertical: 3.h),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Hello, John! + Location + Refresh
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        GlobalText(
                          text: profileName,
                          fontSize: 18.sp,
                          fontWeight: FontWeight.bold,
                          color: Colors.white,
                        ),
                        SizedBox(height: 0.5.h),
                        GlobalText(
                            text: loactionDetails,
                            fontSize: 10.sp,
                            color: Colors.white),
                      ],
                    ),
                    Padding(
                      padding: const EdgeInsets.only(right: 10),
                      child: InkWell(
                        onTap: posttutorTap,
                        child: Image.asset(
                          ImageConstants.postTutorImage,
                          scale: 4,
                        ),
                      ),
                    ),
                  ],
                ),
                const Spacer(),
                // Search bar with filter
                // Search bar with filter
                // Search bar with filter icon - clean style like image
                BuySearchField(
                  onChanged: (val) {},
                ),
                const SizedBox(
                  height: 20,
                )
              ],
            ),
          ),
        ),
      ],
    );
  }
}
