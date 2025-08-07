import 'package:flutter/material.dart';
import 'package:flutter_starter_kit/components/text/text_widget.dart';
import 'package:flutter_starter_kit/screens/BottomNavigaionbarScreen/main_bottom_navigation_bar.dart';
import 'package:flutter_starter_kit/utils/helpers/twl.dart';
import 'package:lottie/lottie.dart';
import 'package:sizer/sizer.dart';

class FormSubmitSucces extends StatefulWidget {
  const FormSubmitSucces({super.key});

  @override
  State<FormSubmitSucces> createState() => _FormSubmitSuccesState();
}

class _FormSubmitSuccesState extends State<FormSubmitSucces> {
  @override
  void initState() {
    super.initState();
    // Navigate after 3 seconds
    Future.delayed(const Duration(seconds: 3), () {
      if (mounted) {
        Twl.navigateToScreenAnimated(
            MainBottomNavigation(
              selectedIndex: 0,
            ),
            context: context);
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Center(
            child: Lottie.asset(
              "assets/lotties/form_submitted.json",
            ),
          ),
          SizedBox(
            height: 3.1.h,
          ),
          GlobalText(
            text: "Your profile has been successfully submitted",
            color: Colors.black,
            fontSize: 9.sp,
            fontWeight: FontWeight.w500,
          ),
          GlobalText(
            text: "We will inform you once it is approved",
            color: Colors.black,
            fontSize: 9.sp,
            fontWeight: FontWeight.w500,
          ),
        ],
      ),
    );
  }
}
