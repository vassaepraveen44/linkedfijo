import 'package:flutter/material.dart';
import 'package:flutter_starter_kit/constants/theme_constants.dart';

class GlobalGradientContainer extends StatelessWidget {
  final Widget? child;
  final double borderRadius;
  final EdgeInsetsGeometry? padding;
  final EdgeInsetsGeometry? margin;
  final BoxBorder? border;
  final Alignment alignment;
  final height;

  const GlobalGradientContainer({
    Key? key,
    this.child,
    this.borderRadius = 24.0,
    this.padding,
    required this.height,
    this.margin,
    this.border,
    this.alignment = Alignment.center,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Container(
      height: height,
      margin: margin,
      padding: padding,
      alignment: alignment,
      decoration: BoxDecoration(
        gradient: ThemeConstants.kAppGradient,
        borderRadius: BorderRadius.circular(borderRadius),
        border: border, // e.g., Border.all(color: Colors.white, width: 2.0)
      ),
      child: child,
    );
  }
}
