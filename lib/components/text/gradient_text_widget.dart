import 'package:flutter/material.dart';
import 'package:flutter_starter_kit/constants/theme_constants.dart';
import 'package:google_fonts/google_fonts.dart';

/// A widget that renders text with a gradient shader.
///
/// Defaults to a Google Font (Quicksand) but allows overriding with a custom [TextStyle]
/// or any Google Font by name.
class GradientText extends StatelessWidget {
  /// The text content to display.
  final String text;

  /// Font size when using the default or named Google Font.
  final double fontSize;

  /// Font weight when using the default or named Google Font.
  final FontWeight fontWeight;

  /// Alignment of the text.
  final TextAlign textAlign;

  /// Gradient to apply to the text.
  final Gradient gradient;

  /// Optional custom text style.
  ///
  /// If provided, this style will be used instead of the default or named Google Font style.
  final TextStyle? textStyle;

  /// Optional Google Font family name (e.g., 'Poppins', 'Roboto').
  ///
  /// Defaults to 'Quicksand' if not provided.
  final String fontFamily;
  // Add new property for underline
  final bool isUnderlined;

  const GradientText({
    Key? key,
    required this.text,
    this.fontSize = 24.0,
    this.fontWeight = FontWeight.w600,
    this.textAlign = TextAlign.center,
    this.gradient = ThemeConstants.kAppGradient,
    this.textStyle,
    this.fontFamily = 'Inter',
    this.isUnderlined = false,  // Default to no underline
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final TextStyle effectiveStyle = textStyle ??
        GoogleFonts.getFont(
          fontFamily,
          fontSize: fontSize,
          fontWeight: fontWeight,
          color: Colors.white,
          decoration: isUnderlined ? TextDecoration.underline : TextDecoration.none,  // Add underline if specified
        );

    return ShaderMask(
      blendMode: BlendMode.srcIn,
      shaderCallback: (Rect bounds) {
        return gradient.createShader(
          Rect.fromLTWH(0, 0, bounds.width, bounds.height),
        );
      },
      child: Text(
        text,
        textAlign: textAlign,
        style: effectiveStyle,
      ),
    );
  }
}
