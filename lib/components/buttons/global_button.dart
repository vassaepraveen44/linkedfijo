import 'package:flutter/material.dart';
import 'package:flutter_starter_kit/constants/theme_constants.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:flutter_spinkit/flutter_spinkit.dart';
import 'package:loading_icon_button/loading_icon_button.dart';
import 'package:sizer/sizer.dart';

class GlobalAnimateButton extends StatefulWidget {
  final String text;

  /// Signature matches ArgonButton's onTap: startLoading, stopLoading, btnState
  final onPressed;
  final double? width;
  final double height;
  final double borderRadius;
  final TextStyle? textStyle;
  final double? fontSize;
  final FontWeight? fontWeight;
  final String? fontFamily;

  const GlobalAnimateButton({
    Key? key,
    required this.text,
    required this.onPressed,
    this.width,
    this.height = 48.0,
    this.borderRadius = 8.0,
    this.textStyle,
    this.fontSize,
    this.fontWeight,
    this.fontFamily,
  }) : super(key: key);

  @override
  _GlobalAnimateButtonState createState() => _GlobalAnimateButtonState();
}

class _GlobalAnimateButtonState extends State<GlobalAnimateButton> {
  @override
  Widget build(BuildContext context) {
    return ArgonButton(
      width: widget.width ?? 40.w,
      height: widget.height,
      borderRadius: 18.0,
      elevation: 8,
      color: Colors.transparent,
      onTap: widget.onPressed,
      loader: Center(
        child: SpinKitRotatingCircle(
          color: ThemeConstants.primary,
          size: widget.height * 0.6,
        ),
      ),
      child: Container(
        decoration: BoxDecoration(
          gradient: ThemeConstants.kAppGradient,
          borderRadius: BorderRadius.circular(widget.borderRadius),
        ),
        alignment: Alignment.center,
        child: Text(
          widget.text,
          style: widget.textStyle ??
              GoogleFonts.getFont(
                widget.fontFamily ?? 'Inter',
                fontSize: widget.fontSize ?? 16.0,
                color: Colors.white,
                fontWeight: widget.fontWeight ?? FontWeight.w600,
              ),
        ),
      ),
    );
  }
}
