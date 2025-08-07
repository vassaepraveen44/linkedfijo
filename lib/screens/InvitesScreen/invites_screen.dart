import 'package:flutter/material.dart';
import 'package:flutter_starter_kit/components/text/text_widget.dart';
import 'package:flutter_starter_kit/constants/theme_constants.dart';
import 'package:sizer/sizer.dart';
import 'components/invites_screen_body.dart';

class InvitesScreen extends StatelessWidget {
  const InvitesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: ThemeConstants.whiteBackgroundCLR,
      appBar: AppBar(
        surfaceTintColor: ThemeConstants.whiteBackgroundCLR,
        backgroundColor: ThemeConstants.whiteBackgroundCLR,
        automaticallyImplyLeading: false,
        title: GlobalText(
          text: 'Invites',
          fontSize: 14.sp,
          fontWeight: FontWeight.bold,
        ),
      ),
      body: const InvitesScreenBody(),
    );
  }
}
