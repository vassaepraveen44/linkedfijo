import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_starter_kit/components/text/text_widget.dart';
import 'package:flutter_starter_kit/constants/image_constants.dart';
import 'package:flutter_starter_kit/constants/theme_constants.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:sizer/sizer.dart';

class AppliedJobListsCard extends StatefulWidget {
  AppliedJobListsCard({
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
    required this.isViewed,
    this.jobcardTap,
    this.jobStatus = JobStatus.applied,
    required this.imageIcon,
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
  final IconData imageIcon;

  /// The current job status to drive the progress bar
  final JobStatus jobStatus;

  @override
  State<AppliedJobListsCard> createState() => _AppliedJobListsCardState();
}

class _AppliedJobListsCardState extends State<AppliedJobListsCard> {
  bool wishList = false;

  /// Map a single [JobStatus] to the 4-step [StepStatus] list
  List<StepStatus> _buildStepStatuses(JobStatus status) {
    switch (status) {
      case JobStatus.applied:
        return [
          StepStatus.completed,
          StepStatus.pending,
          StepStatus.pending,
          StepStatus.pending,
        ];
      case JobStatus.rejected:
        return [
          StepStatus.completed,
          StepStatus.failed,
          StepStatus.pending,
          StepStatus.pending,
        ];
      case JobStatus.shortlisted:
        return [
          StepStatus.completed,
          StepStatus.completed,
          StepStatus.pending,
          StepStatus.pending,
        ];
      case JobStatus.notSelected:
        return [
          StepStatus.completed,
          StepStatus.completed,
          StepStatus.failed,
          StepStatus.pending,
        ];
      case JobStatus.selected:
        return [
          StepStatus.completed,
          StepStatus.completed,
          StepStatus.completed,
          StepStatus.pending,
        ];
      case JobStatus.notHired:
        return [
          StepStatus.completed,
          StepStatus.completed,
          StepStatus.completed,
          StepStatus.failed,
        ];
      case JobStatus.hired:
        return [
          StepStatus.completed,
          StepStatus.completed,
          StepStatus.completed,
          StepStatus.completed,
        ];
    }
  }

  @override
  Widget build(BuildContext context) {
    final avatarPath = widget.imageUrl ?? ImageConstants.profile;
    final statuses = _buildStepStatuses(widget.jobStatus);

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
                        // InkWell(
                        //   onTap: () => setState(() => wishList = !wishList),
                        //   child: wishList
                        //       ? ShaderMask(
                        //           shaderCallback: (Rect bounds) {
                        //             return ThemeConstants.kAppGradient
                        //                 .createShader(bounds);
                        //           },
                        //           child: Icon(
                        //             Icons.bookmark,
                        //             size: 3.h,
                        //             color: Colors.white,
                        //           ),
                        //         )
                        //       : Icon(
                        //           Icons.bookmark_outline,
                        //           color: ThemeConstants.greytext,
                        //           size: 3.h,
                        //         ),
                        // ),
                        InkWell(
                            onTap: widget.bookmarkTap,

                            // () => setState(() => wishList = !wishList),
                            child: ShaderMask(
                              shaderCallback: (Rect bounds) {
                                return ThemeConstants.kAppGradient
                                    .createShader(bounds);
                              },
                              child: Icon(
                                widget.imageIcon,
                                size: 3.h,
                                color: Colors.white,
                              ),
                            )
                            // : Icon(
                            //     imageIcon,
                            //     color: ThemeConstants.greytext,
                            //     size: 3.h,
                            //   ),
                            ),
// ... existing code ...
                      ],
                    )
                  ],
                ),
              ),
              SizedBox(height: 2.h),
              Padding(
                padding: EdgeInsets.only(left: 6.w),
                child: Row(
                  children: [
                    const Icon(Icons.location_on_outlined,
                        color: ThemeConstants.greytext, size: 18),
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
              SizedBox(
                height: 2.1.h,
              ),

//work
              Padding(
                padding: EdgeInsets.only(left: 6.w),
                child: GlobalText(
                  text: widget.worktypeDescription,
                  style: GoogleFonts.inter(
                    fontSize: 8.sp,
                    fontWeight: FontWeight.w500,
                    color: ThemeConstants.backgroundColorDark,
                  ),
                ),
              ),

              // Progress bar
              SizedBox(
                height: 4.h,
              ),
              DynamicStepProgress(statuses: statuses),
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
                border:
                    Border.all(color: ThemeConstants.bordercolor, width: 1.5),
                boxShadow: const [ThemeConstants.customBoxShadow],
              ),
              child: ClipOval(
                child: CachedNetworkImage(
                  imageUrl: avatarPath,
                  fit: BoxFit.contain,
                  placeholder: (context, url) => CircularProgressIndicator(),
                  errorWidget: (context, url, error) => Icon(Icons.error),
                ),
              )),
        ),
      ],
    );
  }
}

// class JobLeftClipper extends CustomClipper<Path> {
//   @override
//   Path getClip(Size size) {
//     Path path = Path();
//     path.moveTo(size.width * 0.9574, size.height * 0.0508);
//     path.lineTo(size.width * 0.1749, size.height * 0.0508);
//     path.cubicTo(size.width * 0.1669, size.height * 0.0508, size.width * 0.1607,
//         size.height * 0.0652, size.width * 0.1614, size.height * 0.0813);
//     path.cubicTo(size.width * 0.1698, size.height * 0.2995, size.width * 0.0985,
//         size.height * 0.3058, size.width * 0.0469, size.height * 0.2808);
//     path.cubicTo(size.width * 0.0381, size.height * 0.2766, size.width * 0.0293,
//         size.height * 0.2894, size.width * 0.0293, size.height * 0.3076);
//     path.lineTo(size.width * 0.0293, size.height * 0.9118);
//     path.cubicTo(size.width * 0.0293, size.height * 0.9265, size.width * 0.0352,
//         size.height * 0.9385, size.width * 0.0426, size.height * 0.9385);
//     path.lineTo(size.width * 0.9574, size.height * 0.9385);
//     path.cubicTo(size.width * 0.9648, size.height * 0.9385, size.width * 0.9707,
//         size.height * 0.9265, size.width * 0.9707, size.height * 0.9118);
//     path.lineTo(size.width * 0.9707, size.height * 0.0775);
//     path.cubicTo(size.width * 0.9707, size.height * 0.0628, size.width * 0.9648,
//         size.height * 0.0508, size.width * 0.9574, size.height * 0.0508);
//     path.close();
//     return path;
//   }

//   @override
//   bool shouldReclip(CustomClipper<Path> oldClipper) => false;
// }

// class RPSCustomPainter extends CustomPainter {
//   @override
//   void paint(Canvas canvas, Size size) {
//     final path = JobLeftClipper().getClip(size);
//     canvas.drawShadow(path, Colors.black.withOpacity(0.3), 10, false);
//     final fill = Paint()
//       ..style = PaintingStyle.fill
//       ..color = Colors.white;
//     canvas.drawPath(path, fill);
//     final stroke = Paint()
//       ..style = PaintingStyle.stroke
//       ..strokeWidth = 1.5
//       ..color = const Color(0xFFE0E0E0);
//     canvas.drawPath(path, stroke);
//   }

//   @override
//   bool shouldRepaint(covariant CustomPainter oldDelegate) => true;
// }

/// Represents the overall job status for the progress bar
enum JobStatus {
  applied,
  rejected,
  shortlisted,
  notSelected,
  selected,
  notHired,
  hired
}

/// Represents individual step states
enum StepStatus { pending, completed, failed }

/// A dynamic 4-step progress indicator with circle, connector and per-step labels
class DynamicStepProgress extends StatelessWidget {
  /// Exactly 4 statuses in order: Applied, Rejected, Selected/Not Selected, Hired/Not Hired
  final List<StepStatus> statuses;

  const DynamicStepProgress({
    Key? key,
    required this.statuses,
  })  : assert(statuses.length == 4),
        super(key: key);

  @override
  Widget build(BuildContext context) {
    final failedIndex = statuses.indexOf(StepStatus.failed) + 1;
    final lastGreen = failedIndex > 0
        ? failedIndex - 1
        : statuses.where((s) => s == StepStatus.completed).length;

    String labelFor(int step, StepStatus status) {
      switch (step) {
        case 1:
          return 'Applied';
        case 2:
          if (status == StepStatus.completed) return 'Shortlisted';
          if (status == StepStatus.failed) return 'Rejected';
          return 'Shortlisted/Rejected';
        case 3:
          if (status == StepStatus.completed) return 'Selected';
          if (status == StepStatus.failed) return 'Not Selected';
          return 'Selected/Not Selected';
        case 4:
          if (status == StepStatus.completed) return 'Hired';
          if (status == StepStatus.failed) return 'Not Hired';
          return 'Hired/Not Hired';
        default:
          return '';
      }
    }

    Color colorFor(StepStatus status) {
      switch (status) {
        case StepStatus.completed:
          return ThemeConstants.appliedProgressGreen;
        case StepStatus.failed:
          return Colors.red;
        case StepStatus.pending:
          return ThemeConstants.greytext;
      }
    }

    return Padding(
      padding: EdgeInsets.only(left: 6.w, right: 6.w, bottom: 6.h),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: List.generate(7, (i) {
          if (i.isOdd) {
            final idx = (i ~/ 2) + 1;
            final connectorColor = idx <= lastGreen
                ? ThemeConstants.appliedProgressGreen
                : Colors.grey[300];
            return Expanded(
              child: Container(height: 2, color: connectorColor),
            );
          } else {
            final step = (i ~/ 2) + 1;
            final status = statuses[step - 1];
            final bgColor = status == StepStatus.completed
                ? ThemeConstants.appliedProgressGreen
                : status == StepStatus.failed
                    ? Colors.red
                    : Colors.grey[200]!;

            return Column(
              children: [
                Container(
                  width: 40,
                  height: 40,
                  decoration: BoxDecoration(
                    color: bgColor,
                    shape: BoxShape.circle,
                  ),
                  alignment: Alignment.center,
                  child: status == StepStatus.completed
                      ? const Icon(Icons.check, color: Colors.white)
                      : status == StepStatus.failed
                          ? const Icon(Icons.close, color: Colors.white)
                          : Text(
                              '$step',
                              style: const TextStyle(
                                color: Colors.grey,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                ),
                const SizedBox(height: 4),
                SizedBox(
                  width: 60,
                  child: GlobalText(
                    overflow: TextOverflow.ellipsis,
                    text: labelFor(step, status),
                    textAlign: TextAlign.center,
                    fontSize: 6.sp,
                    color: colorFor(status),
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ],
            );
          }
        }),
      ),
    );
  }
}

//Copy this CustomPainter code to the Bottom of the File
class RPSCustomPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    Path path_0 = Path();
    path_0.moveTo(size.width * 0.9583811, size.height * 0.04104735);
    path_0.lineTo(size.width * 0.1754759, size.height * 0.04104735);
    path_0.cubicTo(
        size.width * 0.1674268,
        size.height * 0.04104735,
        size.width * 0.1612695,
        size.height * 0.05187347,
        size.width * 0.1618962,
        size.height * 0.06399224);
    path_0.cubicTo(
        size.width * 0.1703751,
        size.height * 0.2279612,
        size.width * 0.09899081,
        size.height * 0.2326780,
        size.width * 0.04737541,
        size.height * 0.2138918);
    path_0.cubicTo(
        size.width * 0.03857378,
        size.height * 0.2106882,
        size.width * 0.02972973,
        size.height * 0.2203645,
        size.width * 0.02972973,
        size.height * 0.2340376);
    path_0.lineTo(size.width * 0.02972973, size.height * 0.9303959);
    path_0.cubicTo(
        size.width * 0.02972973,
        size.height * 0.9414939,
        size.width * 0.03568622,
        size.height * 0.9504898,
        size.width * 0.04303405,
        size.height * 0.9504898);
    path_0.lineTo(size.width * 0.5007081, size.height * 0.9504898);
    path_0.lineTo(size.width * 0.9583811, size.height * 0.9504898);
    path_0.cubicTo(
        size.width * 0.9657270,
        size.height * 0.9504898,
        size.width * 0.9716838,
        size.height * 0.9414939,
        size.width * 0.9716838,
        size.height * 0.9303959);
    path_0.lineTo(size.width * 0.9716838, size.height * 0.06114000);
    path_0.cubicTo(
        size.width * 0.9716838,
        size.height * 0.05004327,
        size.width * 0.9657270,
        size.height * 0.04104735,
        size.width * 0.9583811,
        size.height * 0.04104735);
    path_0.close();
    canvas.drawShadow(path_0, Colors.black.withOpacity(0.3), 10, false);

    Paint paint0Fill = Paint()..style = PaintingStyle.fill;
    paint0Fill.color = Colors.white.withOpacity(1.0);
    canvas.drawPath(path_0, paint0Fill);

    Path path_1 = Path();
    path_1.moveTo(size.width * 0.9583811, size.height * 0.04104735);
    path_1.lineTo(size.width * 0.1754759, size.height * 0.04104735);
    path_1.cubicTo(
        size.width * 0.1674268,
        size.height * 0.04104735,
        size.width * 0.1612695,
        size.height * 0.05187347,
        size.width * 0.1618962,
        size.height * 0.06399224);
    path_1.cubicTo(
        size.width * 0.1703751,
        size.height * 0.2279612,
        size.width * 0.09899081,
        size.height * 0.2326780,
        size.width * 0.04737541,
        size.height * 0.2138918);
    path_1.cubicTo(
        size.width * 0.03857378,
        size.height * 0.2106882,
        size.width * 0.02972973,
        size.height * 0.2203645,
        size.width * 0.02972973,
        size.height * 0.2340376);
    path_1.lineTo(size.width * 0.02972973, size.height * 0.9303959);
    path_1.cubicTo(
        size.width * 0.02972973,
        size.height * 0.9414939,
        size.width * 0.03568622,
        size.height * 0.9504898,
        size.width * 0.04303405,
        size.height * 0.9504898);
    path_1.lineTo(size.width * 0.5007081, size.height * 0.9504898);
    path_1.lineTo(size.width * 0.9583811, size.height * 0.9504898);
    path_1.cubicTo(
        size.width * 0.9657270,
        size.height * 0.9504898,
        size.width * 0.9716838,
        size.height * 0.9414939,
        size.width * 0.9716838,
        size.height * 0.9303959);
    path_1.lineTo(size.width * 0.9716838, size.height * 0.06114000);
    path_1.cubicTo(
        size.width * 0.9716838,
        size.height * 0.05004327,
        size.width * 0.9657270,
        size.height * 0.04104735,
        size.width * 0.9583811,
        size.height * 0.04104735);
    path_1.close();
    canvas.drawShadow(path_1, Colors.black.withOpacity(0.3), 10, false);

    Paint paint1Stroke = Paint()
      ..style = PaintingStyle.stroke
      ..strokeWidth = size.width * 0.002660889;
    paint1Stroke.color = Color(0xffE5E5E5).withOpacity(1.0);
    canvas.drawPath(path_1, paint1Stroke);

    Paint paint1Fill = Paint()..style = PaintingStyle.fill;
    paint1Fill.color = Color.fromARGB(255, 255, 255, 255).withOpacity(1.0);
    canvas.drawPath(path_1, paint1Fill);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) {
    return true;
  }
}
