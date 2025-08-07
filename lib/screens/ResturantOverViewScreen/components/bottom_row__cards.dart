import 'package:flutter/material.dart';
import 'package:sizer/sizer.dart';

import '../../../components/text/text_widget.dart';
import '../../../constants/theme_constants.dart';

class BottomRowCards extends StatelessWidget {
  final String selectText;
  final Color? bgColor;
  final Gradient? bgGradient;
  final Color textColor, bordercolor;
  final VoidCallback? onTap;

  const BottomRowCards({
    Key? key,
    required this.selectText,
    this.bgColor,
    this.bgGradient,
    required this.textColor,
    this.onTap,
    required this.bordercolor,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Ink(
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(6),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.1),
            blurRadius: 8,
            offset: Offset(0, 4),
          ),
        ],
        border: Border.all(width: 0.2.w, color: bordercolor),
        // Apply gradient if non-null; else use solid color
        gradient: bgGradient,
        color: bgGradient == null ? bgColor : null,
      ),
      child: InkWell(
        hoverColor: ThemeConstants.whiteBackgroundCLR,
        // borderRadius: BorderRadius.circular(20),
        onTap: onTap, // handle taps
        child: Padding(
            padding: EdgeInsets.symmetric(horizontal: 4.5.w, vertical: 1.2.h),
            child: GlobalText(
              textAlign: TextAlign.center,
              text: selectText,
              fontSize: 9.sp,
              color: textColor,
              fontWeight: FontWeight.w500,
            )),
      ),
    );
  }
}
