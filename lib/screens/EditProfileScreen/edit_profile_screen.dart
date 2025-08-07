import 'package:flutter/material.dart';
import 'package:flutter_starter_kit/constants/theme_constants.dart';
import 'package:sizer/sizer.dart';
import '../../components/text/text_widget.dart';
import 'components/edit_profile_screen_body.dart';

class EditProfileScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: ThemeConstants.whiteBackgroundCLR,
      body: EditProfileScreenBody(),
    );
  }
}
