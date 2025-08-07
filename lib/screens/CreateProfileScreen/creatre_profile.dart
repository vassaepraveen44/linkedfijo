import 'package:flutter/material.dart';
import 'package:sizer/sizer.dart';
import '../../components/text/text_widget.dart';
import '../../constants/theme_constants.dart';
import 'components/create_profile_screen_body.dart';

class CreateProfileScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        automaticallyImplyLeading: false,
        backgroundColor: Colors.transparent,
        elevation: 0,
        centerTitle: true,
        systemOverlayStyle: ThemeConstants.kTransparentStatusBar,
        title: GlobalText(
          text: 'Create Profile',
          fontSize: 12.sp,
          fontWeight: FontWeight.w600,
        ),
      ),
      body: const CreateProfileScreenBody(),
    );
  }
}
