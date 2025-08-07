//Copy this CustomPainter code to the Bottom of the File
import 'package:flutter/material.dart';
import 'package:flutter_inner_shadow/flutter_inner_shadow.dart';
import 'package:flutter_starter_kit/components/loaders/shimmer_loading.dart';
import 'package:flutter_starter_kit/components/text/text_widget.dart';
import 'package:flutter_starter_kit/constants/image_constants.dart';
import 'package:flutter_starter_kit/constants/theme_constants.dart';
import 'package:flutter_starter_kit/screens/QuickServicesHomeScreen/components/service_card.dart';
import 'package:flutter_starter_kit/screens/ServicesScreen/quick_services_list.dart';
import 'package:flutter_starter_kit/utils/helpers/twl.dart';
import 'package:provider/provider.dart';
import 'package:sizer/sizer.dart';

import '../../../providers/quick_services_categories_provider.dart';
import '../../../providers/service_list_provider.dart';
import '../../ServicesScreen/full_services.dart';

class TopServicesWidget extends StatelessWidget {
  const TopServicesWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (BuildContext context) =>
          QuickServicesCategoriesProvider()..GetAllTopServiceCategories(),
      child: Consumer<QuickServicesCategoriesProvider>(
        builder: (BuildContext context, QuickServicesCategoriesProvider value,
            Widget? child) {
          if (value.getLoading) {
            return ShimmerLoading(height: 25.h);
          }
          if (value.gettopServicesList == null ||
              value.gettopServicesList.isEmpty) {
            return Container(
              height: MediaQuery.of(context).size.height * 0.4,
              child: Center(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(
                      Icons.error_outline,
                      size: 8.h,
                      color: ThemeConstants.primary.withOpacity(0.5),
                    ),
                    SizedBox(height: 2.h),
                    GlobalText(
                      text: "NO DATA FOUND",
                      fontSize: 12.sp,
                      fontWeight: FontWeight.w500,
                      color: ThemeConstants.primary,
                    ),
                    SizedBox(height: 1.h),
                    GlobalText(
                      text: "Please try again later",
                      fontSize: 9.sp,
                      color: ThemeConstants.greytext,
                    ),
                  ],
                ),
              ),
            );
          }
          return Stack(
            children: [
              Column(
                children: [
                  Stack(
                    children: [
                      buildServiceCard(
                        index: 0,
                        alignment: Alignment.topLeft,
                        painter: TopLeftCustomPainter(),
                        context: context,
                      ),
                      buildServiceCard(
                        index: 1,
                        alignment: Alignment.topRight,
                        painter: TopRightCustomPainter(),
                        context: context,
                      ),
                    ],
                  ),
                  Stack(
                    children: [
                      buildServiceCard(
                        index: 2,
                        alignment: Alignment.bottomLeft,
                        painter: BottomLeftCustomPainter(),
                        context: context,
                      ),
                      buildServiceCard(
                        index: 3,
                        alignment: Alignment.bottomRight,
                        painter: BottomRightCustomPainter(),
                        context: context,
                      ),
                    ],
                  ),
                ],
              ),
              Positioned(
                top: MediaQuery.of(context).size.height * 0.126,
                left: MediaQuery.of(context).size.width * 0.385,
                child: GestureDetector(
                  onTap: () {
                    Twl.navigateToScreenAnimated(const QuickServicesList(),
                        context: context);
                  },
                  child: SizedBox(
                    height: 10.5.h,
                    width: 10.5.h,
                    child: Image.asset(ImageConstants.seemore),
                  ),
                ),
              ),
            ],
          );

          // return Stack(
          //   children: [
          //     Column(
          //       children: [
          //         Stack(
          //           children: [
          //             GestureDetector(
          //               onTap: () {
          //                 context.read<ServiceListProvider>().setServiceIdFun =
          //                     value.gettopServicesList[0]['id'].toString();
          //                 Twl.navigateToScreenAnimated(
          //                   const ServiceListScreen(),
          //                   context: context,
          //                 );
          //               },
          //               child: Align(
          //                 alignment: Alignment.topLeft,
          //                 child: InnerShadow(
          //                   shadows: [
          //                     Shadow(
          //                         color:
          //                             ThemeConstants.primary.withOpacity(0.20),
          //                         blurRadius: 10,
          //                         offset: const Offset(0, 5))
          //                   ],
          //                   child: CustomPaint(
          //                     painter: TopLeftCustomPainter(),
          //                     child: SizedBox(
          //                       height:
          //                           MediaQuery.of(context).size.height * 0.18,
          //                       width: MediaQuery.of(context).size.width * 0.5,
          //                       child: ServiceCardd(
          //                         iconPath: value.gettopServicesList[0]['icon'],
          //                         title: value.gettopServicesList[0]['name'],
          //                         jobCount:
          //                             '${value.gettopServicesList[0]['provider_count'] ?? 0} Providers',
          //                         rating: double.parse(value
          //                             .gettopServicesList[0]['avg_rating']
          //                             .toString()),
          //                         starIconPath: ImageConstants.star,
          //                       ),
          //                     ),
          //                   ),
          //                 ),
          //               ),
          //             ),
          //             GestureDetector(
          //               onTap: () {
          //                 context.read<ServiceListProvider>().setServiceIdFun =
          //                     value.gettopServicesList[1]['id'].toString();
          //                 Twl.navigateToScreenAnimated(
          //                   const ServiceListScreen(),
          //                   context: context,
          //                 );
          //               },
          //               child: Align(
          //                 alignment: Alignment.topRight,
          //                 child: InnerShadow(
          //                   shadows: [
          //                     Shadow(
          //                         color:
          //                             ThemeConstants.primary.withOpacity(0.20),
          //                         blurRadius: 10,
          //                         offset: const Offset(0, 5))
          //                   ],
          //                   child: CustomPaint(
          //                     painter: TopRightCustomPainter(),
          //                     child: SizedBox(
          //                       height:
          //                           MediaQuery.of(context).size.height * 0.18,
          //                       width: MediaQuery.of(context).size.width * 0.5,
          //                       child: ServiceCardd(
          //                         iconPath: value.gettopServicesList[1]['icon'],
          //                         title: value.gettopServicesList[1]['name'],
          //                         jobCount:
          //                             '${value.gettopServicesList[1]['provider_count'] ?? 0} Providers',
          //                         rating: double.parse(value
          //                             .gettopServicesList[1]['avg_rating']
          //                             .toString()),
          //                         starIconPath: ImageConstants.star,
          //                         ratingAlignment: MainAxisAlignment.end,
          //                       ),
          //                     ),
          //                   ),
          //                 ),
          //               ),
          //             ),
          //           ],
          //         ),
          //         Stack(
          //           children: [
          //             GestureDetector(
          //               onTap: () {
          //                 context.read<ServiceListProvider>().setServiceIdFun =
          //                     value.gettopServicesList[2]['id'].toString();
          //                 Twl.navigateToScreenAnimated(
          //                   const ServiceListScreen(),
          //                   context: context,
          //                 );
          //               },
          //               child: Align(
          //                 alignment: Alignment.bottomLeft,
          //                 child: InnerShadow(
          //                   shadows: [
          //                     Shadow(
          //                         color:
          //                             ThemeConstants.primary.withOpacity(0.20),
          //                         blurRadius: 10,
          //                         offset: const Offset(0, 5))
          //                   ],
          //                   child: CustomPaint(
          //                     painter: BottomLeftCustomPainter(),
          //                     child: SizedBox(
          //                       height:
          //                           MediaQuery.of(context).size.height * 0.18,
          //                       width: MediaQuery.of(context).size.width * 0.5,
          //                       child: ServiceCardd(
          //                         iconPath: value.gettopServicesList[2]['icon'],
          //                         title: value.gettopServicesList[2]['name'],
          //                         jobCount:
          //                             '${value.gettopServicesList[2]['provider_count'] ?? 0} Providers',
          //                         rating: double.parse(value
          //                             .gettopServicesList[2]['avg_rating']
          //                             .toString()),
          //                         starIconPath: ImageConstants.star,
          //                       ),
          //                     ),
          //                   ),
          //                 ),
          //               ),
          //             ),
          //             GestureDetector(
          //               onTap: () {
          //                 context.read<ServiceListProvider>().setServiceIdFun =
          //                     value.gettopServicesList[3]['id'].toString();
          //                 Twl.navigateToScreenAnimated(
          //                   const ServiceListScreen(),
          //                   context: context,
          //                 );
          //               },
          //               child: Align(
          //                 alignment: Alignment.bottomRight,
          //                 child: InnerShadow(
          //                   shadows: [
          //                     Shadow(
          //                         color:
          //                             ThemeConstants.primary.withOpacity(0.20),
          //                         blurRadius: 10,
          //                         offset: const Offset(0, 5))
          //                   ],
          //                   child: CustomPaint(
          //                     painter: BottomRightCustomPainter(),
          //                     child: SizedBox(
          //                       height:
          //                           MediaQuery.of(context).size.height * 0.18,
          //                       width: MediaQuery.of(context).size.width * 0.5,
          //                       child: ServiceCardd(
          //                         iconPath: value.gettopServicesList[3]['icon'],
          //                         title: value.gettopServicesList[3]['name'],
          //                         jobCount:
          //                             '${value.gettopServicesList[3]['provider_count'] ?? 0} Providers',
          //                         rating: double.parse(value
          //                             .gettopServicesList[3]['avg_rating']
          //                             .toString()),
          //                         starIconPath: ImageConstants.star,
          //                         ratingAlignment: MainAxisAlignment.end,
          //                       ),
          //                     ),
          //                   ),
          //                 ),
          //               ),
          //             ),
          //           ],
          //         )
          //       ],
          //     ),
          //     Positioned(
          //       top: MediaQuery.of(context).size.height * 0.126,
          //       left: MediaQuery.of(context).size.width * 0.385,
          //       child: GestureDetector(
          //         onTap: () {
          //           Twl.navigateToScreenAnimated(const QuickServicesList(),
          //               context: context);
          //         },
          //         child: SizedBox(
          //             height: 10.5.h,
          //             width: 10.5.h,
          //             child: Image.asset(ImageConstants.seemore)),
          //       ),
          //     ),
          //   ],
          // );
        },
      ),
    );
  }

  Widget buildServiceCard({
    required int index,
    required Alignment alignment,
    required CustomPainter painter,
    required BuildContext context,
  }) {
    final service = context
        .read<QuickServicesCategoriesProvider>()
        .gettopServicesList[index];

    return GestureDetector(
      onTap: () {
        context.read<ServiceListProvider>().setServiceIdFun =
            service['id'].toString();

        Twl.navigateToScreenAnimated(
          const ServiceListScreen(),
          context: context,
        );
      },
      child: Align(
        alignment: alignment,
        child: InnerShadow(
          shadows: [
            Shadow(
              color: ThemeConstants.primary.withOpacity(0.20),
              blurRadius: 10,
              offset: const Offset(0, 5),
            ),
          ],
          child: CustomPaint(
            painter: painter,
            child: SizedBox(
              height: MediaQuery.of(context).size.height * 0.18,
              width: MediaQuery.of(context).size.width * 0.5,
              child: ServiceCardd(
                iconPath: service['icon'],
                title: service['name'],
                jobCount: '${service['provider_count'] ?? 0} Providers',
                rating: double.parse(service['avg_rating'].toString()),
                starIconPath: ImageConstants.star,
                ratingAlignment: alignment == Alignment.topRight ||
                        alignment == Alignment.bottomRight
                    ? MainAxisAlignment.end
                    : MainAxisAlignment.start,
              ),
            ),
          ),
        ),
      ),
    );
  }
}

//Copy this CustomPainter code to the Bottom of the File
class TopLeftCustomPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    Path path_0 = Path();
    path_0.moveTo(size.width * 0.9455959, size.height * 0.6363155);
    path_0.lineTo(size.width * 0.9455959, size.height * 0.09217500);
    path_0.cubicTo(
        size.width * 0.9455959,
        size.height * 0.07577202,
        size.width * 0.9340415,
        size.height * 0.06246131,
        size.width * 0.9197668,
        size.height * 0.06241369);
    path_0.lineTo(size.width * 0.08297720, size.height * 0.05961071);
    path_0.cubicTo(
        size.width * 0.06863990,
        size.height * 0.05956310,
        size.width * 0.05699482,
        size.height * 0.07290179,
        size.width * 0.05699482,
        size.height * 0.08937262);
    path_0.lineTo(size.width * 0.05699482, size.height * 0.8988095);
    path_0.cubicTo(
        size.width * 0.05699482,
        size.height * 0.9152440,
        size.width * 0.06859378,
        size.height * 0.9285714,
        size.width * 0.08290155,
        size.height * 0.9285714);
    path_0.lineTo(size.width * 0.6898860, size.height * 0.9285714);
    path_0.cubicTo(
        size.width * 0.7028135,
        size.height * 0.9285714,
        size.width * 0.7136425,
        size.height * 0.9175179,
        size.width * 0.7163627,
        size.height * 0.9029940);
    path_0.cubicTo(
        size.width * 0.7450052,
        size.height * 0.7501726,
        size.width * 0.8529482,
        size.height * 0.6883750,
        size.width * 0.9249430,
        size.height * 0.6662619);
    path_0.cubicTo(
        size.width * 0.9368756,
        size.height * 0.6626012,
        size.width * 0.9455959,
        size.height * 0.6505000,
        size.width * 0.9455959,
        size.height * 0.6363155);
    path_0.close();

    Paint paint_0_fill = Paint()..style = PaintingStyle.fill;
    paint_0_fill.color = Colors.white.withOpacity(1.0);
    canvas.drawPath(path_0, paint_0_fill);

    Path path_1 = Path();
    path_1.moveTo(size.width * 0.9455959, size.height * 0.6363155);
    path_1.lineTo(size.width * 0.9455959, size.height * 0.09217500);
    path_1.cubicTo(
        size.width * 0.9455959,
        size.height * 0.07577202,
        size.width * 0.9340415,
        size.height * 0.06246131,
        size.width * 0.9197668,
        size.height * 0.06241369);
    path_1.lineTo(size.width * 0.08297720, size.height * 0.05961071);
    path_1.cubicTo(
        size.width * 0.06863990,
        size.height * 0.05956310,
        size.width * 0.05699482,
        size.height * 0.07290179,
        size.width * 0.05699482,
        size.height * 0.08937262);
    path_1.lineTo(size.width * 0.05699482, size.height * 0.8988095);
    path_1.cubicTo(
        size.width * 0.05699482,
        size.height * 0.9152440,
        size.width * 0.06859378,
        size.height * 0.9285714,
        size.width * 0.08290155,
        size.height * 0.9285714);
    path_1.lineTo(size.width * 0.6898860, size.height * 0.9285714);
    path_1.cubicTo(
        size.width * 0.7028135,
        size.height * 0.9285714,
        size.width * 0.7136425,
        size.height * 0.9175179,
        size.width * 0.7163627,
        size.height * 0.9029940);
    path_1.cubicTo(
        size.width * 0.7450052,
        size.height * 0.7501726,
        size.width * 0.8529482,
        size.height * 0.6883750,
        size.width * 0.9249430,
        size.height * 0.6662619);
    path_1.cubicTo(
        size.width * 0.9368756,
        size.height * 0.6626012,
        size.width * 0.9455959,
        size.height * 0.6505000,
        size.width * 0.9455959,
        size.height * 0.6363155);
    path_1.close();

    Paint paint_1_stroke = Paint()
      ..style = PaintingStyle.stroke
      ..strokeWidth = 4;
    paint_1_stroke.color = ThemeConstants.bordercolor;
    canvas.drawPath(path_1, paint_1_stroke);

    Paint paint_1_fill = Paint()..style = PaintingStyle.fill;
    paint_1_fill.color =
        const Color.fromARGB(255, 255, 255, 255).withOpacity(1.0);
    canvas.drawPath(path_1, paint_1_fill);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) {
    return true;
  }
}

class TopRightCustomPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    Path path_0 = Path();
    path_0.moveTo(size.width * 0.05699482, size.height * 0.6363155);
    path_0.lineTo(size.width * 0.05699482, size.height * 0.09217500);
    path_0.cubicTo(
        size.width * 0.05699482,
        size.height * 0.07577202,
        size.width * 0.06854767,
        size.height * 0.06246131,
        size.width * 0.08282591,
        size.height * 0.06241369);
    path_0.lineTo(size.width * 0.5012953, size.height * 0.06101190);
    path_0.lineTo(size.width * 0.9196114, size.height * 0.05961071);
    path_0.cubicTo(
        size.width * 0.9339534,
        size.height * 0.05956310,
        size.width * 0.9455959,
        size.height * 0.07290179,
        size.width * 0.9455959,
        size.height * 0.08937262);
    path_0.lineTo(size.width * 0.9455959, size.height * 0.8988095);
    path_0.cubicTo(
        size.width * 0.9455959,
        size.height * 0.9152440,
        size.width * 0.9339948,
        size.height * 0.9285714,
        size.width * 0.9196891,
        size.height * 0.9285714);
    path_0.lineTo(size.width * 0.3127047, size.height * 0.9285714);
    path_0.cubicTo(
        size.width * 0.2997772,
        size.height * 0.9285714,
        size.width * 0.2889472,
        size.height * 0.9175179,
        size.width * 0.2862264,
        size.height * 0.9029940);
    path_0.cubicTo(
        size.width * 0.2575876,
        size.height * 0.7501726,
        size.width * 0.1496440,
        size.height * 0.6883750,
        size.width * 0.07764560,
        size.height * 0.6662619);
    path_0.cubicTo(
        size.width * 0.06571503,
        size.height * 0.6626012,
        size.width * 0.05699482,
        size.height * 0.6505000,
        size.width * 0.05699482,
        size.height * 0.6363155);
    path_0.close();

    Paint paint_0_fill = Paint()..style = PaintingStyle.fill;
    paint_0_fill.color = Colors.white.withOpacity(1.0);
    canvas.drawPath(path_0, paint_0_fill);

    Path path_1 = Path();
    path_1.moveTo(size.width * 0.05699482, size.height * 0.6363155);
    path_1.lineTo(size.width * 0.05699482, size.height * 0.09217500);
    path_1.cubicTo(
        size.width * 0.05699482,
        size.height * 0.07577202,
        size.width * 0.06854767,
        size.height * 0.06246131,
        size.width * 0.08282591,
        size.height * 0.06241369);
    path_1.lineTo(size.width * 0.5012953, size.height * 0.06101190);
    path_1.lineTo(size.width * 0.9196114, size.height * 0.05961071);
    path_1.cubicTo(
        size.width * 0.9339534,
        size.height * 0.05956310,
        size.width * 0.9455959,
        size.height * 0.07290179,
        size.width * 0.9455959,
        size.height * 0.08937262);
    path_1.lineTo(size.width * 0.9455959, size.height * 0.8988095);
    path_1.cubicTo(
        size.width * 0.9455959,
        size.height * 0.9152440,
        size.width * 0.9339948,
        size.height * 0.9285714,
        size.width * 0.9196891,
        size.height * 0.9285714);
    path_1.lineTo(size.width * 0.3127047, size.height * 0.9285714);
    path_1.cubicTo(
        size.width * 0.2997772,
        size.height * 0.9285714,
        size.width * 0.2889472,
        size.height * 0.9175179,
        size.width * 0.2862264,
        size.height * 0.9029940);
    path_1.cubicTo(
        size.width * 0.2575876,
        size.height * 0.7501726,
        size.width * 0.1496440,
        size.height * 0.6883750,
        size.width * 0.07764560,
        size.height * 0.6662619);
    path_1.cubicTo(
        size.width * 0.06571503,
        size.height * 0.6626012,
        size.width * 0.05699482,
        size.height * 0.6505000,
        size.width * 0.05699482,
        size.height * 0.6363155);
    path_1.close();
    Paint paint_1_stroke = Paint()
      ..style = PaintingStyle.stroke
      ..strokeWidth = 4;
    paint_1_stroke.color = ThemeConstants.bordercolor;
    canvas.drawPath(path_1, paint_1_stroke);

    Paint paint_1_fill = Paint()..style = PaintingStyle.fill;
    paint_1_fill.color =
        const Color.fromARGB(255, 255, 255, 255).withOpacity(1.0);
    canvas.drawPath(path_1, paint_1_fill);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) {
    return true;
  }
}

//Copy this CustomPainter code to the Bottom of the File
class BottomLeftCustomPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    Path path_0 = Path();
    path_0.moveTo(size.width * 0.9455959, size.height * 0.3508922);
    path_0.lineTo(size.width * 0.9455959, size.height * 0.8982934);
    path_0.cubicTo(
        size.width * 0.9455959,
        size.height * 0.9147904,
        size.width * 0.9340415,
        size.height * 0.9281856,
        size.width * 0.9197668,
        size.height * 0.9282335);
    path_0.lineTo(size.width * 0.5012953, size.height * 0.9296407);
    path_0.lineTo(size.width * 0.08297720, size.height * 0.9310479);
    path_0.cubicTo(
        size.width * 0.06863990,
        size.height * 0.9310958,
        size.width * 0.05699482,
        size.height * 0.9176826,
        size.width * 0.05699482,
        size.height * 0.9011078);
    path_0.lineTo(size.width * 0.05699482, size.height * 0.08682635);
    path_0.cubicTo(
        size.width * 0.05699482,
        size.height * 0.07029102,
        size.width * 0.06859378,
        size.height * 0.05688623,
        size.width * 0.08290155,
        size.height * 0.05688623);
    path_0.lineTo(size.width * 0.6898860, size.height * 0.05688623);
    path_0.cubicTo(
        size.width * 0.7028135,
        size.height * 0.05688623,
        size.width * 0.7136425,
        size.height * 0.06800838,
        size.width * 0.7163627,
        size.height * 0.08261377);
    path_0.cubicTo(
        size.width * 0.7450052,
        size.height * 0.2363533,
        size.width * 0.8529482,
        size.height * 0.2985210,
        size.width * 0.9249430,
        size.height * 0.3207641);
    path_0.cubicTo(
        size.width * 0.9368756,
        size.height * 0.3244497,
        size.width * 0.9455959,
        size.height * 0.3366204,
        size.width * 0.9455959,
        size.height * 0.3508922);
    path_0.close();

    Paint paint_0_fill = Paint()..style = PaintingStyle.fill;
    paint_0_fill.color = Colors.white.withOpacity(1.0);
    canvas.drawPath(path_0, paint_0_fill);

    Path path_1 = Path();
    path_1.moveTo(size.width * 0.9455959, size.height * 0.3508922);
    path_1.lineTo(size.width * 0.9455959, size.height * 0.8982934);
    path_1.cubicTo(
        size.width * 0.9455959,
        size.height * 0.9147904,
        size.width * 0.9340415,
        size.height * 0.9281856,
        size.width * 0.9197668,
        size.height * 0.9282335);
    path_1.lineTo(size.width * 0.5012953, size.height * 0.9296407);
    path_1.lineTo(size.width * 0.08297720, size.height * 0.9310479);
    path_1.cubicTo(
        size.width * 0.06863990,
        size.height * 0.9310958,
        size.width * 0.05699482,
        size.height * 0.9176826,
        size.width * 0.05699482,
        size.height * 0.9011078);
    path_1.lineTo(size.width * 0.05699482, size.height * 0.08682635);
    path_1.cubicTo(
        size.width * 0.05699482,
        size.height * 0.07029102,
        size.width * 0.06859378,
        size.height * 0.05688623,
        size.width * 0.08290155,
        size.height * 0.05688623);
    path_1.lineTo(size.width * 0.6898860, size.height * 0.05688623);
    path_1.cubicTo(
        size.width * 0.7028135,
        size.height * 0.05688623,
        size.width * 0.7136425,
        size.height * 0.06800838,
        size.width * 0.7163627,
        size.height * 0.08261377);
    path_1.cubicTo(
        size.width * 0.7450052,
        size.height * 0.2363533,
        size.width * 0.8529482,
        size.height * 0.2985210,
        size.width * 0.9249430,
        size.height * 0.3207641);
    path_1.cubicTo(
        size.width * 0.9368756,
        size.height * 0.3244497,
        size.width * 0.9455959,
        size.height * 0.3366204,
        size.width * 0.9455959,
        size.height * 0.3508922);
    path_1.close();

    Paint paint_1_stroke = Paint()
      ..style = PaintingStyle.stroke
      ..strokeWidth = 4;
    paint_1_stroke.color = ThemeConstants.bordercolor;
    canvas.drawPath(path_1, paint_1_stroke);

    Paint paint_1_fill = Paint()..style = PaintingStyle.fill;
    paint_1_fill.color =
        const Color.fromARGB(255, 255, 255, 255).withOpacity(1.0);
    canvas.drawPath(path_1, paint_1_fill);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) {
    return true;
  }
}

//Copy this CustomPainter code to the Bottom of the File
class BottomRightCustomPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    Path path_0 = Path();
    path_0.moveTo(size.width * 0.05699482, size.height * 0.3508922);
    path_0.lineTo(size.width * 0.05699482, size.height * 0.8982934);
    path_0.cubicTo(
        size.width * 0.05699482,
        size.height * 0.9147904,
        size.width * 0.06854767,
        size.height * 0.9281856,
        size.width * 0.08282591,
        size.height * 0.9282335);
    path_0.lineTo(size.width * 0.9196114, size.height * 0.9310479);
    path_0.cubicTo(
        size.width * 0.9339534,
        size.height * 0.9310958,
        size.width * 0.9455959,
        size.height * 0.9176826,
        size.width * 0.9455959,
        size.height * 0.9011078);
    path_0.lineTo(size.width * 0.9455959, size.height * 0.08682635);
    path_0.cubicTo(
        size.width * 0.9455959,
        size.height * 0.07029102,
        size.width * 0.9339948,
        size.height * 0.05688623,
        size.width * 0.9196891,
        size.height * 0.05688623);
    path_0.lineTo(size.width * 0.3127047, size.height * 0.05688623);
    path_0.cubicTo(
        size.width * 0.2997772,
        size.height * 0.05688623,
        size.width * 0.2889472,
        size.height * 0.06800838,
        size.width * 0.2862264,
        size.height * 0.08261377);
    path_0.cubicTo(
        size.width * 0.2575876,
        size.height * 0.2363533,
        size.width * 0.1496440,
        size.height * 0.2985210,
        size.width * 0.07764560,
        size.height * 0.3207641);
    path_0.cubicTo(
        size.width * 0.06571503,
        size.height * 0.3244497,
        size.width * 0.05699482,
        size.height * 0.3366204,
        size.width * 0.05699482,
        size.height * 0.3508922);
    path_0.close();

    Paint paint_0_fill = Paint()..style = PaintingStyle.fill;
    paint_0_fill.color = Colors.white.withOpacity(1.0);
    canvas.drawPath(path_0, paint_0_fill);

    Path path_1 = Path();
    path_1.moveTo(size.width * 0.05699482, size.height * 0.3508922);
    path_1.lineTo(size.width * 0.05699482, size.height * 0.8982934);
    path_1.cubicTo(
        size.width * 0.05699482,
        size.height * 0.9147904,
        size.width * 0.06854767,
        size.height * 0.9281856,
        size.width * 0.08282591,
        size.height * 0.9282335);
    path_1.lineTo(size.width * 0.9196114, size.height * 0.9310479);
    path_1.cubicTo(
        size.width * 0.9339534,
        size.height * 0.9310958,
        size.width * 0.9455959,
        size.height * 0.9176826,
        size.width * 0.9455959,
        size.height * 0.9011078);
    path_1.lineTo(size.width * 0.9455959, size.height * 0.08682635);
    path_1.cubicTo(
        size.width * 0.9455959,
        size.height * 0.07029102,
        size.width * 0.9339948,
        size.height * 0.05688623,
        size.width * 0.9196891,
        size.height * 0.05688623);
    path_1.lineTo(size.width * 0.3127047, size.height * 0.05688623);
    path_1.cubicTo(
        size.width * 0.2997772,
        size.height * 0.05688623,
        size.width * 0.2889472,
        size.height * 0.06800838,
        size.width * 0.2862264,
        size.height * 0.08261377);
    path_1.cubicTo(
        size.width * 0.2575876,
        size.height * 0.2363533,
        size.width * 0.1496440,
        size.height * 0.2985210,
        size.width * 0.07764560,
        size.height * 0.3207641);
    path_1.cubicTo(
        size.width * 0.06571503,
        size.height * 0.3244497,
        size.width * 0.05699482,
        size.height * 0.3366204,
        size.width * 0.05699482,
        size.height * 0.3508922);
    path_1.close();

    Paint paint_1_stroke = Paint()
      ..style = PaintingStyle.stroke
      ..strokeWidth = 4;
    paint_1_stroke.color = ThemeConstants.bordercolor;
    canvas.drawPath(path_1, paint_1_stroke);

    Paint paint_1_fill = Paint()..style = PaintingStyle.fill;
    paint_1_fill.color =
        const Color.fromARGB(255, 255, 255, 255).withOpacity(1.0);
    canvas.drawPath(path_1, paint_1_fill);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) {
    return true;
  }
}
