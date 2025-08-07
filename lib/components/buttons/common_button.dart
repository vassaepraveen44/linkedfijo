import 'package:flutter/material.dart';
import 'package:flutter_starter_kit/components/text/text_widget.dart';
import 'package:flutter_starter_kit/constants/theme_constants.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:sizer/sizer.dart';

class Commonbutton extends StatelessWidget {
  final String button;
  final double horizontalpadding, verticalPadding, borderRadiusValue;
  final VoidCallback ontapped;
  final Color bgcolor, bordercolor, textclr;
  final double borderwidth;
  final FontWeight txtweight;
  final double fonttext;

  const Commonbutton({
    required this.button,
    required this.ontapped,
    required this.horizontalpadding,
    required this.verticalPadding,
    required this.bgcolor,
    required this.borderwidth,
    required this.bordercolor,
    required this.textclr,
    required this.txtweight,
    required this.fonttext,
    required this.borderRadiusValue,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(
          horizontal: horizontalpadding, vertical: verticalPadding),
      child: ElevatedButton(
          style: ElevatedButton.styleFrom(
            elevation: 0,
            shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(borderRadiusValue),
                side: BorderSide(width: borderwidth, color: bordercolor)),
            backgroundColor: bgcolor,
            minimumSize: Size(MediaQuery.of(context).size.width, 50),
          ),
          onPressed: ontapped,
          child: Text(
            button,
            style: GoogleFonts.inter(
              fontSize: fonttext,
              color: textclr,
              fontWeight: txtweight,
            ),
          )),
    );
  }
}

class CustomChatButton extends StatelessWidget {
  final String buttonText;
  final Color buttonBgColor, textColor, chatIconColor;
  final VoidCallback buttonTap;
  final String iconName;
  final bool isshowImage;
  const CustomChatButton(
      {super.key,
      required this.buttonText,
      required this.buttonTap,
      required this.buttonBgColor,
      required this.textColor,
      required this.chatIconColor,
      required this.iconName,
      required this.isshowImage});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 7.1.h,
      child: ElevatedButton(
          style: ElevatedButton.styleFrom(
              shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12)),
              backgroundColor: buttonBgColor),
          onPressed: buttonTap,
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              isshowImage
                  ? Image.asset(
                      iconName,
                      height: 2.2.h,
                      color: ThemeConstants.whiteBackgroundCLR,
                    )
                  : const SizedBox.shrink(),
              SizedBox(
                width: 1.2.w,
              ),
              GlobalText(
                text: buttonText,
                fontSize: 9.sp,
                color: textColor,
                fontWeight: FontWeight.w500,
              ),
            ],
          )),
    );
  }
}

class BorderChatButton extends StatelessWidget {
  final String buttonText;
  final Color buttonBgColor, textColor;
  final VoidCallback buttonTap;

  const BorderChatButton({
    super.key,
    required this.buttonText,
    required this.buttonTap,
    required this.buttonBgColor,
    required this.textColor,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 7.1.h,
      child: ElevatedButton(
          style: ElevatedButton.styleFrom(
              side: const BorderSide(width: 0.7, color: ThemeConstants.primary),
              shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(10)),
              backgroundColor: buttonBgColor),
          onPressed: buttonTap,
          child: GlobalText(
            text: buttonText,
            fontSize: 9.sp,
            color: textColor,
            fontWeight: FontWeight.w500,
          )),
    );
  }
}
