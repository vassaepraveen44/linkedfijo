import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:sizer/sizer.dart';

import '../../../components/text/text_widget.dart';
import '../../../constants/image_constants.dart';
import '../../../constants/theme_constants.dart';

class HomeTutorCard extends StatefulWidget {
  const HomeTutorCard({
    Key? key,
    this.imageUrl,
    required double avatarLeft,
    required double avatarTop,
    required double avatarHeight,
    required double avatarWidth,
    required this.title,
    required this.subtitle,
    required this.location,
    required this.gradelevel,
    required this.bookmarkTap,
    required this.viewStatus,
    required this.postedOn,
    required this.postDetailsView,
    this.jobcardTap,
    required this.time,
    required this.mode,
  })  : avatarLeft = avatarLeft,
        avatarTop = avatarTop,
        avatarHeight = avatarHeight,
        avatarWidth = avatarWidth,
        super(key: key);

  final String? imageUrl;
  final double avatarLeft;
  final double avatarTop;
  final double avatarHeight;
  final double avatarWidth;

  final String title, subtitle, time, location, mode;

  final String viewStatus, postedOn;
  final String postDetailsView;
  final VoidCallback bookmarkTap;
  final VoidCallback? jobcardTap;

  final dynamic gradelevel;

  @override
  State<HomeTutorCard> createState() => _HomeTutorCardState();
}

class _HomeTutorCardState extends State<HomeTutorCard> {
  bool wishList = false;

  @override
  Widget build(BuildContext context) {
    final avatarPath = widget.imageUrl ?? ImageConstants.profile;

    return Stack(
      children: [
        CustomPaint(
          painter: RPSHomeCustomPainter(),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Padding(
                padding: EdgeInsets.only(left: 20.w, top: 2.h, right: 5.w),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        GlobalText(
                          text: widget.title,
                          color: ThemeConstants.backgroundColorDark,
                          fontWeight: FontWeight.bold,
                          fontSize: 10.sp,
                        ),
                        GlobalText(
                          text: widget.subtitle,
                          style: GoogleFonts.inter(
                            color: ThemeConstants.blackColor.withOpacity(0.7),
                            fontWeight: FontWeight.w400,
                            fontSize: 10.sp,
                          ),
                        ),
                      ],
                    ),
                    Row(
                      children: [
                        Card(
                          elevation: 0,
                          color: Colors.grey.shade100,
                          shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(0.6.h)),
                          child: Padding(
                              padding: const EdgeInsets.all(6.0),
                              child: GlobalText(
                                text: widget.viewStatus,
                                style: GoogleFonts.inter(
                                    fontSize: 8.sp,
                                    color: ThemeConstants.greytext),
                              )),
                        ),
                        SizedBox(width: 2.w),
                        InkWell(
                          onTap: () => setState(() => wishList = !wishList),
                          child: wishList
                              ? ShaderMask(
                                  shaderCallback: (Rect bounds) {
                                    return ThemeConstants.kAppGradient
                                        .createShader(bounds);
                                  },
                                  child: Icon(
                                    Icons.bookmark,
                                    size: 3.h,
                                    color: Colors.white,
                                  ),
                                )
                              : Icon(
                                  Icons.bookmark_outline,
                                  color: ThemeConstants.greytext,
                                  size: 3.h,
                                  weight: 1,
                                ),
                        ),
                      ],
                    )
                  ],
                ),
              ),
              SizedBox(height: 1.5.h),
              Padding(
                padding: EdgeInsets.only(left: 7.w),
                child: Row(
                  children: [
                    GlobalText(
                      fontSize: 8.sp,
                      fontWeight: FontWeight.w600,
                      color: ThemeConstants.blackColor,
                      text: "Grade level",
                    ),
                    GlobalText(
                      fontSize: 8.sp,
                      fontWeight: FontWeight.w500,
                      color: ThemeConstants.greytext,
                      text: " - ${widget.gradelevel}",
                    ),
                  ],
                ),
              ),
              SizedBox(height: 1.h),
              Padding(
                padding: EdgeInsets.only(left: 6.5.w),
                child: Row(
                  children: [
                    Icon(
                      Icons.location_on_outlined,
                      color: ThemeConstants.greytext,
                      size: 1.5.h,
                    ),
                    SizedBox(
                      width: 1.w,
                    ),
                    GlobalText(
                      text: widget.location,
                      fontSize: 8.sp,
                      color: ThemeConstants.greytext,
                      fontWeight: FontWeight.w400,
                    ),
                  ],
                ),
              ),
              SizedBox(height: 1.h),
              Padding(
                padding: EdgeInsets.only(left: 7.w),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Padding(
                        padding: EdgeInsets.only(top: 2),
                        child:
                            // Image.asset(ImageConstants.amountCash, height: 1.h),
                            Icon(
                          Icons.access_time,
                          size: 1.6.h,
                          color: ThemeConstants.greytext,
                        )),
                    SizedBox(width: 1.w),
                    Row(
                      children: [
                        GlobalText(
                          text: "Timings: ",
                          style: GoogleFonts.inter(
                            fontSize: 8.sp,
                            fontWeight: FontWeight.w600,
                            color: ThemeConstants.blackColor,
                          ),
                        ),
                        GlobalText(
                          text: widget.time,
                          style: GoogleFonts.inter(
                            fontSize: 8.sp,
                            fontWeight: FontWeight.w500,
                            color: ThemeConstants.greytext,
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
              SizedBox(height: 1.h),
              Padding(
                padding: EdgeInsets.only(left: 7.w),
                child: Row(
                  children: [
                    GlobalText(
                        text: "Mode : ",
                        fontSize: 8.sp,
                        fontWeight: FontWeight.w500,
                        color: ThemeConstants.blackColor),
                    GlobalText(
                        text: widget.mode,
                        fontSize: 8.sp,
                        fontWeight: FontWeight.w500,
                        color: ThemeConstants.greytext),
                  ],
                ),
              ),
              SizedBox(height: 2.h),
              Align(
                alignment: Alignment.bottomRight,
                child: Padding(
                  padding: EdgeInsets.only(right: 6.w, bottom: 2.h),
                  child: GlobalText(
                      text: "posted on : ${widget.postedOn}",
                      fontSize: 7.sp,
                      fontWeight: FontWeight.w500,
                      color: ThemeConstants.greytext),
                ),
              ),
              SizedBox(height: 1.h),
            ],
          ),
        ),
        Positioned(
          left: widget.avatarLeft,
          top: widget.avatarTop,
          child: Container(
            height: widget.avatarHeight,
            width: widget.avatarWidth,
            decoration: BoxDecoration(
              color: Colors.white,
              shape: BoxShape.circle,
              border: Border.all(
                color: ThemeConstants.bordercolor,
                width: 1.5,
              ),
              boxShadow: const [ThemeConstants.customBoxShadow],
            ),
            child: ClipOval(
              child: Image.asset(
                avatarPath,
                fit: BoxFit.contain,
              ),
            ),
          ),
        ),
      ],
    );
  }
}

class RPSHomeCustomPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    Path path_0 = Path();
    path_0.moveTo(size.width * 0.9574468, size.height * 0.05319149);
    path_0.lineTo(size.width * 0.1749295, size.height * 0.05319149);
    path_0.cubicTo(
        size.width * 0.1668846,
        size.height * 0.05319149,
        size.width * 0.1607301,
        size.height * 0.06752181,
        size.width * 0.1613564,
        size.height * 0.08356277);
    path_0.cubicTo(
        size.width * 0.1698314,
        size.height * 0.3006037,
        size.width * 0.09848218,
        size.height * 0.3068473,
        size.width * 0.04689229,
        size.height * 0.2819803);
    path_0.cubicTo(
        size.width * 0.03809495,
        size.height * 0.2777399,
        size.width * 0.02925532,
        size.height * 0.2905479,
        size.width * 0.02925532,
        size.height * 0.3086468);
    path_0.lineTo(size.width * 0.02925532, size.height * 0.9095745);
    path_0.cubicTo(
        size.width * 0.02925532,
        size.height * 0.9242606,
        size.width * 0.03520904,
        size.height * 0.9361702,
        size.width * 0.04255319,
        size.height * 0.9361702);
    path_0.lineTo(size.width * 0.9574468, size.height * 0.9361702);
    path_0.cubicTo(
        size.width * 0.9647899,
        size.height * 0.9361702,
        size.width * 0.9707447,
        size.height * 0.9242606,
        size.width * 0.9707447,
        size.height * 0.9095745);
    path_0.lineTo(size.width * 0.9707447, size.height * 0.07978723);
    path_0.cubicTo(
        size.width * 0.9707447,
        size.height * 0.06509894,
        size.width * 0.9647899,
        size.height * 0.05319149,
        size.width * 0.9574468,
        size.height * 0.05319149);
    path_0.close();
    canvas.drawShadow(path_0, Colors.black.withOpacity(0.6), 5, false);

    Paint paint_0_fill = Paint()..style = PaintingStyle.fill;
    paint_0_fill.color = Colors.white.withOpacity(1.0);
    canvas.drawPath(path_0, paint_0_fill);

    Path path_1 = Path();
    path_1.moveTo(size.width * 0.9574468, size.height * 0.05319149);
    path_1.lineTo(size.width * 0.1749295, size.height * 0.05319149);
    path_1.cubicTo(
        size.width * 0.1668846,
        size.height * 0.05319149,
        size.width * 0.1607301,
        size.height * 0.06752181,
        size.width * 0.1613564,
        size.height * 0.08356277);
    path_1.cubicTo(
        size.width * 0.1698314,
        size.height * 0.3006037,
        size.width * 0.09848218,
        size.height * 0.3068473,
        size.width * 0.04689229,
        size.height * 0.2819803);
    path_1.cubicTo(
        size.width * 0.03809495,
        size.height * 0.2777399,
        size.width * 0.02925532,
        size.height * 0.2905479,
        size.width * 0.02925532,
        size.height * 0.3086468);
    path_1.lineTo(size.width * 0.02925532, size.height * 0.9095745);
    path_1.cubicTo(
        size.width * 0.02925532,
        size.height * 0.9242606,
        size.width * 0.03520904,
        size.height * 0.9361702,
        size.width * 0.04255319,
        size.height * 0.9361702);
    path_1.lineTo(size.width * 0.9574468, size.height * 0.9361702);
    path_1.cubicTo(
        size.width * 0.9647899,
        size.height * 0.9361702,
        size.width * 0.9707447,
        size.height * 0.9242606,
        size.width * 0.9707447,
        size.height * 0.9095745);
    path_1.lineTo(size.width * 0.9707447, size.height * 0.07978723);
    path_1.cubicTo(
        size.width * 0.9707447,
        size.height * 0.06509894,
        size.width * 0.9647899,
        size.height * 0.05319149,
        size.width * 0.9574468,
        size.height * 0.05319149);
    path_1.close();
    canvas.drawShadow(path_1, Colors.black.withOpacity(0.6), 5, false);
    Paint paint_1_stroke = Paint()
      ..style = PaintingStyle.stroke
      ..strokeWidth = size.width * 0.002660889;
    paint_1_stroke.color = Color(0xffE5E5E5).withOpacity(1.0);
    canvas.drawPath(path_1, paint_1_stroke);

    Paint paint_1_fill = Paint()..style = PaintingStyle.fill;
    paint_1_fill.color = Color.fromARGB(255, 255, 255, 255).withOpacity(1.0);
    canvas.drawPath(path_1, paint_1_fill);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) {
    return true;
  }
}
