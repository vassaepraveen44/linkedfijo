import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_starter_kit/providers/main_home_provider.dart';
import 'package:get/get.dart';
import 'package:provider/provider.dart';
import 'package:shimmer/shimmer.dart';
import 'package:sizer/sizer.dart';

import '../../../components/forms/global_search_filed.dart';
import '../../../components/text/text_widget.dart';
import '../../../constants/image_constants.dart';
import '../../../constants/theme_constants.dart';
import '../../../providers/profile_provider.dart';
import '../../../utils/helpers/twl.dart';
import '../../FindJobSearchScreen/find_job_search_screen.dart';

class FijoAppBar extends StatelessWidget implements PreferredSizeWidget {
  final String logoPath;
  final String profileImagePath;

  final VoidCallback onQuickServiceTap, profileonTap;
  final TextEditingController? searchController;

  FijoAppBar({
    Key? key,
    required this.logoPath,
    required this.profileImagePath,
    required this.onQuickServiceTap,
    this.searchController,
    required this.profileonTap,
  })  : _height = 380,
        super(key: key);

  final double _height;

  @override
  Size get preferredSize => Size.fromHeight(_height);

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: _height,
      child: Stack(
        clipBehavior: Clip.none,
        children: [
          Consumer<MainHomeProvider>(
            builder: (BuildContext context, value, Widget? child) {
              if (value.isLoading) {
                return Shimmer(
                  gradient: LinearGradient(
                    colors: [Colors.grey[300]!, Colors.grey[100]!],
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                  ),
                  child: Container(height: 14.7.h, width: 14.7.w),
                );
              }
              if (value.getoverAllBannersTOPList == null ||
                  value.getoverAllBannersTOPList.isEmpty) {
                return const Center(child: Text('No banner TOP'));
              }
              return ClipRRect(
                borderRadius: BorderRadius.circular(10),
                child: Center(
                  child: Image.network(
                    value.getoverAllBannersTOPList[0]['image_url'],
                    height: 80.7.h,
                    width: Get.width,
                    fit: BoxFit.fitWidth,
                  ),
                ),
              );
            },
          ),

          Positioned(
            top: 3.8.h,
            left: 16,
            right: 16,
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Padding(
                  padding: const EdgeInsets.only(left: 16.0),
                  child: Image.asset(
                    logoPath,
                    height: 4.h,
                  ),
                ),
                Consumer<ProfileProvider>(
                    builder: (builderContext, provider, child) {
                  return GestureDetector(
                    onTap: profileonTap,
                    child: provider.isLoading
                        ? CircularProgressIndicator(
                            color: ThemeConstants.whiteBackgroundCLR,
                            strokeWidth: 2,
                            backgroundColor: Colors.transparent,
                          )
                        : provider.profileImageUrl.toString().isNotEmpty
                            ? CachedNetworkImage(
                                imageUrl: provider.profileImageUrl.toString(),
                                imageBuilder: (context, imageProvider) =>
                                    CircleAvatar(
                                  radius: 13.sp,
                                  backgroundImage: imageProvider,
                                ),
                                placeholder: (context, url) => SizedBox(
                                  width: 6.0.w,
                                  height: 6.0.h,
                                  child: Center(
                                    child: CircularProgressIndicator(
                                        strokeWidth: 2),
                                  ),
                                ),
                                errorWidget: (context, url, error) =>
                                    CircleAvatar(
                                  radius: 13.sp,
                                  child: Icon(
                                    Icons.error,
                                    size: 40,
                                    color: Colors.red,
                                  ),
                                ),
                              )
                            : Icon(
                                Icons.person,
                                size: 60,
                                color: Colors.grey[300],
                              ),
                  );
                }),
              ],
            ),
          ),

          // Search bar
          Positioned(
            top: kToolbarHeight + 18,
            left: 16,
            right: 16,
            child: Column(
              children: [
                SizedBox(
                  height: 2.1.h,
                ),
                GlobalSearchField(
                  tappedOn: () {
                    Twl.navigateToScreenAnimated(FindJobSearchScreen(),
                        context: context);
                  },
                ),
                SizedBox(
                  height: 2.5.h,
                ),
              ],
            ),
          ),

          // Quick Services floating card
          Positioned(
            bottom: -60,
            left: 16,
            right: 16,
            child: GestureDetector(
              onTap: onQuickServiceTap,
              child: Container(
                decoration: BoxDecoration(
                  color: ThemeConstants.primary,
                  borderRadius: BorderRadius.circular(20),
                  boxShadow: const [ThemeConstants.customBoxShadow],
                ),
                child: Padding(
                  padding: EdgeInsets.symmetric(horizontal: 4.w, vertical: 3.h),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Row(
                        children: [
                          Image.asset(
                            ImageConstants.alltime,
                            height: 4.h,
                          ),
                          SizedBox(width: 3.w),
                          Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              GlobalText(
                                text: "Quick Services",
                                fontSize: 9.sp,
                                fontWeight: FontWeight.w600,
                                color: ThemeConstants.whiteBackgroundCLR,
                              ),
                              SizedBox(height: 1.h),
                              GlobalText(
                                text: "Need it Fixed? Get help in Minutes",
                                fontSize: 8.sp,
                                fontWeight: FontWeight.w400,
                                color: ThemeConstants.whiteBackgroundCLR,
                              ),
                            ],
                          ),
                        ],
                      ),
                      Container(
                        width: 20.w,
                        height: 5.h,
                        decoration: const BoxDecoration(
                          shape: BoxShape.circle,
                          color: Color(0xFFE8EAFF),
                        ),
                        child: const Icon(
                          Icons.arrow_forward,
                          color: Color(0xFF4169E1),
                          size: 24,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
