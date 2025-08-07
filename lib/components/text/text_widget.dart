import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:sizer/sizer.dart';

class GlobalText extends StatelessWidget {
  final String text;
  final double? fontSize;
  final FontWeight? fontWeight;
  final Color? color;
  final TextAlign? textAlign;
  final TextOverflow? overflow;
  final int? maxLines;
  final double? letterSpacing;
  final TextDecoration? decoration;
  final TextStyle? style;
  final String? googleFontName;
  final bool isUnderline;

  const GlobalText({
    Key? key,
    required this.text,
    this.fontSize,
    this.fontWeight,
    this.color,
    this.textAlign,
    this.overflow,
    this.maxLines,
    this.letterSpacing,
    this.decoration,
    this.style,
    this.googleFontName,
    this.isUnderline = false,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final String fontToUse = googleFontName ?? 'Inter';

    final defaultTextStyle = GoogleFonts.getFont(
      fontToUse,
      fontSize: fontSize ?? 14.0.sp,
      fontWeight: fontWeight ?? FontWeight.normal,
      color: color ?? Colors.black,
      letterSpacing: letterSpacing,
      decoration: isUnderline ? TextDecoration.underline : decoration,
      decorationColor: color, // Added this line to match underline color with text color
    );

    final finalStyle =
        style != null ? defaultTextStyle.merge(style) : defaultTextStyle;

    return Text(
      text,
      textAlign: textAlign,
      overflow: overflow,
      maxLines: maxLines,
      style: finalStyle,
    );
  }
}
