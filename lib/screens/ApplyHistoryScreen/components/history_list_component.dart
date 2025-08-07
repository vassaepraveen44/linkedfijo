import 'package:flutter/material.dart';
import 'package:flutter_starter_kit/components/text/text_widget.dart';
import 'package:flutter_starter_kit/constants/image_constants.dart';
import 'package:flutter_starter_kit/constants/theme_constants.dart';
import 'package:sizer/sizer.dart';

class HistoryListComponent extends StatelessWidget {
  final String name;
  final String location;
  final String profession;
  final String status;
  final String dateTime;
  final VoidCallback onRehire;
  final VoidCallback onChat;
  final VoidCallback onReview;

  const HistoryListComponent({
    super.key,
    required this.name,
    required this.location,
    required this.profession,
    required this.status,
    required this.dateTime,
    required this.onRehire,
    required this.onChat,
    required this.onReview,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.all(12),
      padding: EdgeInsets.all(1.6.h),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [ThemeConstants.customBoxShadow],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          /// Top Row with Avatar, Name and Location
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Row(
                children: [
                  const CircleAvatar(
                    radius: 24,
                    backgroundImage: AssetImage(
                        ImageConstants.profileimage), // replace with your asset
                  ),
                  const SizedBox(width: 12),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      GlobalText(
                        text: name,
                        fontSize: 10.sp,
                        color: ThemeConstants.blackColor,
                        fontWeight: FontWeight.w600,
                      ),
                      const SizedBox(height: 4),
                      Row(
                        children: [
                          const Icon(Icons.location_on,
                              size: 14, color: Colors.grey),
                          const SizedBox(width: 4),
                          GlobalText(
                            text: location,
                            fontSize: 8.sp,
                            color: ThemeConstants.greytext,
                            fontWeight: FontWeight.w400,
                          ),
                        ],
                      )
                    ],
                  )
                ],
              ),

              // date and time
              SizedBox(height: 1.6.h),

              /// Date and Time
              Align(
                  alignment: Alignment.bottomRight,
                  child: GlobalText(
                    text: dateTime,
                    color: ThemeConstants.greytext,
                    fontSize: 7.sp,
                    fontWeight: FontWeight.w400,
                  ))
            ],
          ),

          SizedBox(height: 1.6.h),

          /// Profession

          GlobalText(
            text: profession,
            color: ThemeConstants.blackColor,
            fontWeight: FontWeight.w600,
            fontSize: 9.sp,
          ),
          // Text(profession,
          //     style:
          //         const TextStyle(fontWeight: FontWeight.w600, fontSize: 15)),

          const SizedBox(height: 4),

          /// Buttons
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              /// Status
              status == "3"
                  ? GlobalText(
                      text: "Completed",
                      fontSize: 9.sp,
                      fontWeight: FontWeight.w500,
                      color: Colors.amber,
                    )
                  : status == "4"
                      ? GlobalText(
                          text: "Cancelled",
                          fontSize: 9.sp,
                          fontWeight: FontWeight.w500,
                          color: Colors.amber,
                        )
                      : status == "2"
                          ? GlobalText(
                              text: "In-Progress",
                              fontSize: 9.sp,
                              fontWeight: FontWeight.w500,
                              color: Colors.amber,
                            )
                          : status == "1"
                              ? GlobalText(
                                  text: "Hired",
                                  fontSize: 9.sp,
                                  fontWeight: FontWeight.w500,
                                  color: Colors.amber,
                                )
                              : const SizedBox(),

              Row(
                mainAxisAlignment: MainAxisAlignment.end,
                children: [
                  _buildActionButton("Chat", Icons.chat_bubble_outline, onChat),
                  const SizedBox(width: 8),
                  _buildActionButton("call", Icons.refresh, onRehire),
                  const SizedBox(width: 8),
                  _buildActionButton("Review", Icons.star_border, onReview),
                ],
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildActionButton(String label, IconData icon, VoidCallback onTap) {
    return OutlinedButton.icon(
      onPressed: onTap,
      icon: Icon(icon, size: 14, color: Colors.black),
      label: GlobalText(
        text: label,
        color: ThemeConstants.blackColor,
        fontSize: 8.sp,
        fontWeight: FontWeight.w500,
      ),
      // label: Text(label,
      //     style: const TextStyle(color: Colors.black, fontSize: 13)),
      style: OutlinedButton.styleFrom(
        side: BorderSide(color: Colors.black12, width: 0.3.w),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
        padding: EdgeInsets.symmetric(horizontal: 1.8.w, vertical: 0.1.h),
      ),
    );
  }
}
