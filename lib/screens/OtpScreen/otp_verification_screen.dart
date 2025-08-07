import 'dart:async';
import 'package:flutter/material.dart';
import 'package:flutter_starter_kit/components/text/gradient_text_widget.dart';
import 'package:flutter_starter_kit/constants/theme_constants.dart';
import 'package:get/get.dart';
import 'package:provider/provider.dart';
import 'package:sizer/sizer.dart';
import 'package:pinput/pinput.dart';
import '../../components/buttons/global_button.dart';
import '../../components/text/text_widget.dart';
import '../../constants/image_constants.dart';
import '../../providers/apiProvider.dart';

class OtpVerifyScreen extends StatefulWidget {
  // ignore: prefer_typing_uninitialized_variables
  final contactNumber;
  const OtpVerifyScreen({Key? key, this.contactNumber}) : super(key: key);

  @override
  State<OtpVerifyScreen> createState() => _OtpVerifyScreenState();
}

class _OtpVerifyScreenState extends State<OtpVerifyScreen> {
  final TextEditingController _pinPutController = TextEditingController();
  final FocusNode _pinPutFocusNode = FocusNode();

  late final PinTheme defaultPinTheme;

  Timer? _timer;
  int _start = 30;
  bool _isTimerActive = true;
  bool _isResending = false;

  @override
  void initState() {
    super.initState();

    defaultPinTheme = PinTheme(
      width: 12.w,
      height: 6.h,
      textStyle: TextStyle(
        fontSize: 12.sp,
        fontWeight: FontWeight.bold,
        color: Colors.black87,
      ),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(8),
        color: Colors.grey.shade100,
        border: Border.all(
          color: ThemeConstants.greytext,
          width: 1,
        ),
      ),
    );

    _startTimer();
  }

  void _startTimer() {
    _start = 30;
    _isTimerActive = true;
    _timer?.cancel();
    _timer = Timer.periodic(const Duration(seconds: 1), (timer) {
      if (_start == 0) {
        setState(() {
          _isTimerActive = false;
        });
        timer.cancel();
      } else {
        setState(() {
          _start--;
        });
      }
    });
  }

  @override
  void dispose() {
    _timer?.cancel();
    _pinPutController.dispose();
    _pinPutFocusNode.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: SingleChildScrollView(
          child: Padding(
            padding: EdgeInsets.symmetric(horizontal: 8.w),
            child: Column(
              // mainAxisAlignment: MainAxisAlignment.start,
              children: [
                SizedBox(
                  height: 8.h,
                ),
                // 3D Hand illustration
                Image.asset(
                  ImageConstants.verifyotp,
                  height: 30.h,
                  fit: BoxFit.contain,
                ),
                SizedBox(height: 3.h),
                // Login text
                GradientText(
                  fontFamily: "Poppins",
                  text: 'verifyOtp'.tr,
                  fontSize: 16.sp,
                  fontWeight: FontWeight.w600,
                ),
                // SizedBox(height: 1.h),
                // Welcome back text
                // GlobalText(
                //   text: 'welcomeBack'.tr,
                //   fontSize: 10.sp,
                //   fontWeight: FontWeight.w500,
                //   color: Colors.grey.shade600,
                // ),
                SizedBox(height: 4.h),
                GlobalText(
                  text: 'We’ve sent a verification code to your mobile'.tr,
                  fontSize: 10.sp,
                  fontWeight: FontWeight.w500,
                  color: Colors.grey.shade600,
                ),
                SizedBox(
                  height: 0.4.h,
                ),
                Row(
                  children: [
                    SizedBox(
                      width: 5.w,
                    ),
                    GlobalText(
                      text: '📞 +91 ${widget.contactNumber}',
                      fontSize: 10.sp,
                      fontWeight: FontWeight.w500,
                      color: Colors.grey.shade600,
                    ),
                    SizedBox(
                      width: 3.w,
                    ),
                    GestureDetector(
                      onTap: () {
                        Navigator.pop(context);
                      },
                      child: GradientText(
                        isUnderlined: true,
                        text: "Edit number",
                        fontSize: 10.sp,
                        fontWeight: FontWeight.w500,
                        textAlign: TextAlign.right,
                      ),
                    ),
                    // GlobalText(text: "Edit number",fontSize: 10.sp,fontWeight: FontWeight.w500,color: Colors.grey.shade600,textAlign: TextAlign.right,)
                  ],
                ),
                SizedBox(height: 4.h),

                // OTP Input Fields using Pinput
                Pinput(
                  length: 4,
                  controller: _pinPutController,
                  focusNode: _pinPutFocusNode,
                  defaultPinTheme: defaultPinTheme,
                  separatorBuilder: (index) => SizedBox(width: 6.w),
                  onCompleted: (pin) {
                    context.read<apiProvider>().otpCode = pin.toString();
                  },
                  onChanged: (value) {
                    context.read<apiProvider>().otpCode = value.toString();
                  },
                ),
                SizedBox(height: 5.h),
                // Timer text - Only show when timer is active
                if (_isTimerActive) ...[
                  GlobalText(
                    text:
                        '${(_start ~/ 60).toString()}:${(_start % 60).toString().padLeft(2, '0')}',
                    fontSize: 12.sp,
                    fontWeight: FontWeight.w500,
                  ),
                  SizedBox(height: 2.h),
                ],
                // Resend code text (shown after timer ends)
                if (!_isTimerActive) ...[
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      GlobalText(
                        text: 'resendPrompt'.tr,
                        fontSize: 11.sp,
                        color: Colors.grey.shade600,
                      ),
                      GestureDetector(
                        onTap: () async {
                          setState(() {
                            _isResending = true;
                          });
                          await context.read<apiProvider>().Resendotp(context);
                          setState(() {
                            _isResending = false;
                            _startTimer();
                          });
                        },
                        child: _isResending
                            ? const SizedBox(
                                width: 20,
                                height: 20,
                                child: CircularProgressIndicator(
                                  strokeWidth: 2,
                                  valueColor: AlwaysStoppedAnimation<Color>(
                                    ThemeConstants.primary,
                                  ),
                                ),
                              )
                            : GradientText(
                                text: 'resend'.tr,
                                fontSize: 11.sp,
                                fontWeight: FontWeight.w500,
                              ),
                      ),
                    ],
                  ),
                  SizedBox(height: 8.h),
                ] else ...[
                  SizedBox(height: 8.h),
                ],
                // Verify button
                Center(
                  child: GlobalAnimateButton(
                    text: 'verify'.tr,
                    width: 100.w,
                    height: 6.0.h,
                    fontSize: 12.sp,
                    onPressed: (startLoading, stopLoading, btnState) async {
                      startLoading();
                      await context.read<apiProvider>().VerifyOtp(context);
                      stopLoading();
                    },
                  ),
                ),
                SizedBox(height: 10.h),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
