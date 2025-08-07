import 'package:flutter/material.dart';
import 'package:flutter_starter_kit/constants/theme_constants.dart';
import 'package:get/get.dart';
import '../../components/buttons/global_button2.dart';
import '../../utils/helpers/twl.dart';
import 'components/domestic_job_categories_screen_body.dart';

class DomesticJobCategoryScreen extends StatelessWidget {
  const DomesticJobCategoryScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: ThemeConstants.transparentAppBar,
      body: DomesticJobCategoryScreenBody(),
      floatingActionButton: GlobalNormalButton(
        text: "Back",
        onPressed: () {
          Twl.navigateBack();
        },
        width: Get.width * 0.93,
      ),
    );
  }
}
