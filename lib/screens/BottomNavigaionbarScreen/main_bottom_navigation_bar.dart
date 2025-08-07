import 'package:flutter/material.dart';
import 'package:flutter_inner_shadow/flutter_inner_shadow.dart';
import 'package:flutter_starter_kit/constants/image_constants.dart';
import 'package:flutter_starter_kit/constants/theme_constants.dart';
import 'package:flutter_starter_kit/screens/DashboardScreen/dashboard_screen.dart';
import 'package:flutter_starter_kit/utils/helpers/twl.dart';
import 'package:provider/provider.dart';
import 'package:sizer/sizer.dart';
import 'dart:ui' as ui;
// Import your actual screens here:
import '../../providers/apiProvider.dart';
import '../../providers/main_home_provider.dart';
import '../MainHomeScreen/home_screen.dart';
import '../NotificationsScreen/notifications_screen.dart';
import '../PostNewJobsScreen/Post_new_jobs.dart';
import '../ProfileScreen/profile_screen.dart';
import '../ServicesScreen/manage_jobs.dart'; // for MaskFilter, BlurStyle

class MainBottomNavigation extends StatefulWidget {
  final int selectedIndex;
  const MainBottomNavigation({
    Key? key,
    this.selectedIndex = 0, // Default to 0 if not provided
  }) : super(key: key);

  @override
  State<MainBottomNavigation> createState() => _MainBottomNavigationState();
}

class _MainBottomNavigationState extends State<MainBottomNavigation> {
  int _selectedIndex = 0; // Remove the nullable (?) operator

  @override
  void initState() {
    super.initState();
    _selectedIndex = widget.selectedIndex; // Use the provided index
    WidgetsBinding.instance.addPostFrameCallback((_) async {
      // final roleProvider = Provider.of<apiProvider>(context, listen: false);

      context.read<MainHomeProvider>().GetBannersTop();
      context.read<apiProvider>().providerCheck(context);
    });
  }

  // The screens for each navigation item.
  final List<Widget> _screens = [
    const MainHomeScreen(),
    const DashboardScreen(),
    const NotificationsScreen(),
    const UserProfilePage(),
  ];

  // Called when a nav item is tapped.
  void _onItemTapped(int index) {
    setState(() {
      _selectedIndex = index;
    });
  }

  // Helper to build one nav item (icon + label).
  Widget _buildNavItem({
    required int index,
    required String iconPath,
    required String selectedIconPath,
  }) {
    final bool isSelected = _selectedIndex == index;

    return Container(
      height: 6.h,
      alignment: Alignment.center,
      child: GestureDetector(
        onTap: () => _onItemTapped(index),
        child: Image.asset(
          isSelected ? selectedIconPath : iconPath,
          width: 25,
          height: 25,
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    // ignore: deprecated_member_use
    return WillPopScope(
      onWillPop: () async => false, // This prevents back navigation
      child: Scaffold(
        backgroundColor: Colors.white,
        body: _screens[_selectedIndex],
        // body: IndexedStack(
        //   index: _selectedIndex,
        //   children: _screens,
        // ),
        bottomNavigationBar: Container(
          height: 6.3.h,
          margin: EdgeInsets.symmetric(horizontal: 3.w, vertical: 1.h),
          child: Stack(
            // alignment: Alignment.center,
            children: [
              // Left section with first two nav items
              InnerShadow(
                shadows: [
                  Shadow(
                      color: ThemeConstants.primary.withOpacity(0.20),
                      blurRadius: 10,
                      offset: const Offset(0, 5))
                ],
                child: Padding(
                  padding: const EdgeInsets.all(1),
                  child: CustomPaint(
                    painter: LeftCustomPainer(),
                    child: SizedBox(
                      width: MediaQuery.of(context).size.width * 0.4,
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                        children: [
                          _buildNavItem(
                            index: 0,
                            iconPath: 'assets/icons/home_unselected.png',
                            selectedIconPath: 'assets/icons/home_selected.png',
                          ),
                          _buildNavItem(
                            index: 1,
                            iconPath: 'assets/icons/categories_unselected.png',
                            selectedIconPath:
                                'assets/icons/job_catergory_selected.png',
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              ),

              // Right section with last two nav items
              Align(
                alignment: Alignment.centerRight,
                child: InnerShadow(
                  shadows: [
                    Shadow(
                        color: ThemeConstants.primary.withOpacity(0.25),
                        blurRadius: 10,
                        offset: const Offset(0, 5))
                  ],
                  child: Padding(
                    padding: const EdgeInsets.all(1),
                    child: CustomPaint(
                      painter: RightCustomPainter(),
                      child: SizedBox(
                        width: MediaQuery.of(context).size.width * 0.4,
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                          children: [
                            _buildNavItem(
                              index: 2,
                              iconPath:
                                  'assets/icons/notification_unselected.png',
                              selectedIconPath:
                                  'assets/icons/notification_selected.png',
                            ),
                            _buildNavItem(
                              index: 3,
                              iconPath: 'assets/icons/profile_unselected.png',
                              selectedIconPath:
                                  'assets/icons/profile_selected.png',
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                ),
              ),

              // Center plus button
              Consumer<apiProvider>(
                builder: (BuildContext context, value, Widget? child) {
                  // Check if user has role "2"

                  // bool hasRole2 = value.getproviderDetails.contains("2");

                  return Align(
                    alignment: Alignment.center,
                    child: (value.getproviderDetails.contains("2"))
                        ? GestureDetector(
                            onTap: () {
                              Twl.navigateToScreenAnimated(
                                  const ManageJobsScreen(),
                                  context: context);
                            },
                            child: SizedBox(
                                height: 6.h,
                                child:
                                    Image.asset(ImageConstants.suitCaseIcon)))
                        : GestureDetector(
                            onTap: () {
                              Twl.navigateToScreenAnimated(const PostnewJobs(),
                                  context: context);
                            },
                            child: SizedBox(
                                height: 6.h,
                                child: Image.asset(ImageConstants.plusicon))),
                  );
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}

//Copy this CustomPainter code to the Bottom of the File
class LeftCustomPainer extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    Path path_0 = Path();
    path_0.moveTo(size.width * 0.1686391, size.height * 0.01639344);
    path_0.lineTo(size.width * 0.8254438, size.height * 0.01639344);
    path_0.lineTo(size.width * 0.9795621, size.height * 0.01639344);
    path_0.cubicTo(
        size.width * 0.9897751,
        size.height * 0.01639344,
        size.width * 0.9953550,
        size.height * 0.05043426,
        size.width * 0.9893254,
        size.height * 0.07326754);
    path_0.cubicTo(
        size.width * 0.9072604,
        size.height * 0.3840885,
        size.width * 0.9457633,
        size.height * 0.7469410,
        size.width * 0.9870592,
        size.height * 0.9377279);
    path_0.cubicTo(
        size.width * 0.9920533,
        size.height * 0.9608033,
        size.width * 0.9862604,
        size.height * 0.9918033,
        size.width * 0.9765503,
        size.height * 0.9918033);
    path_0.lineTo(size.width * 0.1686391, size.height * 0.9918033);
    path_0.cubicTo(
        size.width * 0.03846154,
        size.height * 0.9262295,
        size.width * 0.005917160,
        size.height * 0.6256836,
        size.width * 0.005917160,
        size.height * 0.4836066);
    path_0.cubicTo(
        size.width * 0.01775148,
        size.height * 0.1295082,
        size.width * 0.1193296,
        size.height * 0.02459016,
        size.width * 0.1686391,
        size.height * 0.01639344);
    path_0.close();

    Paint paint0Fill = Paint()..style = PaintingStyle.fill;
    paint0Fill.color = Colors.white.withOpacity(1.0);
    canvas.drawPath(path_0, paint0Fill);

    Path path_1 = Path();
    path_1.moveTo(size.width * 0.1686391, size.height * 0.01639344);
    path_1.lineTo(size.width * 0.8254438, size.height * 0.01639344);
    path_1.lineTo(size.width * 0.9795621, size.height * 0.01639344);
    path_1.cubicTo(
        size.width * 0.9897751,
        size.height * 0.01639344,
        size.width * 0.9953550,
        size.height * 0.05043426,
        size.width * 0.9893254,
        size.height * 0.07326754);
    path_1.cubicTo(
        size.width * 0.9072604,
        size.height * 0.3840885,
        size.width * 0.9457633,
        size.height * 0.7469410,
        size.width * 0.9870592,
        size.height * 0.9377279);
    path_1.cubicTo(
        size.width * 0.9920533,
        size.height * 0.9608033,
        size.width * 0.9862604,
        size.height * 0.9918033,
        size.width * 0.9765503,
        size.height * 0.9918033);
    path_1.lineTo(size.width * 0.1686391, size.height * 0.9918033);
    path_1.cubicTo(
        size.width * 0.03846154,
        size.height * 0.9262295,
        size.width * 0.005917160,
        size.height * 0.6256836,
        size.width * 0.005917160,
        size.height * 0.4836066);
    path_1.cubicTo(
        size.width * 0.01775148,
        size.height * 0.1295082,
        size.width * 0.1193296,
        size.height * 0.02459016,
        size.width * 0.1686391,
        size.height * 0.01639344);
    path_1.close();

    Paint paint1Stroke = Paint()
      ..style = PaintingStyle.stroke
      ..strokeWidth = 2.5;
    paint1Stroke.shader = ui.Gradient.linear(
        Offset(size.width * 0.03294420, size.height * 0.01639344),
        Offset(size.width * 0.2295751, size.height * 1.626657),
        [const Color(0xFFADA0FF), const Color(0xff4B3ABC)],
        [0, 1]);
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

//Copy this CustomPainter code to the Bottom of the File
class RightCustomPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    Path path_0 = Path();
    path_0.moveTo(size.width * 0.8313609, size.height * 0.01639344);
    path_0.lineTo(size.width * 0.1745562, size.height * 0.01639344);
    path_0.lineTo(size.width * 0.02043604, size.height * 0.01639344);
    path_0.cubicTo(
        size.width * 0.01022485,
        size.height * 0.01639344,
        size.width * 0.004645621,
        size.height * 0.05043426,
        size.width * 0.01067432,
        size.height * 0.07326754);
    path_0.cubicTo(
        size.width * 0.09274142,
        size.height * 0.3840885,
        size.width * 0.05423391,
        size.height * 0.7469410,
        size.width * 0.01294314,
        size.height * 0.9377279);
    path_0.cubicTo(
        size.width * 0.007948994,
        size.height * 0.9608033,
        size.width * 0.01373905,
        size.height * 0.9918033,
        size.width * 0.02345059,
        size.height * 0.9918033);
    path_0.lineTo(size.width * 0.8313609, size.height * 0.9918033);
    path_0.cubicTo(
        size.width * 0.9615385,
        size.height * 0.9262295,
        size.width * 0.9940828,
        size.height * 0.6256836,
        size.width * 0.9940828,
        size.height * 0.4836066);
    path_0.cubicTo(
        size.width * 0.9822485,
        size.height * 0.1295082,
        size.width * 0.8806686,
        size.height * 0.02459016,
        size.width * 0.8313609,
        size.height * 0.01639344);
    path_0.close();

    Paint paint0Fill = Paint()..style = PaintingStyle.fill;
    paint0Fill.color = Colors.white.withOpacity(1.0);
    canvas.drawPath(path_0, paint0Fill);

    Path path_1 = Path();
    path_1.moveTo(size.width * 0.8313609, size.height * 0.01639344);
    path_1.lineTo(size.width * 0.1745562, size.height * 0.01639344);
    path_1.lineTo(size.width * 0.02043604, size.height * 0.01639344);
    path_1.cubicTo(
        size.width * 0.01022485,
        size.height * 0.01639344,
        size.width * 0.004645621,
        size.height * 0.05043426,
        size.width * 0.01067432,
        size.height * 0.07326754);
    path_1.cubicTo(
        size.width * 0.09274142,
        size.height * 0.3840885,
        size.width * 0.05423391,
        size.height * 0.7469410,
        size.width * 0.01294314,
        size.height * 0.9377279);
    path_1.cubicTo(
        size.width * 0.007948994,
        size.height * 0.9608033,
        size.width * 0.01373905,
        size.height * 0.9918033,
        size.width * 0.02345059,
        size.height * 0.9918033);
    path_1.lineTo(size.width * 0.8313609, size.height * 0.9918033);
    path_1.cubicTo(
        size.width * 0.9615385,
        size.height * 0.9262295,
        size.width * 0.9940828,
        size.height * 0.6256836,
        size.width * 0.9940828,
        size.height * 0.4836066);
    path_1.cubicTo(
        size.width * 0.9822485,
        size.height * 0.1295082,
        size.width * 0.8806686,
        size.height * 0.02459016,
        size.width * 0.8313609,
        size.height * 0.01639344);
    path_1.close();

    Paint paint1Stroke = Paint()
      ..style = PaintingStyle.stroke
      ..strokeWidth = 2.5;
    paint1Stroke.shader = ui.Gradient.linear(
        Offset(size.width * 0.9670533, size.height * 0.01639344),
        Offset(size.width * 0.7704260, size.height * 1.626657),
        [const Color(0xffADA0FF), const Color(0xff4B3ABC)],
        [0, 1]);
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
