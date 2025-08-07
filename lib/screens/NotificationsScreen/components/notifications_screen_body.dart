import 'package:flutter/material.dart';
import 'package:flutter_starter_kit/constants/image_constants.dart';
import 'package:sizer/sizer.dart';
import '../../../components/text/text_widget.dart';
import '../../../constants/theme_constants.dart';

class NotificationsScreenBody extends StatelessWidget {
  const NotificationsScreenBody({super.key});

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: EdgeInsets.all(4.w),
            child: GlobalText(
              text: "Today",
              fontSize: 13.sp,
              fontWeight: FontWeight.bold,
            ),
          ),
          const NotificationCard(
            icon: ImageConstants.techweblabs,
            title: "Your profile has been shortlisted by ABC Pvt Ltd.",
            subtitle: "Job opportunity based on your profile",
            time: "3h ago",
          ),
          const NotificationCard(
            icon: ImageConstants.techweblabs,
            title: "You have been shortlisted for the next Level",
            subtitle: "Please check your schedule and be prepared.",
            time: "3h ago",
          ),
          const NotificationCard(
            icon: ImageConstants.techweblabs,
            title: "Your application has been successfully submitted",
            subtitle: "You will be notified once it's reviewed.",
            time: "3h ago",
          ),
          Padding(
            padding: const EdgeInsets.all(16),
            child: GlobalText(
              text: "Early Alert",
              fontSize: 13.sp,
              fontWeight: FontWeight.bold,
            ),
          ),
          const NotificationCard(
            icon: ImageConstants.techweblabs,
            title: "A new job matching your skills is available.",
            subtitle:
                "Identified a position that aligns with your profile and expertise.",
            time: "3h ago",
          ),
          const NotificationCard(
            icon: ImageConstants.techweblabs,
            title: "A new job matching your skills is available.",
            subtitle:
                "Identified a position that aligns with your profile and expertise.",
            time: "3h ago",
          ),
        ],
      ),
    );
  }
}

class NotificationCard extends StatelessWidget {
  final String icon;
  final String title;
  final String subtitle;
  final String time;

  const NotificationCard({
    Key? key,
    required this.icon,
    required this.title,
    required this.subtitle,
    required this.time,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 4.w, vertical: 1.5.h),
      decoration: const BoxDecoration(
        color: Colors.white,
        border: Border(
          bottom: BorderSide(
            color: ThemeConstants.bordercolor,
            width: 1,
          ),
        ),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          CircleAvatar(
            radius: 2.5.h,
            backgroundColor: Colors.grey[100],
            child: Image.asset(
              fit: BoxFit.cover,
              icon,
              width: 3.h,
              height: 3.h,
            ),
          ),
          SizedBox(width: 3.w),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                GlobalText(
                  text: title,
                  fontSize: 9.sp,
                  fontWeight: FontWeight.w500,
                ),
                SizedBox(height: 0.5.h),
                GlobalText(
                    text: subtitle,
                    fontSize: 8.sp,
                    color: ThemeConstants.greytext),
              ],
            ),
          ),
          SizedBox(width: 2.w),
          GlobalText(
              text: time, fontSize: 8.sp, color: ThemeConstants.greytext),
        ],
      ),
    );
  }
}
