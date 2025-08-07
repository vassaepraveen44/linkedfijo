import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_starter_kit/components/buttons/global_button2.dart';
import 'package:flutter_starter_kit/components/loaders/shimmer_loading.dart';
import 'package:flutter_starter_kit/components/text/custom_app_bar.dart';
import 'package:flutter_starter_kit/components/text/gradient_text_widget.dart';
import 'package:flutter_starter_kit/constants/image_constants.dart';
import 'package:flutter_starter_kit/screens/ChatScreen/chats.dart';
import 'package:flutter_starter_kit/screens/ServicesScreen/ratings_reviews.dart';
import 'package:flutter_starter_kit/utils/helpers/twl.dart';
import 'package:gradient_borders/gradient_borders.dart';
import 'package:provider/provider.dart';
import 'package:shimmer/shimmer.dart';
import 'package:sizer/sizer.dart';
import '../../components/text/text_widget.dart';
import '../../constants/theme_constants.dart';
import '../../providers/help_profile_provider.dart';
import 'package:flutter_rating_stars/flutter_rating_stars.dart';

class HelperProfilePage extends StatefulWidget {
  const HelperProfilePage({Key? key}) : super(key: key);

  @override
  State<HelperProfilePage> createState() => _HelperProfilePageState();
}

class _HelperProfilePageState extends State<HelperProfilePage> {
  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) async {
      final provider = context.read<HelperProfileProvider>();
      // Data will automatically show shimmer because isLoading is true by default
      await provider.ViewServiceProviderProfile(context);
    });
  }

  @override
  Widget build(BuildContext context) {
    // String _formatMonths(String dateString) {
    //   DateTime reviewDate = DateTime.parse(dateString);
    //   DateTime now = DateTime.now();
    //   Duration difference = now.difference(reviewDate);

    //   if (difference.inDays < 1) {
    //     return "today";
    //   } else if (difference.inDays <= 3) {
    //     return "${difference.inDays} day${difference.inDays > 1 ? 's' : ''} ago";
    //   } else if (difference.inDays <= 7) {
    //     return "7 days ago";
    //   } else if (difference.inDays <= 30) {
    //     return "${(difference.inDays ~/ 7) * 7} days ago";
    //   } else {
    //     return "1 month ago";
    //   }
    // }

    return Scaffold(
      appBar: ThemeConstants.transparentAppBar,
      floatingActionButton: const ActionButtons(),
      floatingActionButtonLocation: FloatingActionButtonLocation.centerDocked,
      backgroundColor: Colors.white,
      body: Consumer<HelperProfileProvider>(
        builder: (BuildContext context, value, Widget? child) {
          if (value.isLoading) {
            return _buildShimmerLoading();
          }

          if (value.serviceProfileList == null ||
              value.serviceProfileList.isEmpty) {
            return _buildEmptyState();
          }

          return SingleChildScrollView(
            // Add padding to bottom to account for floating action buttons
            padding: EdgeInsets.only(
                bottom: 15
                    .h), // Adjust this value based on your ActionButtons height
            child: Column(
              children: [
                const ProfileHeader(),
                Padding(
                  padding: EdgeInsets.symmetric(horizontal: 3.w, vertical: 2.h),
                  child: Column(
                    children: [
                      StatisticsSection(),
                      SizedBox(
                        height: 2.h,
                      ),
                      const ExpertiseSection(),
                      SizedBox(
                        height: 2.h,
                      ),
                      const LanguagesSection(),
                      SizedBox(
                        height: 2.h,
                      ),
                      const PaymentModesSection(),
                      SizedBox(
                        height: 2.h,
                      ),
                      const RatingAndReviewSection(),
                      SizedBox(
                        height: 2.h,
                      ),
                    ],
                  ),
                ),
              ],
            ),
          );
        },
      ),
    );
  }

  Widget _buildShimmerLoading() {
    return SingleChildScrollView(
      child: Shimmer.fromColors(
        baseColor: Colors.grey[300]!,
        highlightColor: Colors.grey[100]!,
        child: Column(
          children: [
            Container(
              height: 30.h,
              color: Colors.white,
            ),
            Padding(
              padding: EdgeInsets.symmetric(horizontal: 3.w, vertical: 2.h),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Container(
                    height: 10.h,
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(16),
                    ),
                  ),
                  SizedBox(height: 2.h),
                  Container(
                    height: 5.h,
                    width: 30.w,
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(8),
                    ),
                  ),
                  SizedBox(height: 1.h),
                  Container(
                    height: 15.h,
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(16),
                    ),
                  ),
                  // Add more shimmer containers as needed
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildEmptyState() {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          SizedBox(height: 2.h),
          GlobalText(
            text: 'No Profile Data Available',
            fontSize: 14.sp,
            fontWeight: FontWeight.w600,
          ),
          SizedBox(height: 1.h),
          GlobalText(
            text: 'Profile information is currently unavailable',
            fontSize: 10.sp,
            color: Colors.grey,
          ),
          SizedBox(height: 3.h),
          // GlobalNormalButton(
          //   width: 40.w,
          //   text: 'Retry',
          //   onPressed: () {
          //     context.read<HelperProfileProvider>().ViewServiceProviderProfile();
          //   },
          // ),
        ],
      ),
    );
  }
}

class ProfileHeader extends StatelessWidget {
  const ProfileHeader({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    // String _formatMonths(String dateString) {
    //   if (dateString.isEmpty) return "0 months";

    //   try {
    //     DateTime reviewDate = DateTime.parse(dateString);
    //     DateTime now = DateTime.now();

    //     int months =
    //         (now.year - reviewDate.year) * 12 + now.month - reviewDate.month;

    //     if (months <= 0) return "Less than a month";
    //     if (months == 1) return "1 month";
    //     return "$months months";
    //   } catch (e) {
    //     return "0 months";
    //   }
    // }
    String formatDateDifference(String? dateStr) {
      if (dateStr == null || dateStr.isEmpty) {
        return "Not available";
      }

      try {
        DateTime dateTime = DateTime.parse(dateStr);
        DateTime now = DateTime.now();
        Duration diff = now.difference(dateTime);

        if (diff.inDays < 1) {
          return "today";
        } else if (diff.inDays <= 3) {
          return "${diff.inDays} day${diff.inDays > 1 ? 's' : ''} ago";
        } else if (diff.inDays <= 7) {
          return "7 days ago";
        } else if (diff.inDays <= 30) {
          int roundedWeek = (diff.inDays ~/ 7) * 7;
          return "$roundedWeek days ago";
        } else {
          return "1 month ago";
        }
      } catch (e) {
        return "Not available";
      }
    }
    // String formatDateDifference(String dateStr) {
    //   DateTime dateTime = DateTime.parse(dateStr);
    //   DateTime now = DateTime.now();
    //   Duration diff = now.difference(dateTime);

    //   if (diff.inDays < 1) {
    //     return "today";
    //   } else if (diff.inDays <= 3) {
    //     return "${diff.inDays} day${diff.inDays > 1 ? 's' : ''} ago";
    //   } else if (diff.inDays <= 7) {
    //     return "7 days ago";
    //   } else if (diff.inDays <= 30) {
    //     int roundedWeek = (diff.inDays ~/ 7) * 7;
    //     return "$roundedWeek days ago";
    //   } else {
    //     return "1 month ago";
    //   }
    // }

    return Consumer<HelperProfileProvider>(
      builder: (BuildContext context, value, Widget? child) {
        return ClipRRect(
          borderRadius: const BorderRadius.only(
            bottomLeft: Radius.circular(24),
            bottomRight: Radius.circular(24),
          ),
          child: Stack(
            children: [
              // Background Image
              Image.asset(
                ImageConstants
                    .backgroundimage, // replace with your actual image path
                width: double.infinity,
                height: 30.h,
                fit: BoxFit.cover,
              ),
              // Overlay content
              Padding(
                padding: EdgeInsets.symmetric(horizontal: 3.w, vertical: 4.h),
                child: Column(
                  children: [
                    Row(
                      children: [
                        IconButton(
                          icon:
                              const Icon(Icons.arrow_back, color: Colors.white),
                          onPressed: () {
                            Navigator.of(context).pop();
                          },
                        ),
                        GlobalText(
                          text: 'Profile',
                          color: Colors.white,
                          fontSize: 12.sp,
                          fontWeight: FontWeight.w500,
                        ),
                        const Spacer(),
                        InkWell(
                          onTap: () {},
                          child: Image.asset(
                            ImageConstants.share,
                            width: 5.w,
                          ),
                        ),
                      ],
                    ),
                    SizedBox(height: 1.h),
                    Row(
                      children: [
                        CircleAvatar(
                          radius: 23.w / 2, // half of your desired width
                          backgroundColor:
                              Colors.grey.shade200, // optional background
                          child: ClipOval(
                            child: CachedNetworkImage(
                              imageUrl:
                                  value.serviceProfileList['profile_image'],
                              width: 23.w,
                              height: 23.w,
                              fit: BoxFit.cover,
                              placeholder: (context, url) => Shimmer.fromColors(
                                baseColor: Colors.grey.shade300,
                                highlightColor: Colors.grey.shade100,
                                child: Container(
                                  width: 23.w,
                                  height: 23.w,
                                  color: Colors.white,
                                ),
                              ),
                              errorWidget: (context, url, error) => Container(
                                width: 23.w,
                                height: 23.w,
                                color: Colors.grey.shade200,
                                child: Icon(
                                  Icons.error_outline,
                                  color: Colors.redAccent,
                                  size: 20.sp,
                                ),
                              ),
                            ),
                          ),
                        ),
                        SizedBox(width: 5.w),
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            GlobalText(
                              text: value.serviceProfileList['name'],
                              color: Colors.white,
                              fontSize: 11.sp,
                              fontWeight: FontWeight.bold,
                            ),
                            SizedBox(height: 0.5.h),
                            Row(
                              children: [
                                Image.asset(
                                  ImageConstants.location2,
                                  width: 4.w,
                                  height: 2.h,
                                ),
                                GlobalText(
                                  text:
                                      "${value.serviceProfileList['area']} , ${value.serviceProfileList['city']}",
                                  color: Colors.white70,
                                  fontSize: 8.sp,
                                  fontWeight: FontWeight.w400,
                                ),
                              ],
                            ),
                            SizedBox(height: 0.5.h),
                            // Padding(
                            //   padding: EdgeInsets.only(left: 1.2.w),
                            //   child: GlobalText(
                            //     text:
                            //         "Since ${value.serviceProfileList['latest_review_date'].toString()} months",
                            //     color: Colors.white70,
                            //     fontSize: 8.sp,
                            //   ),
                            // ),
                            Padding(
                              padding: EdgeInsets.only(left: 1.2.w),
                              child: GlobalText(
                                text: formatDateDifference(
                                  value.serviceProfileList['latest_review_date']
                                      .toString(),
                                ),
                                color: Colors.white70,
                                fontSize: 8.sp,
                              ),
                            ),
                            SizedBox(height: 0.5.h),
                            Row(
                              children: [
                                Image.asset(
                                  ImageConstants.location2,
                                  width: 4.w,
                                  height: 2.h,
                                  color: Colors.white70,
                                ),
                                SizedBox(
                                  width: 0.1.w,
                                ),
                                Padding(
                                  padding: EdgeInsets.only(left: 1.2.w),
                                  child: GlobalText(
                                    text: value.serviceProfileList['distance'],
                                    color: Colors.white70,
                                    fontSize: 9.sp,
                                    fontWeight: FontWeight.w500,
                                  ),
                                ),
                              ],
                            ),
                          ],
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}

class StatisticsSection extends StatelessWidget {
  const StatisticsSection({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Consumer<HelperProfileProvider>(
      builder: (BuildContext context, value, Widget? child) {
        return Container(
          padding: EdgeInsets.symmetric(vertical: 2.h, horizontal: 5.w),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(16.0),
            border: Border.all(
              color: Colors.grey.withOpacity(0.2),
              width: 1.5,
            ),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withOpacity(0.07),
                blurRadius: 10.0,
                spreadRadius: 1.0,
                offset: const Offset(0, 4),
              ),
            ],
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween, // evenly spaced
            children: [
              StatItem(
                imageAssetPath: ImageConstants.experience2,
                title: value.serviceProfileList['experience_years'].toString(),
                subtitle: 'Experience',
              ),
              StatItem(
                imageAssetPath: ImageConstants.gender,
                title: value.serviceProfileList['gender'],
                subtitle: 'Gender',
              ),
              StatItem(
                imageAssetPath: ImageConstants.bookmark3,
                title: value.serviceProfileList['jobs_done'].toString(),
                subtitle: 'Jobs Done',
              ),
            ],
          ),
        );
      },
    );
  }
}

class StatItem extends StatelessWidget {
  final String imageAssetPath;
  final String title;
  final String subtitle;

  const StatItem({
    Key? key,
    required this.imageAssetPath,
    required this.title,
    required this.subtitle,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Image.asset(
          imageAssetPath,
          width: 6.w,
          height: 6.w,
          // Optional: color tint
        ),
        SizedBox(height: 0.5.h),
        GlobalText(
          text: title,
          fontWeight: FontWeight.bold,
          fontSize: 9.sp,
        ),
        GlobalText(
          text: subtitle,
          color: Colors.grey.shade600,
          fontWeight: FontWeight.w500,
          fontSize: 8.sp,
        ),
      ],
    );
  }
}

class ExpertiseSection extends StatelessWidget {
  const ExpertiseSection({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Consumer<HelperProfileProvider>(
      builder:
          (BuildContext context, HelperProfileProvider value, Widget? child) {
        // Get the provider_skills array and ensure it's not null
        final providerSkills =
            value.serviceProfileList['provider_skills'] as List<dynamic>? ?? [];

        return Column(
          children: [
            Align(
              alignment: Alignment.centerLeft,
              child: GlobalText(
                text: 'Expertise',
                fontSize: 12.sp,
                fontWeight: FontWeight.bold,
              ),
            ),
            SizedBox(height: 1.h),
            GridView.builder(
              shrinkWrap: true,
              physics: const ScrollPhysics(),
              itemCount: providerSkills.length,
              gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 3,
                mainAxisExtent: 35,
                mainAxisSpacing: 8,
                crossAxisSpacing: 8,
              ),
              itemBuilder: (_, index) {
                final skill = providerSkills[index];
                return Container(
                  padding:
                      EdgeInsets.symmetric(horizontal: 2.w, vertical: 0.8.h),
                  decoration: BoxDecoration(
                    gradient: ThemeConstants.containerBackgroundGradient,
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: GradientText(
                    text: "${skill['name']?.toString() ?? ''}  "
                        "${skill['custom_skill']?.toString() ?? ""}"
                        "",
                    fontSize: 9.sp,
                  ),
                );
              },
            ),
          ],
        );
      },
    );
  }
}

class SkillChip extends StatelessWidget {
  final String skill;

  const SkillChip({Key? key, required this.skill}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 2.w, vertical: 0.8.h),
      decoration: BoxDecoration(
        gradient: ThemeConstants.containerBackgroundGradient,
        borderRadius: BorderRadius.circular(20),
      ),
      child: GradientText(text: skill, fontSize: 9.sp),
    );
  }
}

class LanguagesSection extends StatelessWidget {
  const LanguagesSection({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    // final languages = ['Telugu', 'Hindi', 'English'];

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      // Remove crossAxisAlignment property or change to CrossAxisAlignment.stretch
      children: [
        Align(
          alignment: Alignment.centerLeft, // Align just the title to the left
          child: GlobalText(
            text: 'Known Languages',
            fontSize: 12.sp,
            fontWeight: FontWeight.bold,
          ),
        ),
        SizedBox(height: 1.h),
        Consumer<HelperProfileProvider>(
          builder: (BuildContext context, HelperProfileProvider value,
              Widget? child) {
            return SizedBox(
              height: 3.5.h,
              child: ListView.builder(
                  shrinkWrap: true,
                  scrollDirection: Axis.horizontal,
                  itemCount:
                      value.serviceProfileList['provider_languages'].length,
                  itemBuilder: (_, i) {
                    return Container(
                      margin: EdgeInsets.only(right: 2.1.w),
                      padding: EdgeInsets.symmetric(
                          horizontal: 3.w, vertical: 0.5.h),
                      decoration: BoxDecoration(
                        border: Border.all(color: Colors.grey),
                        borderRadius: BorderRadius.circular(20),
                      ),
                      child: GlobalText(
                        text: value.serviceProfileList['provider_languages'][i]
                            ['language'],
                        fontSize: 9.sp,
                        color: ThemeConstants.secondaryTextColorDark,
                      ),
                    );
                  }),
            );
          },
        )
      ],
    );
  }
}

class PaymentModesSection extends StatelessWidget {
  const PaymentModesSection({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Align(
      alignment: Alignment.centerLeft,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          GlobalText(
            text: 'Accepted Payment Modes',
            fontSize: 12.sp,
            fontWeight: FontWeight.bold,
          ),
          SizedBox(height: 1.h),
          Consumer<HelperProfileProvider>(
            builder: (BuildContext context, HelperProfileProvider value,
                Widget? child) {
              return SizedBox(
                height: 3.5.h,
                child: ListView.builder(
                    shrinkWrap: true,
                    scrollDirection: Axis.horizontal,
                    itemCount: value.serviceProfileList['payment_modes'].length,
                    itemBuilder: (_, i) {
                      return Container(
                        margin: EdgeInsets.only(left: 2.1.w),
                        padding: EdgeInsets.symmetric(
                            horizontal: 2.w, vertical: 0.5.h),
                        decoration: BoxDecoration(
                          border: Border.all(color: Colors.grey),
                          borderRadius: BorderRadius.circular(20),
                        ),
                        child: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            // Image.asset(
                            //   assetImagePath,
                            //   width: 4.w,
                            //   height: 4.w,
                            //   fit: BoxFit.contain,
                            // ),
                            SizedBox(width: 1.w),
                            GlobalText(
                              text: value.serviceProfileList['payment_modes'][i]
                                  ['payment_mode'],
                              fontSize: 9.sp,
                              color: ThemeConstants.secondaryTextColorDark,
                            ),
                          ],
                        ),
                      );
                    }),
              );
            },
          ),
          // Row(
          //   children: [
          //     const PaymentMethodChip(
          //       assetImagePath: ImageConstants.cash,
          //       label: 'Cash',
          //     ),
          //     SizedBox(width: 2.w),
          //     const PaymentMethodChip(
          //       assetImagePath: ImageConstants.upi,
          //       label: 'UPI',
          //     ),
          //     SizedBox(width: 2.w),
          //     const PaymentMethodChip(
          //       assetImagePath: ImageConstants.debitcard,
          //       label: 'Debit/Credit Card',
          //     ),
          //   ],
          // ),
        ],
      ),
    );
  }
}

class PaymentMethodChip extends StatelessWidget {
  final String assetImagePath;
  final String label;

  const PaymentMethodChip({
    Key? key,
    required this.assetImagePath,
    required this.label,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 2.w, vertical: 0.5.h),
      decoration: BoxDecoration(
        border: Border.all(color: Colors.grey),
        borderRadius: BorderRadius.circular(20),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Image.asset(
            assetImagePath,
            width: 4.w,
            height: 4.w,
            fit: BoxFit.contain,
          ),
          SizedBox(width: 1.w),
          GlobalText(
            text: label,
            fontSize: 9.sp,
            color: ThemeConstants.secondaryTextColorDark,
          ),
        ],
      ),
    );
  }
}

class RatingAndReviewSection extends StatefulWidget {
  const RatingAndReviewSection({Key? key}) : super(key: key);

  @override
  State<RatingAndReviewSection> createState() => _RatingAndReviewSectionState();
}

class _RatingAndReviewSectionState extends State<RatingAndReviewSection> {
  @override
  Widget build(BuildContext context) {
    return Consumer<HelperProfileProvider>(
      builder: (BuildContext context, value, Widget? child) {
        // Add null check for serviceProfileList and provider_profile
        final providerProfile = value.serviceProfileList;
        if (providerProfile == null) {
          return const SizedBox(); // Return empty widget if data is null
        }

        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            GlobalText(
              text: 'Rating & Review',
              fontSize: 11.sp,
              fontWeight: FontWeight.bold,
            ),
            SizedBox(height: 1.h),
            GestureDetector(
              onTap: () async {
                context.read<HelperProfileProvider>().providerIdFun =
                    await value.serviceProfileList['id'].toString();
                Twl.navigateToScreenAnimated(
                  const RatingsAndReviewsPage(),
                  context: context,
                );
              },
              child: Container(
                padding: EdgeInsets.all(3.w),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(16.0),
                  border: Border.all(
                    color: Colors.grey.withOpacity(0.2),
                    width: 1.5,
                  ),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withOpacity(0.07),
                      blurRadius: 10.0,
                      spreadRadius: 1.0,
                      offset: const Offset(0, 4),
                    ),
                  ],
                ),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        GlobalText(
                          text: providerProfile['avg_rating'] ?? "",
                          fontSize: 10.sp,
                          fontWeight: FontWeight.bold,
                        ),
                        RatingStars(
                          value:
                              double.parse(providerProfile['avg_rating'] ?? 0),
                          onValueChanged: (v) {},
                          starBuilder: (index, color) => Icon(
                            Icons.star,
                            color: color,
                            size: 2.5.h,
                          ),
                          starCount: 5,
                          starSize: 20,
                          valueLabelVisibility: false, // hide number text
                          maxValue: 5,
                          starSpacing: 2,
                          maxValueVisibility: false,
                          animationDuration: Duration(milliseconds: 1000),
                          valueLabelPadding: const EdgeInsets.symmetric(
                              vertical: 1, horizontal: 8),
                          valueLabelMargin: const EdgeInsets.only(right: 8),
                          starColor: Colors.yellow,
                        ),
                        // Row(
                        //   children: List.generate(
                        //     int.parse(providerProfile['avg_rating']),
                        //     (index) => Padding(
                        //       padding: EdgeInsets.symmetric(horizontal: 0.5.w),
                        //       child: Image.asset(
                        //         ImageConstants.star,
                        //         width: 3.5.w,
                        //       ),
                        //     ),
                        //   ),
                        // ),
                        SizedBox(height: 0.5.h),
                        GlobalText(
                          text:
                              '${providerProfile['total_reviews'] ?? ""} Reviews',
                          fontSize: 9.sp,
                          color: Colors.grey.shade600,
                          fontWeight: FontWeight.w500,
                        ),
                      ],
                    ),
                    SizedBox(width: 4.w),
                    Expanded(
                      child: Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          CircleAvatar(
                            radius: 22,
                            child: ClipOval(
                              child: CachedNetworkImage(
                                imageUrl: (providerProfile[
                                                'latest_review_user_image'] ==
                                            null ||
                                        providerProfile[
                                                'latest_review_user_image'] ==
                                            "")
                                    ? ImageConstants.profileimage
                                    : providerProfile[
                                                'latest_review_user_image']
                                            .toString() ??
                                        '',
                                fit: BoxFit.cover,
                                width: 44,
                                height: 44,
                                placeholder: (context, url) =>
                                    CircularProgressIndicator(),
                                errorWidget: (context, url, error) =>
                                    CircleAvatar(
                                  radius: 22,
                                  backgroundImage: AssetImage(
                                    ImageConstants.profileimage,
                                  ),
                                ),
                              ),
                            ),
                          ),
                          //  CircleAvatar(
                          //     radius: 22,
                          //     backgroundImage: AssetImage(
                          //       ImageConstants.profileimage,
                          //     ),
                          //   ),
                          SizedBox(width: 3.w),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                GlobalText(
                                  text: (providerProfile[
                                                  'latest_review_comment'] ==
                                              null ||
                                          providerProfile[
                                                  'latest_review_comment'] ==
                                              "")
                                      ? ""
                                      : providerProfile['latest_review_comment']
                                              .toString() ??
                                          "",
                                  fontSize: 9.sp,
                                  fontWeight: FontWeight.w500,
                                ),
                                SizedBox(height: 0.5.h),
                                GlobalText(
                                  text: (providerProfile[
                                                  'latest_review_date'] ==
                                              null ||
                                          providerProfile[
                                                  'latest_review_date'] ==
                                              "")
                                      ? ""
                                      : providerProfile['latest_review_date']
                                              .toString() ??
                                          '',
                                  fontSize: 8.sp,
                                  color: Colors.grey.shade600,
                                  fontWeight: FontWeight.w500,
                                )
                              ],
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        );
      },
    );
  }
}

class ActionButtons extends StatefulWidget {
  const ActionButtons({Key? key}) : super(key: key);

  @override
  State<ActionButtons> createState() => _ActionButtonsState();
}

class _ActionButtonsState extends State<ActionButtons> {
  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(4.w),
      decoration: const BoxDecoration(
        color: Colors.white,
      ),
      child: Consumer<HelperProfileProvider>(
        builder:
            (BuildContext context, HelperProfileProvider value, Widget? child) {
          return Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Row(
                children: [
                  if (!value.showChat) ...[
                    GlobalNormalButton(
                      width: 65.w,
                      text: value.isLoading ? 'Hiring...' : 'Hire Now',
                      onPressed: value.isLoading
                          ? () {}
                          : () async {
                              bool success = await value.HireNow();
                              if (success) {
                                setState(() {
                                  value.showChat = true;
                                });
                              }
                            },
                    ),
                    SizedBox(width: 2.w),
                    Expanded(
                      child: GestureDetector(
                        onTap: () {},
                        child: Container(
                          padding: EdgeInsets.symmetric(vertical: 1.8.h),
                          decoration: BoxDecoration(
                            color: Colors.green.shade100,
                            borderRadius: BorderRadius.circular(8),
                          ),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Icon(
                                Icons.call_end_sharp,
                                size: 4.w,
                                color: Colors.green.shade700,
                              ),
                              SizedBox(width: 1.w),
                              GlobalText(
                                text: 'Call',
                                color: Colors.green.shade700,
                                fontSize: 10.sp,
                              ),
                            ],
                          ),
                        ),
                      ),
                    ),
                  ] else ...[
                    // Show Call and Chat buttons in a row
                    Expanded(
                      child: GestureDetector(
                        onTap: () {},
                        child: Container(
                          padding: EdgeInsets.symmetric(vertical: 1.2.h),
                          decoration: BoxDecoration(
                            color: Colors.green.shade100,
                            borderRadius: BorderRadius.circular(8),
                          ),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Icon(
                                Icons.call_end_sharp,
                                size: 4.w,
                                color: Colors.green.shade700,
                              ),
                              SizedBox(width: 1.w),
                              GlobalText(
                                text: 'Call',
                                color: Colors.green.shade700,
                                fontSize: 10.sp,
                              ),
                            ],
                          ),
                        ),
                      ),
                    ),
                    SizedBox(width: 2.w),
                    Expanded(
                      child: GestureDetector(
                        onTap: () {
                          Twl.navigateToScreenAnimated(const ChatListScreen(),
                              context: context);
                          // Handle chat tap here
                        },
                        child: Container(
                          padding: EdgeInsets.symmetric(vertical: 1.2.h),
                          decoration: BoxDecoration(
                            color: Colors.white,
                            border: const GradientBoxBorder(
                                gradient: ThemeConstants.kAppGradient),
                            borderRadius: BorderRadius.circular(8),
                          ),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Icon(
                                Icons.chat_outlined,
                                size: 4.w,
                                color: Colors.deepPurple.shade400,
                              ),
                              SizedBox(width: 1.w),
                              GradientText(
                                text: "Chat",
                                fontSize: 10.sp,
                              )
                            ],
                          ),
                        ),
                      ),
                    ),
                  ],
                ],
              ),
            ],
          );
        },
      ),
    );
  }
}

// Make sure to include your GlobalText class if it's not already imported
