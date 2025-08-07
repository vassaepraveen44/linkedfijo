import 'package:flutter/material.dart';
import 'package:flutter_starter_kit/constants/theme_constants.dart';
import 'package:flutter_starter_kit/components/text/text_widget.dart';
import 'package:sizer/sizer.dart';
import 'package:cached_network_image/cached_network_image.dart';

class JobHirePostionCard extends StatelessWidget {
  const JobHirePostionCard(
      {super.key,
      required this.imageUrl,
      required this.title,
      required this.jobsCount,
      this.avatarLeft,
      this.avatarTop,
      this.avatarRadius,
      required this.rating});
  final String imageUrl, title, jobsCount, rating;
  final double? avatarLeft;
  final double? avatarTop;
  final double? avatarRadius;

  @override
  Widget build(BuildContext context) {
    // final double left = avatarLeft ?? 4.w;
    // final double top = avatarTop ?? 1.8.h;
    // final double radius = avatarRadius ?? 2.5.h;
    final double left = avatarLeft ?? 1.2.w;
    final double top = avatarTop ?? 1.2.h;
    final double radius = avatarRadius ?? 2.5.h;
    return Stack(
      children: [
        CustomPaint(
          painter: RPSCustomPainter(),
          child: Column(
            children: [
              Padding(
                padding: EdgeInsets.only(left: 10.w, top: 3.h),
                child: Wrap(
                  spacing: -10,
                  children: List.generate(3, (index) {
                    return Container(
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        boxShadow: [
                          BoxShadow(
                            color: Colors.black.withOpacity(0.1),
                            blurRadius: 4,
                            offset: const Offset(0, 2),
                          ),
                        ],
                      ),
                      child: ClipOval(
                        child: CachedNetworkImage(
                          imageUrl:
                              'https://i.pravatar.cc/150?img=${index + 1}',
                          width: 4.h,
                          height: 4.h,
                          fit: BoxFit.cover,
                          placeholder: (context, url) => Container(
                            width: 4.h,
                            height: 4.h,
                            color: Colors.grey[200],
                            child: Center(
                              child: CircularProgressIndicator(
                                strokeWidth: 2,
                                color: Theme.of(context).primaryColor,
                              ),
                            ),
                          ),
                          errorWidget: (context, url, error) => Container(
                            width: 4.h,
                            height: 4.h,
                            color: Colors.grey[200],
                            child: Icon(
                              Icons.person,
                              size: 2.h,
                              color: Colors.grey[400],
                            ),
                          ),
                        ),
                      ),
                    );
                  }),
                ),
              ),
              SizedBox(height: 1.5.h),
              SizedBox(
                width: 40.w,
                height: 3.8.h,
                child: GlobalText(
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                  text: title,
                  textAlign: TextAlign.center,
                  fontSize: 9.sp, // Reduced from 12.sp
                  fontWeight: FontWeight.w600,
                  color: ThemeConstants.blackColor,
                ),
              ),
              SizedBox(height: 2.h),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Padding(
                    padding: EdgeInsets.only(left: 8.w),
                    child: GlobalText(
                      text: jobsCount,
                      fontSize: 9.sp, // Reduced from 10.sp
                      fontWeight: FontWeight.w400,
                      color: ThemeConstants.greytext,
                    ),
                  ),
                ],
              )
            ],
          ),
        ),
        Positioned(
          left: left,
          top: top,
          child: Container(
            decoration: const BoxDecoration(
              shape: BoxShape.circle,
              boxShadow: [ThemeConstants.customBoxShadow],
            ),
            child: ClipOval(
              child: CachedNetworkImage(
                imageUrl: imageUrl,
                width: radius * 2,
                height: radius * 2,
                fit: BoxFit.cover,
                placeholder: (context, url) => Container(
                  width: radius * 2,
                  height: radius * 2,
                  color: Colors.grey[200],
                  child: Center(
                    child: CircularProgressIndicator(
                      strokeWidth: 2,
                      color: Theme.of(context).primaryColor,
                    ),
                  ),
                ),
                errorWidget: (context, url, error) => Container(
                  width: radius * 2,
                  height: radius * 2,
                  color: Colors.grey[200],
                  child: Icon(
                    Icons.image_not_supported,
                    size: radius,
                    color: Colors.grey[400],
                  ),
                ),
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
    path_0.moveTo(size.width * 0.8800368, size.height * 0.07639899);
    path_0.lineTo(size.width * 0.3553350, size.height * 0.07639899);
    path_0.cubicTo(
        size.width * 0.3192975,
        size.height * 0.07639899,
        size.width * 0.2945908,
        size.height * 0.1215023,
        size.width * 0.3004380,
        size.height * 0.1664341);
    path_0.cubicTo(
        size.width * 0.3240485,
        size.height * 0.3478674,
        size.width * 0.2268607,
        size.height * 0.3809597,
        size.width * 0.1368920,
        size.height * 0.3677302);
    path_0.cubicTo(
        size.width * 0.1015239,
        size.height * 0.3625295,
        size.width * 0.06659816,
        size.height * 0.3943535,
        size.width * 0.06659816,
        size.height * 0.4393450);
    path_0.lineTo(size.width * 0.06659816, size.height * 0.8389845);
    path_0.cubicTo(
        size.width * 0.06659816,
        size.height * 0.8756047,
        size.width * 0.09009387,
        size.height * 0.9052946,
        size.width * 0.1190779,
        size.height * 0.9052946);
    path_0.lineTo(size.width * 0.4995571, size.height * 0.9052946);
    path_0.lineTo(size.width * 0.8800368, size.height * 0.9052946);
    path_0.cubicTo(
        size.width * 0.9090184,
        size.height * 0.9052946,
        size.width * 0.9325153,
        size.height * 0.8756047,
        size.width * 0.9325153,
        size.height * 0.8389845);
    path_0.lineTo(size.width * 0.9325153, size.height * 0.1427109);
    path_0.cubicTo(
        size.width * 0.9325153,
        size.height * 0.1060876,
        size.width * 0.9090184,
        size.height * 0.07639899,
        size.width * 0.8800368,
        size.height * 0.07639899);
    path_0.close();
    canvas.drawShadow(path_0, Colors.black.withOpacity(0.6), 5, false);

    Paint paint0Fill = Paint()..style = PaintingStyle.fill;
    paint0Fill.color = Colors.white.withOpacity(1.0);
    canvas.drawPath(path_0, paint0Fill);

    Path path_1 = Path();
    path_1.moveTo(size.width * 0.8800368, size.height * 0.07639899);
    path_1.lineTo(size.width * 0.3553350, size.height * 0.07639899);
    path_1.cubicTo(
        size.width * 0.3192975,
        size.height * 0.07639899,
        size.width * 0.2945908,
        size.height * 0.1215023,
        size.width * 0.3004380,
        size.height * 0.1664341);
    path_1.cubicTo(
        size.width * 0.3240485,
        size.height * 0.3478674,
        size.width * 0.2268607,
        size.height * 0.3809597,
        size.width * 0.1368920,
        size.height * 0.3677302);
    path_1.cubicTo(
        size.width * 0.1015239,
        size.height * 0.3625295,
        size.width * 0.06659816,
        size.height * 0.3943535,
        size.width * 0.06659816,
        size.height * 0.4393450);
    path_1.lineTo(size.width * 0.06659816, size.height * 0.8389845);
    path_1.cubicTo(
        size.width * 0.06659816,
        size.height * 0.8756047,
        size.width * 0.09009387,
        size.height * 0.9052946,
        size.width * 0.1190779,
        size.height * 0.9052946);
    path_1.lineTo(size.width * 0.4995571, size.height * 0.9052946);
    path_1.lineTo(size.width * 0.8800368, size.height * 0.9052946);
    path_1.cubicTo(
        size.width * 0.9090184,
        size.height * 0.9052946,
        size.width * 0.9325153,
        size.height * 0.8756047,
        size.width * 0.9325153,
        size.height * 0.8389845);
    path_1.lineTo(size.width * 0.9325153, size.height * 0.1427109);
    path_1.cubicTo(
        size.width * 0.9325153,
        size.height * 0.1060876,
        size.width * 0.9090184,
        size.height * 0.07639899,
        size.width * 0.8800368,
        size.height * 0.07639899);
    path_1.close();
    canvas.drawShadow(path_1, Colors.black.withOpacity(0.6), 2, true);

    Paint paint1Stroke = Paint()
      ..style = PaintingStyle.stroke
      ..strokeWidth = 4;
    paint1Stroke.color = const Color(0xffD9D9D9).withOpacity(1.0);
    canvas.drawPath(path_1, paint1Stroke);

    Paint paint1Fill = Paint()..style = PaintingStyle.fill;
    paint1Fill.color =
        const Color.fromARGB(255, 255, 255, 255).withOpacity(1.0);
    canvas.drawPath(path_1, paint1Fill);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) {
    return true;
  }
}
