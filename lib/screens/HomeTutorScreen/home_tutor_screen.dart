import 'package:flutter/material.dart';
import 'package:flutter_starter_kit/constants/theme_constants.dart';
import 'package:get/get.dart';
import '../../components/buttons/global_button2.dart';
import '../../utils/helpers/twl.dart';
import 'components/home_tutor_screen_body.dart';

class HomeTutorScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: ThemeConstants.transparentAppBar,
      body: HomeTutorScreenBody(),
      floatingActionButton: GlobalNormalButton(
        text: "Back",
        onPressed: () {
          Twl.navigateBack();
        },
        width: Get.width * 0.92,
      ),
    );
  }
}
