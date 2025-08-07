import 'package:flutter/material.dart';
import 'package:flutter_starter_kit/components/text/gradient_text_widget.dart';
import 'package:get/get.dart';
import 'package:sizer/sizer.dart';
import '../../components/text/text_widget.dart';
import '../../constants/theme_constants.dart';

class ChatListScreen extends StatelessWidget {
  const ChatListScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    // Sample chat data with profile image URLs
    final List<Map<String, dynamic>> chats = [
      {
        'name': 'Rahul',
        'role': 'car service',
        'time': '12:43 pm',
        'hasUnread': false,
        'imageUrl': 'https://randomuser.me/api/portraits/men/32.jpg',
      },
      {
        'name': 'Suraj',
        'role': 'Electrician',
        'time': '12:43 pm',
        'hasUnread': true,
        'imageUrl': 'https://randomuser.me/api/portraits/men/55.jpg',
      },
      {
        'name': 'Karthik',
        'role': 'AC Technician',
        'time': '12:43 pm',
        'hasUnread': false,
        'imageUrl': 'https://randomuser.me/api/portraits/men/79.jpg',
      },
      {
        'name': 'Rahul',
        'role': 'car service',
        'time': '12:43 pm',
        'hasUnread': true,
        'imageUrl': 'https://randomuser.me/api/portraits/men/32.jpg',
      },
      {
        'name': 'Suraj',
        'role': 'Electrician',
        'time': '12:43 pm',
        'hasUnread': false,
        'imageUrl': 'https://randomuser.me/api/portraits/men/55.jpg',
      },
      {
        'name': 'Karthik',
        'role': 'AC Technician',
        'time': '12:43 pm',
        'hasUnread': false,
        'imageUrl': 'https://randomuser.me/api/portraits/men/79.jpg',
      },
      {
        'name': 'Rahul',
        'role': 'car service',
        'time': '12:43 pm',
        'hasUnread': true,
        'imageUrl': 'https://randomuser.me/api/portraits/men/32.jpg',
      },
      {
        'name': 'Suraj',
        'role': 'Electrician',
        'time': '12:43 pm',
        'hasUnread': false,
        'imageUrl': 'https://randomuser.me/api/portraits/men/55.jpg',
      },
      {
        'name': 'Rahul',
        'role': 'car service',
        'time': '12:43 pm',
        'hasUnread': true,
        'imageUrl': 'https://randomuser.me/api/portraits/men/32.jpg',
      },
      {
        'name': 'Suraj',
        'role': 'Electrician',
        'time': '12:43 pm',
        'hasUnread': false,
        'imageUrl': 'https://randomuser.me/api/portraits/men/55.jpg',
      },
      {
        'name': 'Rahul',
        'role': 'car service',
        'time': '12:43 pm',
        'hasUnread': true,
        'imageUrl': 'https://randomuser.me/api/portraits/men/32.jpg',
      },
      {
        'name': 'Suraj',
        'role': 'Electrician',
        'time': '12:43 pm',
        'hasUnread': false,
        'imageUrl': 'https://randomuser.me/api/portraits/men/55.jpg',
      },
    ];

    return Scaffold(
      backgroundColor: ThemeConstants.whiteBackgroundCLR,
      appBar: AppBar(
        automaticallyImplyLeading: false,
        backgroundColor: ThemeConstants.whiteBackgroundCLR,
        surfaceTintColor: ThemeConstants.whiteBackgroundCLR,
        title: GlobalText(
          text: 'Chats'.tr,
          fontSize: 13.sp,
          fontWeight: FontWeight.w600,
          color: Colors.black,
        ),
      ),
      body: Container(
        decoration: const BoxDecoration(
          color: Colors.white,
        ),
        padding: EdgeInsets.symmetric(horizontal: 4.w),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Center(
              child: GlobalText(
                text: "NO Chats Avalible",
                color: Colors.black,
              ),
            ),
            // ListView.builder(
            //   itemCount: chats.length,
            //   padding: EdgeInsets.zero,
            //   itemBuilder: (context, index) {
            //     return Column(
            //       children: [

            //         // ChatListItem(
            //         //   name: chats[index]['name'],
            //         //   role: chats[index]['role'],
            //         //   time: chats[index]['time'],
            //         //   hasUnread: chats[index]['hasUnread'],
            //         //   imageUrl: chats[index]['imageUrl'],
            //         // ),
            //         if (index < chats.length - 1) SizedBox(height: 1.5.h),
            //       ],
            //     );
            //   },
            // ),
          ],
        ),
      ),
    );
  }
}

class ChatListItem extends StatelessWidget {
  final String name;
  final String role;
  final String time;
  final bool hasUnread;
  final String imageUrl;

  const ChatListItem({
    Key? key,
    required this.name,
    required this.role,
    required this.time,
    required this.hasUnread,
    required this.imageUrl,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16.0),
        border: Border.all(
          color: Colors.grey.withOpacity(0.2),
          width: 1,
        ),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.03),
            blurRadius: 4.0,
            offset: const Offset(0, 1),
          ),
        ],
      ),
      child: Padding(
        padding: const EdgeInsets.all(8.0),
        child: Row(
          children: [
            // Profile avatar with image and shadow
            Container(
              width: 7.h,
              height: 7.h,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                boxShadow: [
                  BoxShadow(
                    color: Colors.grey.withOpacity(0.3),
                    spreadRadius: 1,
                    blurRadius: 4,
                    offset: const Offset(0, 2),
                  ),
                ],
              ),
              child: ClipRRect(
                borderRadius: BorderRadius.circular(3.5.h),
                child: Image.network(
                  imageUrl,
                  fit: BoxFit.cover,
                ),
              ),
            ),
            SizedBox(width: 3.w),
            // Chat details
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  GlobalText(
                    text: role,
                    fontSize: 10.sp,
                    fontWeight: FontWeight.w500,
                    color: Colors.black87,
                  ),
                  SizedBox(height: 0.5.h),
                  GlobalText(text: name, fontSize: 10.sp, color: Colors.black),
                ],
              ),
            ),
            // Time and indicator
            Column(
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                GradientText(
                  text: time,
                  fontSize: 9.sp,
                ),
                SizedBox(height: 0.5.h),
                if (hasUnread)
                  Container(
                    width: 3.w,
                    height: 3.w,
                    decoration: const BoxDecoration(
                      shape: BoxShape.circle,
                      gradient: ThemeConstants.kAppGradient,
                    ),
                  ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
