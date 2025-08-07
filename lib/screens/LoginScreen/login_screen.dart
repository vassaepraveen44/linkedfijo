import 'package:flutter/material.dart';
import 'package:flutter/gestures.dart';
import 'package:flutter/services.dart';
import 'package:flutter_starter_kit/constants/theme_constants.dart';
import 'package:flutter_starter_kit/providers/apiProvider.dart';
import 'package:flutter_starter_kit/utils/helpers/twl.dart';
import 'package:get/get_utils/get_utils.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:gradient_borders/box_borders/gradient_box_border.dart';
import 'package:provider/provider.dart';
import 'package:sizer/sizer.dart';
import '../../components/buttons/global_button.dart';
import '../../components/text/gradient_text_widget.dart';
import '../../components/text/text_widget.dart';
import '../../constants/image_constants.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({Key? key}) : super(key: key);

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final TextEditingController phonecontroller = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: SingleChildScrollView(
          child: Padding(
            padding: EdgeInsets.symmetric(horizontal: 6.0.w),
            child: Column(
              // mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                SizedBox(
                  height: 8.h,
                ),
                Image.asset(
                  ImageConstants.sendotp,
                  height: 30.h,
                ),
                // Illustration
                SizedBox(height: 3.0.h),
                // Namaste! Greeting
                GradientText(
                  text: "namaste".tr,
                  fontSize: 20.0.sp,
                  fontWeight: FontWeight.w700,
                ),
                SizedBox(height: 2.h),
                // Welcome back text
                GlobalText(
                  text: "welcomeBack".tr,
                  fontSize: 11.sp,
                  fontWeight: FontWeight.w500,
                  color: Colors.grey[600],
                  textAlign: TextAlign.center,
                ),
                SizedBox(height: 5.0.h),

                Container(
                  width: double.infinity,
                  height: 60,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(12),
                    color: const Color(0xFFF6F4FF), // Light lavender background
                    border: const GradientBoxBorder(
                        gradient: ThemeConstants.kAppGradient, width: 1.5),
                  ),
                  child: Center(
                    child: TextField(
                      controller: phonecontroller,
                      keyboardType: TextInputType.phone,
                      textAlignVertical: TextAlignVertical
                          .center, // Center the text vertically
                      style: const TextStyle(
                          color: Color(0xFF666666)), // Text color
                      inputFormatters: [
                        FilteringTextInputFormatter.digitsOnly,
                        LengthLimitingTextInputFormatter(10),
                      ],
                      decoration: InputDecoration(
                        contentPadding: EdgeInsets.symmetric(
                            horizontal: 2.w, vertical: 1.h),
                        hintText: 'enterPhoneNumber'.tr,
                        hintStyle: GoogleFonts.poppins(
                          color: const Color(0xFF888888),
                          fontSize: 10.sp,
                        ),
                        border:
                            InputBorder.none, // Remove default TextField border
                      ),
                      onChanged: (value) {
                        context.read<apiProvider>().contactNo =
                            value.toString();
                      },
                    ),
                  ),
                ),
                SizedBox(height: 6.h),
                // Terms and conditions text
                RichText(
                  textAlign: TextAlign.center,
                  text: TextSpan(
                    text: "termsText".tr,
                    style: GoogleFonts.quicksand(
                        fontWeight: FontWeight.w500,
                        fontSize: 12.sp,
                        color: Colors.black),
                    children: [
                      TextSpan(
                        text: "termsOfUse".tr,
                        style: GoogleFonts.quicksand(
                          color: ThemeConstants.primary,
                          fontSize: 12.sp,
                          decoration: TextDecoration.underline,
                        ),
                        recognizer: TapGestureRecognizer()
                          ..onTap = () {
                            // Handle terms of use tap
                          },
                      ),
                      TextSpan(
                        text: " and ",
                        style: GoogleFonts.quicksand(
                            fontWeight: FontWeight.w500,
                            fontSize: 12.sp,
                            color: Colors.black),
                      ),
                      TextSpan(
                        text: "privacyPolicy".tr,
                        style: GoogleFonts.quicksand(
                          color: ThemeConstants.primary,
                          fontSize: 12.sp,
                          decoration: TextDecoration.underline,
                        ),
                        recognizer: TapGestureRecognizer()
                          ..onTap = () {
                            // Handle privacy policy tap
                          },
                      ),
                    ],
                  ),
                ),
                SizedBox(height: 5.h),
                // Send OTP button
                GlobalAnimateButton(
                  text: "Send OTP".tr,
                  width: 100.0.w,
                  onPressed: (startLoading, stopLoading, btnState) async {
                    startLoading();
                    final phone = phonecontroller.text.trim();
                    if (Twl.isValidPhoneNumber(phone)) {
                      // Optionally, show formatted number somewhere:
                      final formatted = Twl.formatPhoneNumber(phone);
                      print("Sending OTP to $formatted");

                      await context.read<apiProvider>().SendOtp(context);
                    } else {
                      ScaffoldMessenger.of(context).showSnackBar(
                          SnackBar(content: Text("invalidPhone".tr)));
                    }
                    stopLoading();
                  },
                  fontSize: 12.sp,
                  height: 6.0.h,
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
