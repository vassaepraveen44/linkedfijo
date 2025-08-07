import 'package:flutter/material.dart';
import 'package:flutter_starter_kit/constants/image_constants.dart';
import 'package:flutter_starter_kit/constants/theme_constants.dart';
import 'package:provider/provider.dart';
import 'package:sizer/sizer.dart';
import '../../components/text/text_widget.dart';
import '../../providers/register_quick_service_provider.dart';
import 'components/register_quick_service_screen_body.dart';

class RegisterQuickServiceScren extends StatelessWidget {
  const RegisterQuickServiceScren({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: ThemeConstants.whiteBackgroundCLR,
      appBar: AppBar(
        automaticallyImplyLeading: false,
        backgroundColor: ThemeConstants.whiteBackgroundCLR,
        surfaceTintColor: ThemeConstants.whiteBackgroundCLR,
        elevation: 0,
        centerTitle: false,
        title: Row(
          children: [
            GestureDetector(
              onTap: () => Navigator.pop(context),
              child: Image.asset(
                ImageConstants.blackarrow,
                height: 2.h,
              ),
            ),
            SizedBox(
              width: 4.w,
            ),
            GlobalText(
              text: 'Register Quick Service',
              fontSize: 12.sp,
              fontWeight: FontWeight.bold,
            ),
          ],
        ),
      ),
      body: const RegisterQuickServiceScrenBody(),
    );
  }
}
