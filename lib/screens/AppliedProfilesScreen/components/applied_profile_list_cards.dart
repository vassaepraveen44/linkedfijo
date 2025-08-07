import 'package:flutter/material.dart';
import 'package:flutter_starter_kit/components/text/text_widget.dart';
import 'package:flutter_starter_kit/constants/image_constants.dart';
import 'package:flutter_starter_kit/constants/theme_constants.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:sizer/sizer.dart';

class AppliedProfileListsCards extends StatefulWidget {
  const AppliedProfileListsCards({
    Key? key,
    this.imageUrl,
    required double avatarLeft,
    required double avatarTop,
    required double avatarHeight,
    required double avatarWidth,
    required this.title,
    required this.subtitle,
    required this.location,
    required this.experience,
    required this.bookmarkTap,
    required this.viewStatus,
    required this.postedOn,
    required this.postDetailsView,
    this.jobcardTap,
    required this.amount,
    required this.skills,
    required this.appicationStatus,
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

  final String title, subtitle, amount, location, skills, appicationStatus;

  final String viewStatus, postedOn;
  final String postDetailsView;
  final VoidCallback bookmarkTap;
  final VoidCallback? jobcardTap;

  final dynamic experience;

  @override
  State<AppliedProfileListsCards> createState() =>
      _AppliedProfileListsCardsState();
}

class _AppliedProfileListsCardsState extends State<AppliedProfileListsCards> {
  bool wishList = false;

  @override
  Widget build(BuildContext context) {
    final avatarPath = widget.imageUrl ?? ImageConstants.profile;

    return Stack(
      children: [
        CustomPaint(
          painter: RPSCustomPainter(),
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
                child: GlobalText(
                  fontSize: 8.sp,
                  fontWeight: FontWeight.w500,
                  color: ThemeConstants.greytext,
                  text: "${widget.experience} Years Exp",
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
                  children: [
                    Padding(
                      padding: const EdgeInsets.only(bottom: 3),
                      child:
                          Image.asset(ImageConstants.amountCash, height: 1.h),
                    ),
                    SizedBox(width: 2.w),
                    GlobalText(
                      text: "₹${widget.amount} LPA",
                      style: GoogleFonts.inter(
                        fontSize: 8.sp,
                        fontWeight: FontWeight.w500,
                        color: ThemeConstants.backgroundColorDark,
                      ),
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
                        text: "Skills : ",
                        fontSize: 8.sp,
                        fontWeight: FontWeight.w500,
                        color: ThemeConstants.blackColor),
                    GlobalText(
                        text: widget.skills,
                        fontSize: 8.sp,
                        fontWeight: FontWeight.w500,
                        color: ThemeConstants.greytext),
                  ],
                ),
              ),
              SizedBox(height: 2.h),
              Padding(
                padding: EdgeInsets.only(right: 6.w, bottom: 2.h),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.end,
                  children: [
                    widget.appicationStatus == "Applied"
                        ? GlobalText(
                            text: "posted on : ${widget.postedOn}",
                            fontSize: 7.sp,
                            fontWeight: FontWeight.w500,
                            color: ThemeConstants.greytext)
                        : GlobalText(
                            text: widget.appicationStatus,
                            fontSize: 9.sp,
                            fontWeight: FontWeight.w500,
                            color: ThemeConstants.blackColor),
                    widget.appicationStatus == "Applied"
                        ? const SizedBox.shrink()
                        : SizedBox(width: 2.w),
                    if (widget.appicationStatus == "Shortlisted")
                      SizedBox(
                        width: 2.h,
                        height: 2.h,
                        child: Image.asset(ImageConstants.shortlisted),
                      ),
                    if (widget.appicationStatus == "Rejected")
                      SizedBox(
                        width: 2.h,
                        height: 2.h,
                        child: Image.asset(ImageConstants.rejected),
                      ),
                  ],
                ),
              )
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

class RPSCustomPainter extends CustomPainter {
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
