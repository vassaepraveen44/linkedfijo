import 'package:flutter/material.dart';
import 'package:flutter_starter_kit/components/text/text_widget.dart';
import 'package:sizer/sizer.dart';
import 'components/notifications_screen_body.dart';

class NotificationsScreen extends StatelessWidget {
  const NotificationsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        automaticallyImplyLeading: false,
        title: GlobalText(
          text: "Hey! You've Got Updates",
          fontSize: 12.sp,
          fontWeight: FontWeight.bold,
        ),
      ),
      body: const NotificationsScreenBody(),
    );
  }
}
