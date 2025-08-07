// Modified ServiceCard with navigation to HelperProfilePage
import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_starter_kit/components/buttons/global_button2.dart';
import 'package:flutter_starter_kit/components/text/text_widget.dart';
import 'package:flutter_starter_kit/constants/image_constants.dart';
import 'package:flutter_starter_kit/constants/theme_constants.dart';
import 'package:sizer/sizer.dart';

// Import the profile page

class ServiceCard extends StatefulWidget {
  final String name;
  final String location;
  final String profession;
  final String experience;
  final String rating;
  final String reviews;
  final String imageUrl;
  final bool isOnline;
  final String lastSeen;
  final VoidCallback onViewProfile; // Added for navigation

  const ServiceCard({
    Key? key,
    required this.name,
    required this.location,
    required this.profession,
    required this.experience,
    required this.rating,
    required this.reviews,
    required this.imageUrl,
    required this.isOnline,
    required this.lastSeen,
    required this.onViewProfile, // Required callback
  }) : super(key: key);

  @override
  State<ServiceCard> createState() => _ServiceCardState();
}

bool wishList = false;

class _ServiceCardState extends State<ServiceCard> {
  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.symmetric(vertical: 10, horizontal: 16),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16.0),
        border: Border.all(
          color: Colors.grey.withOpacity(0.2),
          width: 1.5,
        ),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.07),
            blurRadius: 10.0,
            spreadRadius: 1.0,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          /// Top Row: Avatar + Name + Location + Bookmark
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              CircleAvatar(
                radius: 28,
                backgroundImage:
                    widget.imageUrl != null && widget.imageUrl.isNotEmpty
                        ? CachedNetworkImageProvider(
                            widget.imageUrl,
                          )
                        : const AssetImage('assets/images/default_avatar.png')
                            as ImageProvider,
              ),
              SizedBox(width: 2.w),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    GlobalText(
                      text: widget.name,
                      fontSize: 11.sp,
                      fontWeight: FontWeight.w600,
                    ),
                    SizedBox(height: 1.h),
                    Row(
                      children: [
                        Image.asset(
                          ImageConstants.location,
                          width: 4.w,
                        ),
                        SizedBox(width: 1.w),
                        GlobalText(
                          text: widget.location,
                          fontSize: 9.sp,
                          fontWeight: FontWeight.w500,
                          color: ThemeConstants.greytext,
                        ),
                      ],
                    ),
                  ],
                ),
              ),
              // InkWell(
              //   onTap: () => setState(() => wishList = !wishList),
              //   child: wishList
              //       ? ShaderMask(
              //           shaderCallback: (Rect bounds) {
              //             return ThemeConstants.kAppGradient
              //                 .createShader(bounds);
              //           },
              //           child: Icon(
              //             Icons.bookmark,
              //             size: 3.h,
              //             color: Colors.white,
              //           ),
              //         )
              //       : Icon(
              //           Icons.bookmark_outline,
              //           color: ThemeConstants.greytext,
              //           size: 3.h,
              //         ),
              // ),
            ],
          ),
          SizedBox(height: 1.h),

          /// Profession
          GlobalText(
            text: widget.profession,
            fontSize: 10.sp,
            fontWeight: FontWeight.w600,
          ),
          SizedBox(height: 1.h),

          /// Experience + Status
          Row(
            children: [
              Container(
                padding:
                    const EdgeInsets.symmetric(horizontal: 10, vertical: 2),
                decoration: BoxDecoration(
                  color: const Color(0xFFF0EEFF),
                  borderRadius: BorderRadius.circular(10),
                ),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Image.asset(
                      ImageConstants.experience,
                      width: 3.w,
                      height: 3.h,
                    ),
                    SizedBox(width: 1.w),
                    GlobalText(
                      text: widget.experience,
                      fontSize: 12,
                      fontWeight: FontWeight.w500,
                      color: const Color(0xFF4B3ABC),
                    ),
                  ],
                ),
              ),

              const SizedBox(width: 12),
              // Available or Last Seen status
              //     widget.isOnline
              //         ? Row(
              //             children: [
              //               Icon(Icons.circle, size: 4.w, color: Colors.green),
              //               SizedBox(width: 1.w),
              //               GlobalText(
              //                 text: 'Available',
              //                 fontSize: 8.sp,
              //                 fontWeight: FontWeight.w600,
              //               ),
              //             ],
              //           )
              //         : Row(
              //             children: [
              //               Icon(Icons.circle, size: 4.w, color: Colors.grey),
              //               const SizedBox(width: 4),
              //               GlobalText(
              //                 text: "Last seen ${widget.lastSeen}",
              //                 color: ThemeConstants.greytext,
              //                 fontSize: 9.sp,
              //                 fontWeight: FontWeight.w500,
              //               ),
              //             ],
              //           ),
            ],
          ),
          SizedBox(height: 1.h),

          /// Rating and Review Row
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Row(
                children: [
                  Image.asset(
                    ImageConstants.star,
                    width: 4.w,
                    height: 4.w,
                  ),
                  SizedBox(width: 2.w),
                  GlobalText(
                    text: widget.rating,
                    fontSize: 9.sp,
                    fontWeight: FontWeight.w600,
                  ),
                  const SizedBox(width: 6),
                  GlobalText(
                    text: '${widget.reviews} Reviews',
                    color: ThemeConstants.greytext,
                    fontSize: 9.sp,
                    fontWeight: FontWeight.w500,
                  ),
                ],
              ),
              // Updated to use the onViewProfile callback
              Padding(
                  padding: EdgeInsets.symmetric(horizontal: 0.w, vertical: 0.h),
                  child: GlobalNormalButton(
                    text: 'View Profile',
                    width: 25.w,
                    height: 3.5.h,
                    fontSize: 9.sp,
                    onPressed: widget
                        .onViewProfile, // This now navigates to the profile page
                  )),
            ],
          )
        ],
      ),
    );
  }
}
