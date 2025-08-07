import 'package:flutter/material.dart';
import 'package:flutter_starter_kit/components/text/gradient_text_widget.dart';
import 'package:flutter_starter_kit/components/text/text_widget.dart';
import 'package:flutter_starter_kit/constants/image_constants.dart';
import 'package:flutter_starter_kit/constants/theme_constants.dart';
import 'package:flutter_starter_kit/screens/StaffDetailsScreen/components/profile_header_card.dart';
import 'package:flutter_starter_kit/screens/StaffDetailsScreen/components/staff_details_card.dart';
import 'package:sizer/sizer.dart';

class StaffDetailsScreenBody extends StatefulWidget {
  const StaffDetailsScreenBody({Key? key}) : super(key: key);

  @override
  _StaffDetailsScreenBodyState createState() => _StaffDetailsScreenBodyState();
}

class _StaffDetailsScreenBodyState extends State<StaffDetailsScreenBody>
    with SingleTickerProviderStateMixin {
  late TabController _tabController;

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 2, vsync: this);
    _tabController.addListener(() => setState(() {}));
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 2,
      child: NestedScrollView(
        headerSliverBuilder: (context, innerScrolled) => [
          SliverToBoxAdapter(
            child: ProfileHeaderCard(
              imageUrl:
                  'https://images.pexels.com/photos/774909/pexels-photo-774909.jpeg',
              name: 'Mareddy Lavanya',
              role: 'UI/UX Design',
              email: 'mareddylavanya5@gmail.com',
              onBookmarkTap: () {},
            ),
          ),
          const SliverToBoxAdapter(
            child: StaffDetailsCard(
              experience: '2yr 6m',
              salary: '5 LPA',
              location: 'Hyderabad',
              preferredLocations: ['Pune'],
              employmentTypes: ['Full-time', 'Internship', 'Freelance'],
              jobTypes: ['Contractual', 'Temporary'],
              shifts: ['Day-shift', 'Night-shift', 'Rotational'],
              availability: ['Join in 30 days'],
            ),
          ),
          // Pinned TabBar
          SliverPersistentHeader(
            pinned: true,
            delegate: _SliverTabBarDelegate(
              TabBar(
                controller: _tabController,
                labelColor: ThemeConstants.blackColor,
                unselectedLabelColor: ThemeConstants.greytext,
                dividerColor: Colors.transparent,
                unselectedLabelStyle: TextStyle(
                  fontSize: 11.sp,
                  fontWeight: FontWeight.w600,
                ),
                indicatorColor: ThemeConstants.blackColor,
                indicatorWeight: 2,
                indicatorSize: TabBarIndicatorSize.label,
                tabs: [
                  Tab(
                    child: GlobalText(
                      text: 'Job Details',
                      fontSize: 12.sp,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  Tab(
                    child: GlobalText(
                      text: 'Company Details',
                      fontSize: 12.sp,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
        body: TabBarView(
          controller: _tabController,
          children: [
            SingleChildScrollView(
              padding: EdgeInsets.symmetric(horizontal: 4.w, vertical: 2.h),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  GlobalText(
                    text: 'Personal details go here...',
                    fontSize: 12.sp,
                  ),
                ],
              ),
            ),
            SingleChildScrollView(
              padding: EdgeInsets.symmetric(horizontal: 4.w, vertical: 2.h),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  GlobalText(
                    text: 'Work experience items go here...',
                    fontSize: 12.sp,
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildTabText(String text, int index) {
    final isSelected = _tabController.index == index;
    return isSelected
        ? GradientText(
            text: text,
            fontSize: 10.sp,
            fontWeight: FontWeight.w500,
          )
        : GlobalText(
            text: text,
            fontSize: 10.sp,
            fontWeight: FontWeight.w500,
            color: ThemeConstants.greytext,
          );
  }
}

class CustomTabIndicator extends Decoration {
  @override
  BoxPainter createBoxPainter([VoidCallback? onChanged]) {
    return _CustomTabIndicatorPainter();
  }
}

class _CustomTabIndicatorPainter extends BoxPainter {
  @override
  void paint(Canvas canvas, Offset offset, ImageConfiguration config) {
    final rect = offset & config.size!;
    final paint = Paint()
      ..shader = ThemeConstants.kAppGradient.createShader(rect)
      ..strokeWidth = 3
      ..style = PaintingStyle.stroke;

    final width = rect.width * 0.6;
    final startX = rect.left + (rect.width - width) / 2;
    final endX = startX + width;

    canvas.drawLine(
      Offset(startX, rect.bottom),
      Offset(endX, rect.bottom),
      paint,
    );
  }
}

class _SliverTabBarDelegate extends SliverPersistentHeaderDelegate {
  final TabBar _tabBar;
  _SliverTabBarDelegate(this._tabBar);

  @override
  double get minExtent => _tabBar.preferredSize.height;
  @override
  double get maxExtent => _tabBar.preferredSize.height;

  @override
  Widget build(
      BuildContext context, double shrinkOffset, bool overlapsContent) {
    return Container(
      color: Colors.white,
      child: _tabBar,
    );
  }

  @override
  bool shouldRebuild(covariant _SliverTabBarDelegate oldDelegate) {
    return oldDelegate._tabBar != _tabBar;
  }
}
