import 'package:flutter/material.dart';
import 'package:sizer/sizer.dart';
import '../../components/text/text_widget.dart';
import '../../constants/image_constants.dart';
import '../../constants/theme_constants.dart';
import '../../utils/helpers/twl.dart';
import 'components/hire_staff_search_screen_body.dart';

class HireStaffSearchScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        FocusScope.of(context).unfocus();
      },
      child: Scaffold(
        backgroundColor: ThemeConstants.whiteBackgroundCLR,
        appBar: AppBar(
          automaticallyImplyLeading: false,
          backgroundColor: Colors.white,
          title: GlobalText(
            text: 'Hire Staff Search',
            fontSize: 13.sp,
            fontWeight: FontWeight.w600,
            color: Colors.black,
          ),
          leading: InkWell(
            onTap: () {
              Twl.navigateBack();
            },
            child: Padding(
              padding: EdgeInsets.all(1.9.h),
              child: Image.asset(
                ImageConstants.backarrow,
                color: ThemeConstants.blackColor,
              ),
            ),
          ),
        ),
        body: HireStaffSearchScreenBody(),
      ),
    );
  }
}
