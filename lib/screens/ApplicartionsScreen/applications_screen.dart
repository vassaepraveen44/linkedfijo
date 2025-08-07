import 'package:flutter/material.dart';
import 'package:flutter_starter_kit/components/text/text_widget.dart';
import 'package:flutter_starter_kit/constants/theme_constants.dart';
import 'package:sizer/sizer.dart';
import 'components/applications_screen_body.dart';

class ApplicationsScreen extends StatelessWidget {
  const ApplicationsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: ThemeConstants.whiteBackgroundCLR,
      appBar: AppBar(
        backgroundColor: ThemeConstants.whiteBackgroundCLR,
        surfaceTintColor: ThemeConstants.whiteBackgroundCLR,
        automaticallyImplyLeading: false,
        title: GlobalText(
          text: 'Applications',
          fontSize: 14.sp,
          fontWeight: FontWeight.bold,
        ),
      ),
      body: const ApplicationsScreenBody(),
    );
  }
}
