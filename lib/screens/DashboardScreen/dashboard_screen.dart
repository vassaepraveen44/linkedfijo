import 'package:flutter/material.dart';
import 'package:flutter_starter_kit/components/text/text_widget.dart';
import 'package:sizer/sizer.dart';
import '../../constants/theme_constants.dart';
import 'components/dashboard_screen_body.dart';

class DashboardScreen extends StatelessWidget {
  const DashboardScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: ThemeConstants.whiteBackgroundCLR,
      appBar: AppBar(
        automaticallyImplyLeading: false,
        backgroundColor: ThemeConstants.whiteBackgroundCLR,
        surfaceTintColor: ThemeConstants.whiteBackgroundCLR,
        title: GlobalText(
          text: 'Dashboard',
          fontSize: 12.sp,
          fontWeight: FontWeight.bold,
        ),
      ),
      body: const MainDashboard(),
    );
  }
}
