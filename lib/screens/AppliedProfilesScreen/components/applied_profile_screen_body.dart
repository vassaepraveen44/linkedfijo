import 'package:flutter/material.dart';
import 'package:flutter_starter_kit/components/text/gradient_text_widget.dart';
import 'package:flutter_starter_kit/components/text/text_widget.dart';
import 'package:flutter_starter_kit/constants/image_constants.dart';
import 'package:flutter_starter_kit/constants/theme_constants.dart';
import 'package:flutter_starter_kit/screens/AppliedProfilesScreen/components/applied_profile_list_cards.dart';
import 'package:sizer/sizer.dart';

class AppliedProfileScreenBody extends StatefulWidget {
  const AppliedProfileScreenBody({super.key});

  @override
  State<AppliedProfileScreenBody> createState() =>
      _AppliedProfileScreenBodyState();
}

class _AppliedProfileScreenBodyState extends State<AppliedProfileScreenBody>
    with SingleTickerProviderStateMixin {
  late TabController _tabController;

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 3, vsync: this);
    _tabController.addListener(() {
      setState(() {}); // Update gradient when tab changes
    });
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return NestedScrollView(
      headerSliverBuilder: (context, innerBoxIsScrolled) => [
        // Job card as a sliver
        SliverToBoxAdapter(
          child: Padding(
            padding: EdgeInsets.symmetric(horizontal: 4.w, vertical: 1.h),
            child: _buildJobCard(),
          ),
        ),
        // Pinned TabBar
        SliverPersistentHeader(
          pinned: true,
          delegate: _SliverTabBarDelegate(
            TabBar(
              controller: _tabController,
              labelColor: ThemeConstants.primary,
              unselectedLabelColor: ThemeConstants.greytext,
              indicatorSize: TabBarIndicatorSize.tab,
              dividerColor: Colors.transparent, // Remove the default divider
              indicator: CustomTabIndicator(), // Custom gradient indicator
              labelPadding: EdgeInsets.symmetric(vertical: 0.h),
              tabs: [
                Tab(child: _buildTabText('Applicants', 0)),
                Tab(child: _buildTabText('Shortlisted', 1)),
                Tab(child: _buildTabText('Rejections', 2)),
              ],
            ),
          ),
        ),
      ],
      body: TabBarView(
        controller: _tabController,
        children: [
          _buildApplicantsList(),
          _buildShortlistedList(),
          _buildRejectedList()
        ],
      ),
    );
  }

  // Builds the gradient or normal text based on selection
  Widget _buildTabText(String text, int index) {
    final bool isSelected = _tabController.index == index;
    return isSelected
        ? GradientText(
            text: text,
            fontSize: 11.sp,
            fontWeight: FontWeight.w500,
          )
        : GlobalText(
            text: text,
            fontSize: 11.sp,
            fontWeight: FontWeight.w500,
            color: ThemeConstants.greytext,
          );
  }

  // Original job card widget
  Widget _buildJobCard() {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 4.w, vertical: 1.h),
      decoration: const BoxDecoration(
        borderRadius: BorderRadius.all(Radius.circular(10)),
        color: ThemeConstants.whiteBackgroundCLR,
        boxShadow: [ThemeConstants.customBoxShadow],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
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
                    ImageConstants.techweblabs,
                    height: 6.h,
                    fit: BoxFit.contain,
                  ),
                ),
              ),
              SizedBox(width: 3.w),
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  GlobalText(
                    text: 'Azure Devops Engineer',
                    color: ThemeConstants.backgroundColorDark,
                    fontWeight: FontWeight.bold,
                    fontSize: 12.sp,
                  ),
                  GlobalText(
                    text: 'techweblabs',
                    color: ThemeConstants.greytext,
                    fontWeight: FontWeight.w500,
                    fontSize: 11.sp,
                  ),
                  SizedBox(height: 2.h),
                ],
              ),
            ],
          ),
          SizedBox(height: 1.h),
          Row(
            children: [
              Icon(
                Icons.location_on_outlined,
                color: ThemeConstants.greytext,
                size: 2.h,
              ),
              SizedBox(width: 1.w),
              GlobalText(
                text: 'Madhapur, Hyderabad',
                fontSize: 9.sp,
                color: ThemeConstants.greytext,
                fontWeight: FontWeight.w400,
              ),
            ],
          ),
          SizedBox(height: 1.5.h),
          Row(
            children: [
              Image.asset(
                ImageConstants.amountCash,
                height: 1.5.h,
              ),
              SizedBox(width: 2.w),
              GlobalText(
                text: '₹20,000 - ₹40,000',
                fontSize: 9.sp,
                fontWeight: FontWeight.w500,
                color: ThemeConstants.backgroundColorDark,
              ),
            ],
          ),
          SizedBox(height: 1.h),
          Align(
            alignment: Alignment.centerRight,
            child: GlobalText(
              text: '1 Week ago',
              fontSize: 8.sp,
              color: ThemeConstants.greytext,
              fontWeight: FontWeight.w400,
            ),
          ),
        ],
      ),
    );
  }

  // List tab with top gap
  Widget _buildApplicantsList() {
    return ListView.builder(
      padding: EdgeInsets.only(top: 2.h),
      physics: const ClampingScrollPhysics(),
      itemCount: 3,
      itemBuilder: (_, index) {
        return AppliedProfileListsCards(
          appicationStatus: "Applied",
          skills: 'figma, adobe, illustrator',
          experience: 1,
          amount: '5',
          avatarHeight: 5.5.h,
          avatarLeft: 3.w,
          avatarTop: 1.h,
          avatarWidth: 12.w,
          imageUrl: ImageConstants.profile,
          title: 'UI/UX Designer',
          subtitle: 'Lavanya Reddy',
          location: 'Madhapur, Hyderabad',
          bookmarkTap: () {},
          viewStatus: 'Viewed',
          postedOn: 'April 10, 2025',
          postDetailsView: '2 days ago',
        );
      },
    );
  }
}

// List tab with top gap
Widget _buildShortlistedList() {
  return ListView.builder(
    padding: EdgeInsets.only(top: 2.h),
    physics: const ClampingScrollPhysics(),
    itemCount: 3,
    itemBuilder: (_, index) {
      return AppliedProfileListsCards(
        appicationStatus: "Shortlisted",
        skills: 'figma, adobe, illustrator',
        experience: 1,
        amount: '5',
        avatarHeight: 5.5.h,
        avatarLeft: 3.w,
        avatarTop: 1.h,
        avatarWidth: 12.w,
        imageUrl: ImageConstants.profile,
        title: 'UI/UX Designer',
        subtitle: 'Lavanya Reddy',
        location: 'Madhapur, Hyderabad',
        bookmarkTap: () {},
        viewStatus: 'Viewed',
        postedOn: 'April 10, 2025',
        postDetailsView: '2 days ago',
      );
    },
  );
}

// List tab with top gap
Widget _buildRejectedList() {
  return ListView.builder(
    padding: EdgeInsets.only(top: 2.h),
    physics: const ClampingScrollPhysics(),
    itemCount: 3,
    itemBuilder: (_, index) {
      return AppliedProfileListsCards(
        appicationStatus: "Rejected",
        skills: 'figma, adobe, illustrator',
        experience: 1,
        amount: '5',
        avatarHeight: 5.5.h,
        avatarLeft: 3.w,
        avatarTop: 1.h,
        avatarWidth: 12.w,
        imageUrl: ImageConstants.profile,
        title: 'UI/UX Designer',
        subtitle: 'Lavanya Reddy',
        location: 'Madhapur, Hyderabad',
        bookmarkTap: () {},
        viewStatus: 'Viewed',
        postedOn: 'April 10, 2025',
        postDetailsView: '2 days ago',
      );
    },
  );
}

class CustomTabIndicator extends Decoration {
  @override
  BoxPainter createBoxPainter([VoidCallback? onChanged]) {
    return _CustomTabIndicatorPainter();
  }
}

class _CustomTabIndicatorPainter extends BoxPainter {
  @override
  void paint(Canvas canvas, Offset offset, ImageConfiguration configuration) {
    final Rect rect = offset & configuration.size!;
    final Paint paint = Paint()
      ..shader = ThemeConstants.kAppGradient.createShader(rect)
      ..strokeWidth = 2
      ..style = PaintingStyle.stroke;

    final double width = rect.width * 0.7;
    final double startX = rect.left + (rect.width - width) / 2;
    final double endX = startX + width;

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
