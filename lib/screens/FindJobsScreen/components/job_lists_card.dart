import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_starter_kit/components/text/text_widget.dart';
import 'package:flutter_starter_kit/constants/image_constants.dart';
import 'package:flutter_starter_kit/constants/theme_constants.dart';
import 'package:flutter_starter_kit/providers/home_job_listings_provider.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'package:sizer/sizer.dart';
import 'package:timeago/timeago.dart' as timeago;

class JobListsCard extends StatefulWidget {
  JobListsCard({
    Key? key,
    this.imageUrl,
    required double avatarLeft,
    required double avatarTop,
    required double avatarHeight,
    required double avatarWidth,
    required this.title,
    required this.subtitle,
    required this.location,
    required this.amountRate,
    required this.bookmarkTap,
    required this.workDescription,
    required this.worktypeDescription,
    required this.workExperienceDescription,
    required this.viewStatus,
    required this.postStatus,
    required this.postDetailsView,
    this.jobcardTap,
    required this.wishList,
    required this.isViewed,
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

  final String title,
      subtitle,
      location,
      amountRate,
      workDescription,
      worktypeDescription,
      workExperienceDescription;
  final String viewStatus, postStatus;
  final String postDetailsView;
  final VoidCallback bookmarkTap;
  final VoidCallback? jobcardTap;
  bool? isViewed;
  bool wishList = false;
  @override
  State<JobListsCard> createState() => _JobListsCardState();
}

class _JobListsCardState extends State<JobListsCard> {
// Convert your string to DateTime and use timeago
  String getTimeAgo(String? dateStr) {
    if (dateStr == null || dateStr.isEmpty) return 'N/A';
    try {
      final dateTime = DateTime.parse(dateStr);
      return timeago.format(dateTime);
    } catch (e) {
      return 'N/A';
    }
  }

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
                            color: ThemeConstants.greytext,
                            fontWeight: FontWeight.w400,
                            fontSize: 10.sp,
                          ),
                        ),
                      ],
                    ),
                    Row(
                      children: [
                        if (widget.isViewed!)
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
                        // ... existing code ...
                        InkWell(
                          onTap: widget.bookmarkTap,
                          child: widget.wishList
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
                                ),
                        ),
                      ],
                    )
                  ],
                ),
              ),
              SizedBox(height: 1.h),
              Padding(
                padding: EdgeInsets.only(left: 6.w),
                child: Row(
                  children: [
                    const Icon(
                      Icons.location_on_outlined,
                      color: ThemeConstants.greytext,
                      size: 18,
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
                padding: EdgeInsets.only(left: 6.w),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Padding(
                      padding: const EdgeInsets.only(bottom: 3),
                      child: Image.asset(ImageConstants.amountCash, height: 12),
                    ),
                    SizedBox(width: 1.w),
                    GlobalText(
                      text: widget.amountRate,
                      style: GoogleFonts.inter(
                        fontSize: 8.sp,
                        fontWeight: FontWeight.w500,
                        color: ThemeConstants.backgroundColorDark,
                      ),
                    )
                  ],
                ),
              ),
              SizedBox(height: 1.h),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  Card(
                    elevation: 0,
                    color: Colors.grey.shade100,
                    shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(1.h)),
                    child: Padding(
                      padding: const EdgeInsets.all(8.0),
                      child: Row(
                        children: [
                          Image.asset(
                            ImageConstants.workFromHome,
                            height: 1.3.h,
                          ),
                          SizedBox(width: 1.w),
                          GlobalText(
                            text: widget.workDescription,
                            style: GoogleFonts.inter(
                                fontSize: 7.sp, color: ThemeConstants.greytext),
                          )
                        ],
                      ),
                    ),
                  ),
                  Card(
                    elevation: 0,
                    color: Colors.grey.shade100,
                    shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(1.h)),
                    child: Padding(
                      padding: const EdgeInsets.all(8.0),
                      child: Row(
                        children: [
                          Image.asset(
                            ImageConstants.fullTimeIcon,
                            height: 1.3.h,
                          ),
                          SizedBox(width: 1.w),
                          GlobalText(
                            text: widget.worktypeDescription,
                            style: GoogleFonts.inter(
                                fontSize: 7.sp, color: ThemeConstants.greytext),
                          )
                        ],
                      ),
                    ),
                  ),
                  Card(
                    elevation: 0,
                    color: Colors.grey.shade100,
                    shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(1.h)),
                    child: Padding(
                      padding: const EdgeInsets.all(8.0),
                      child: Row(
                        children: [
                          const Icon(Icons.hourglass_bottom,
                              size: 15, color: ThemeConstants.greytext),
                          SizedBox(width: 1.w),
                          SizedBox(
                            width: 20.w,
                            child: GlobalText(
                              overflow: TextOverflow.ellipsis,
                              text: widget.workExperienceDescription,
                              style: GoogleFonts.inter(
                                  fontSize: 8.sp,
                                  color: ThemeConstants.greytext),
                            ),
                          )
                        ],
                      ),
                    ),
                  ),
                ],
              ),
              SizedBox(height: 1.h),
              Padding(
                padding: EdgeInsets.only(left: 6.w, right: 6.w, bottom: 2.h),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    GlobalText(
                      text: getTimeAgo(widget.postDetailsView),
                      fontSize: 7.sp,
                      fontWeight: FontWeight.w500,
                      color: ThemeConstants.postStatusColor,
                    ),
                    Card(
                      color: Colors.red.shade50,
                      elevation: 0,
                      shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(1.h)),
                      child: Padding(
                        padding: const EdgeInsets.all(8.0),
                        child: Row(
                          children: [
                            Image.asset(
                              "assets/icons/fire_icon.png",
                              height: 1.2.h,
                            ),
                            GlobalText(
                              text: widget.postStatus,
                              style: GoogleFonts.inter(
                                  fontSize: 7.sp,
                                  fontWeight: FontWeight.w500,
                                  color: Colors.red),
                            ),
                          ],
                        ),
                      ),
                    )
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
                child: CachedNetworkImage(
                  imageUrl: avatarPath,
                  fit: BoxFit.contain,
                  placeholder: (context, url) => Center(
                    child: CircularProgressIndicator(),
                  ),
                  errorWidget: (context, url, error) => Center(
                    child: Icon(Icons.error),
                  ),
                ),
              )),
        ),
      ],
    );
  }
}

class JobLeftClipper extends CustomClipper<Path> {
  @override
  Path getClip(Size size) {
    Path path_0 = Path();
    path_0.moveTo(size.width * 0.9574468, size.height * 0.05080214);
    path_0.lineTo(size.width * 0.1749295, size.height * 0.05080214);
    path_0.cubicTo(
        size.width * 0.1668846,
        size.height * 0.05080214,
        size.width * 0.1607301,
        size.height * 0.06520909,
        size.width * 0.1613564,
        size.height * 0.08133583);
    path_0.cubicTo(
        size.width * 0.1698314,
        size.height * 0.2995374,
        size.width * 0.09848218,
        size.height * 0.3058144,
        size.width * 0.04689229,
        size.height * 0.2808144);
    path_0.cubicTo(
        size.width * 0.03809495,
        size.height * 0.2765513,
        size.width * 0.02925532,
        size.height * 0.2894278,
        size.width * 0.02925532,
        size.height * 0.3076235);
    path_0.lineTo(size.width * 0.02925532, size.height * 0.9117647);
    path_0.cubicTo(
        size.width * 0.02925532,
        size.height * 0.9265294,
        size.width * 0.03520904,
        size.height * 0.9385027,
        size.width * 0.04255319,
        size.height * 0.9385027);
    path_0.lineTo(size.width * 0.9574468, size.height * 0.9385027);
    path_0.cubicTo(
        size.width * 0.9647899,
        size.height * 0.9385027,
        size.width * 0.9707447,
        size.height * 0.9265294,
        size.width * 0.9707447,
        size.height * 0.9117647);
    path_0.lineTo(size.width * 0.9707447, size.height * 0.07754011);
    path_0.cubicTo(
        size.width * 0.9707447,
        size.height * 0.06277326,
        size.width * 0.9647899,
        size.height * 0.05080214,
        size.width * 0.9574468,
        size.height * 0.05080214);
    path_0.close();
    return path_0;
  }

  @override
  bool shouldReclip(covariant CustomClipper<Path> oldClipper) => false;
}

class RPSCustomPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    Path path_0 = Path();
    path_0.moveTo(size.width * 0.9574468, size.height * 0.05080214);
    path_0.lineTo(size.width * 0.1749295, size.height * 0.05080214);
    path_0.cubicTo(
        size.width * 0.1668846,
        size.height * 0.05080214,
        size.width * 0.1607301,
        size.height * 0.06520909,
        size.width * 0.1613564,
        size.height * 0.08133583);
    path_0.cubicTo(
        size.width * 0.1698314,
        size.height * 0.2995374,
        size.width * 0.09848218,
        size.height * 0.3058144,
        size.width * 0.04689229,
        size.height * 0.2808144);
    path_0.cubicTo(
        size.width * 0.03809495,
        size.height * 0.2765513,
        size.width * 0.02925532,
        size.height * 0.2894278,
        size.width * 0.02925532,
        size.height * 0.3076235);
    path_0.lineTo(size.width * 0.02925532, size.height * 0.9117647);
    path_0.cubicTo(
        size.width * 0.02925532,
        size.height * 0.9265294,
        size.width * 0.03520904,
        size.height * 0.9385027,
        size.width * 0.04255319,
        size.height * 0.9385027);
    path_0.lineTo(size.width * 0.9574468, size.height * 0.9385027);
    path_0.cubicTo(
        size.width * 0.9647899,
        size.height * 0.9385027,
        size.width * 0.9707447,
        size.height * 0.9265294,
        size.width * 0.9707447,
        size.height * 0.9117647);
    path_0.lineTo(size.width * 0.9707447, size.height * 0.07754011);
    path_0.cubicTo(
        size.width * 0.9707447,
        size.height * 0.06277326,
        size.width * 0.9647899,
        size.height * 0.05080214,
        size.width * 0.9574468,
        size.height * 0.05080214);
    path_0.close();
    canvas.drawShadow(path_0, Colors.black.withOpacity(0.6), 5, false);

    Paint paint0Fill = Paint()..style = PaintingStyle.fill;
    paint0Fill.color = Colors.white.withOpacity(1.0);
    canvas.drawPath(path_0, paint0Fill);

    Path path_1 = Path();
    path_1.moveTo(size.width * 0.9574468, size.height * 0.05080214);
    path_1.lineTo(size.width * 0.1749295, size.height * 0.05080214);
    path_1.cubicTo(
        size.width * 0.1668846,
        size.height * 0.05080214,
        size.width * 0.1607301,
        size.height * 0.06520909,
        size.width * 0.1613564,
        size.height * 0.08133583);
    path_1.cubicTo(
        size.width * 0.1698314,
        size.height * 0.2995374,
        size.width * 0.09848218,
        size.height * 0.3058144,
        size.width * 0.04689229,
        size.height * 0.2808144);
    path_1.cubicTo(
        size.width * 0.03809495,
        size.height * 0.2765513,
        size.width * 0.02925532,
        size.height * 0.2894278,
        size.width * 0.02925532,
        size.height * 0.3076235);
    path_1.lineTo(size.width * 0.02925532, size.height * 0.9117647);
    path_1.cubicTo(
        size.width * 0.02925532,
        size.height * 0.9265294,
        size.width * 0.03520904,
        size.height * 0.9385027,
        size.width * 0.04255319,
        size.height * 0.9385027);
    path_1.lineTo(size.width * 0.9574468, size.height * 0.9385027);
    path_1.cubicTo(
        size.width * 0.9647899,
        size.height * 0.9385027,
        size.width * 0.9707447,
        size.height * 0.9265294,
        size.width * 0.9707447,
        size.height * 0.9117647);
    path_1.lineTo(size.width * 0.9707447, size.height * 0.07754011);
    path_1.cubicTo(
        size.width * 0.9707447,
        size.height * 0.06277326,
        size.width * 0.9647899,
        size.height * 0.05080214,
        size.width * 0.9574468,
        size.height * 0.05080214);
    path_1.close();
    canvas.drawShadow(path_1, Colors.black.withOpacity(0.6), 5, false);

    Paint paint1Stroke = Paint()
      ..style = PaintingStyle.stroke
      ..strokeWidth = size.width * 0.002660889;
    paint1Stroke.color = Color(0xFFE0E0E0);
    canvas.drawPath(path_1, paint1Stroke);

    Paint paint1Fill = Paint()..style = PaintingStyle.fill;
    paint1Fill.color = Colors.white.withOpacity(1.0);
    canvas.drawPath(path_1, paint1Fill);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) {
    return true;
  }
}
