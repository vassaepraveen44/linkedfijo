import 'dart:math';
import 'dart:ui' as ui;

import 'package:flutter/material.dart';
import 'package:sizer/sizer.dart';
import 'package:flutter_starter_kit/components/text/text_widget.dart';
import 'package:flutter_starter_kit/constants/image_constants.dart';
import 'package:flutter_starter_kit/constants/theme_constants.dart';
import 'package:flutter_starter_kit/utils/helpers/twl.dart';
import '../../BottomNavigaionbarScreen/quick_services_bottom_navigation2.dart';

class QuickServicesCard extends StatefulWidget {
  const QuickServicesCard({super.key});

  @override
  State<QuickServicesCard> createState() => _QuickServicesCardState();
}

class _QuickServicesCardState extends State<QuickServicesCard>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;

  @override
  void initState() {
    _controller =
        AnimationController(vsync: this, duration: const Duration(seconds: 3))
          ..repeat();
    super.initState();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        Twl.navigateToScreenAnimated(const QuickServicesBottomNavBar(),
            context: context);
      },
      child: Padding(
        padding: EdgeInsets.symmetric(horizontal: 2.0, vertical: 1.h),
        child: AnimatedBuilder(
          animation: _controller,
          builder: (context, child) {
            return CustomPaint(
              painter: AnimatedBorderPainter(animationValue: _controller.value),
              child: Container(
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(20),
                  boxShadow: const [ThemeConstants.customBoxShadow],
                ),
                child: Padding(
                  padding: EdgeInsets.symmetric(horizontal: 4.w, vertical: 3.h),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Row(
                        children: [
                          Image.asset(
                            ImageConstants.alltime,
                            height: 4.h,
                          ),
                          SizedBox(width: 3.w),
                          Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              GlobalText(
                                text: "Quick Services",
                                fontSize: 12.sp,
                                fontWeight: FontWeight.bold,
                              ),
                              SizedBox(height: 1.h),
                              GlobalText(
                                text: "Need it Fixed? Get help in Minutes",
                                fontSize: 9.sp,
                                color: ThemeConstants.blackColor,
                              ),
                            ],
                          ),
                        ],
                      ),
                      Container(
                        width: 20.w,
                        height: 5.h,
                        decoration: const BoxDecoration(
                          shape: BoxShape.circle,
                          color: Color(0xFFE8EAFF),
                        ),
                        child: const Icon(
                          Icons.arrow_forward,
                          color: Color(0xFF4169E1),
                          size: 24,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            );
          },
        ),
      ),
    );
  }
}

class AnimatedBorderPainter extends CustomPainter {
  final double animationValue;
  AnimatedBorderPainter({required this.animationValue});

  @override
  void paint(Canvas canvas, Size size) {
    final double strokeWidth = 4.0;
    final double radius = 20.0;

    // Define the full rounded rect path
    final RRect rect = RRect.fromRectAndRadius(
      Offset.zero & size,
      Radius.circular(radius),
    );
    final Path borderPath = Path()..addRRect(rect);

    final ui.PathMetric pathMetric = borderPath.computeMetrics().first;
    final double pathLength = pathMetric.length;

    // Start & end positions
    final double animatedStart = animationValue * pathLength;
    final double visibleLength = pathLength * 0.9; // show 90% of border
    final double animatedEnd = animatedStart + visibleLength;

    // Paint settings
    final Paint paint = Paint()
      ..strokeWidth = strokeWidth
      ..style = PaintingStyle.stroke
      ..shader = SweepGradient(
        colors: [
          const Color(0xFF7165E3),
          const Color(0xFFCBC7F9),
          const Color(0xFF7165E3),
        ],
        stops: const [0.0, 0.5, 1.0],
        startAngle: 0,
        endAngle: 2 * pi,
        transform: GradientRotation(2 * pi * animationValue),
      ).createShader(Rect.fromCircle(
        center: size.center(Offset.zero),
        radius: max(size.width, size.height),
      ));

    // If path wraps around, extract two segments
    Path animatedPath;
    if (animatedEnd <= pathLength) {
      animatedPath = pathMetric.extractPath(animatedStart, animatedEnd);
    } else {
      final Path firstPart = pathMetric.extractPath(animatedStart, pathLength);
      final Path secondPart =
          pathMetric.extractPath(0, animatedEnd - pathLength);
      animatedPath = Path()
        ..addPath(firstPart, Offset.zero)
        ..addPath(secondPart, Offset.zero);
    }

    canvas.drawPath(animatedPath, paint);
  }

  @override
  bool shouldRepaint(covariant AnimatedBorderPainter oldDelegate) =>
      oldDelegate.animationValue != animationValue;
}
