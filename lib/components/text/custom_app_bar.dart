import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_starter_kit/components/forms/global_search_filed.dart';
import 'package:flutter_starter_kit/constants/image_constants.dart';
import 'package:flutter_starter_kit/providers/profile_provider.dart';
import 'package:flutter_starter_kit/screens/FindJobSearchScreen/find_job_search_screen.dart';
import 'package:get/get.dart';
import 'package:provider/provider.dart';
import 'package:sizer/sizer.dart';

import '../../constants/theme_constants.dart';
import '../../providers/quick_services_categories_provider.dart';
import '../../utils/helpers/twl.dart';
import '../loaders/shimmer_loading.dart';

class CustomAppBar extends StatelessWidget implements PreferredSizeWidget {
  /// Height of the entire custom app bar (status bar + toolbar).
  ///
  /// Typically, you might want:
  ///  - ~24 px for status bar height
  ///  - ~56 px for the main toolbar
  /// for a total of ~80 px. Adjust as needed.
  final double customAppBarHeight;
  final VoidCallback? profileonTap;

  const CustomAppBar({
    Key? key,
    this.customAppBarHeight = 150,
    this.profileonTap,
  }) : super(key: key);

  @override
  Size get preferredSize => Size.fromHeight(customAppBarHeight);

  @override
  Widget build(BuildContext context) {
    // Force status bar icons to be light
    // or dark depending on the background you choose.
    SystemChrome.setSystemUIOverlayStyle(
      SystemUiOverlayStyle.light.copyWith(
        statusBarColor: Colors.transparent,
      ),
    );

    return Stack(
      children: [
        ClipRRect(
          borderRadius: const BorderRadius.only(
              bottomLeft: Radius.circular(24),
              bottomRight: Radius.circular(24)),
          child: Image.asset(
            ImageConstants.backgroundimage,
            width: 100.w,
            fit: BoxFit.cover,
          ),
        ),
        SafeArea(
          child: Padding(
            padding: EdgeInsets.only(left: 4.w, bottom: 0.5.h, right: 4.w),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                Row(
                  children: [
                    // Logo or brand name
                    Image.asset(
                      ImageConstants.appLogoPath,
                      height: 4.h,
                      // scale: 4,
                    ),
                    const Spacer(),
                    // Circular avatar
                    // GestureDetector(
                    //   onTap: profileonTap,
                    //   child: CircleAvatar(
                    //     radius: 13.sp,
                    //     backgroundImage: const AssetImage(
                    //       ImageConstants.profile,
                    //     ),
                    //   ),
                    // ),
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
                                    imageUrl:
                                        provider.profileImageUrl.toString(),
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
                GlobalSearchField(
                  readstatus: true,
                  tappedOn: () {
                    // Twl.navigateToScreenAnimated(FindJobSearchScreen(),
                    //     context: context);
                    Navigator.push(
                        context,
                        MaterialPageRoute(
                            builder: (_) => FindJobSearchScreen())).then((_) {
                      context
                          .read<QuickServicesCategoriesProvider>()
                          .searchFeildController
                          .clear();
                      Provider.of<QuickServicesCategoriesProvider>(context,
                              listen: false)
                          .setTitle("");
                    });
                  },
                  onChanged: (val) {},
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }
}
