import 'package:flutter/material.dart';
import 'package:flutter_starter_kit/constants/theme_constants.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:sizer/sizer.dart';

class GlobalNormalButton extends StatefulWidget {
  final String text;
  final VoidCallback onPressed;
  final double? width;
  final double height;
  final double borderRadius;
  final TextStyle? textStyle;
  final double? fontSize;
  final FontWeight? fontWeight;
  final String? fontFamily;

  const GlobalNormalButton({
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
  _GlobalNormalButtonState createState() => _GlobalNormalButtonState();
}

class _GlobalNormalButtonState extends State<GlobalNormalButton> {
  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: widget.onPressed,
      child: Container(
        width: widget.width ?? 40.w,
        height: widget.height,
        decoration: BoxDecoration(
          gradient: ThemeConstants.kAppGradient,
          borderRadius: BorderRadius.circular(widget.borderRadius),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.1),
              spreadRadius: 0,
              blurRadius: 8,
              offset: const Offset(0, 4),
            ),
          ],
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
