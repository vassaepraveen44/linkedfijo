import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_starter_kit/components/loaders/shimmer_loading.dart';
import 'package:flutter_starter_kit/constants/theme_constants.dart';
import 'package:flutter_starter_kit/providers/apiProvider.dart';
import 'package:flutter_starter_kit/providers/profile_provider.dart';
import 'package:get/get.dart';
import 'package:provider/provider.dart';
import 'package:sizer/sizer.dart';
import '../../components/text/text_widget.dart';
import '../../constants/image_constants.dart';
import '../../utils/helpers/twl.dart';
import '../AboutUsScreen/about_us_screen.dart';
import '../ContactUsScreen/contact_us_screen.dart';
import '../EditProfileScreen/edit_profile_screen.dart';
import '../FeedbackScreen/feed_back_screen.dart';
import '../LoginScreen/select_language.dart';
import '../PersonalInformationScreen/personal_information_screen.dart';
import '../PrivacyPolicyScreen/privacy_policy_screen.dart';

class UserProfilePage extends StatefulWidget {
  const UserProfilePage({Key? key}) : super(key: key);

  @override
  State<UserProfilePage> createState() => _UserProfilePageState();
}

class _UserProfilePageState extends State<UserProfilePage> {
  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) async {
    await context.read<ProfileProvider>().MyProfile();
      // await context.read<ProfileProvider>().ProfileSummary();
    });
  }

  @override
  Widget build(BuildContext context) {
    // ChangeNotifierProvider(
    //   create: (_) => ProfileProvider(),
    //   child: UserProfilePage(),
    // );

    return Scaffold(
      backgroundColor: Colors.white,
      body: Consumer<ProfileProvider>(
        builder: (BuildContext context, value, Widget? child) {
          if (value.isLoading) {
            return const Center(child: CircularProgressIndicator());
          }
          return Stack(
            children: [
              // Top Header with Background Image
              SizedBox(
                height: 37.h,
                width: double.infinity,
                child: Stack(
                  children: [
                    ClipRRect(
                      borderRadius: BorderRadius.only(
                        bottomLeft: Radius.circular(6.w),
                        bottomRight: Radius.circular(6.w),
                      ),
                      child: Image.asset(
                        ImageConstants
                            .backgroundimage, // Replace with your image constant
                        height: 35.h,
                        width: double.infinity,
                        fit: BoxFit.cover,
                      ),
                    ),
                    Padding(
                      padding:
                          EdgeInsets.symmetric(horizontal: 4.w, vertical: 5.h),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            children: [
                              SizedBox(width: 3.w),
                              GlobalText(
                                text: 'My profile',
                                color: Colors.white,
                                fontSize: 13.sp,
                                fontWeight: FontWeight.w500,
                              ),
                              const Spacer(),
                              GestureDetector(
                                onTap: () {
                                  Twl.navigateToScreenAnimated(
                                      EditProfileScreen(),
                                      context: context);
                                },
                                child: Container(
                                  padding: EdgeInsets.symmetric(
                                      horizontal: 3.w, vertical: 0.7.h),
                                  decoration: BoxDecoration(
                                    color: Colors.white.withOpacity(0.3),
                                    borderRadius: BorderRadius.circular(4.w),
                                  ),
                                  child: GlobalText(
                                    text: 'Edit',
                                    color: Colors.white,
                                    fontSize: 9.sp,
                                    fontWeight: FontWeight.w500,
                                  ),
                                ),
                              ),
                            ],
                          ),
                          SizedBox(height: 2.h),
                          Center(
                            child: Column(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                value.isLoading
                                    ? ShimmerLoading(
                                        height: Get.height * 0.1,
                                        width: Get.width * 0.2,
                                      )
                                    : value.profileImageUrl
                                            .toString()
                                            .isNotEmpty
                                        ? CachedNetworkImage(
                                            imageUrl: value.profileImageUrl
                                                .toString(),
                                            imageBuilder:
                                                (context, imageProvider) =>
                                                    CircleAvatar(
                                              radius: 30.sp,
                                              backgroundImage: imageProvider,
                                            ),
                                            placeholder: (context, url) =>
                                                SizedBox(
                                              width: 6.0.w,
                                              height: 6.0.h,
                                              child: Center(
                                                child:
                                                    CircularProgressIndicator(
                                                        strokeWidth: 2),
                                              ),
                                            ),
                                            errorWidget:
                                                (context, url, error) =>
                                                    const CircleAvatar(
                                              radius: 30,
                                              child: Icon(
                                                Icons.error,
                                                size: 30,
                                                color: Colors.red,
                                              ),
                                            ),
                                          )
                                        : Icon(
                                            Icons.person,
                                            size: 60,
                                            color: Colors.grey[300],
                                          ),
                                // value.isLoading
                                //     ? ShimmerLoading(
                                //         height: Get.height * 0.1,
                                //         width: Get.width * 0.2)
                                //     : Row(
                                //         mainAxisAlignment:
                                //             MainAxisAlignment.center,
                                //         // crossAxisAlignment: CrossAxisAlignment.start,
                                //         children: [
                                //             CircleAvatar(
                                //               radius: 30,
                                //               backgroundImage: Image.network(
                                //                 value.profileImageUrl
                                //                     .toString(),
                                //                 fit: BoxFit.cover,
                                //                 loadingBuilder: (context, child,
                                //                     loadingProgress) {
                                //                   if (loadingProgress == null)
                                //                     return child;
                                //                   return Center(
                                //                     child: SizedBox(
                                //                       child:
                                //                           CircularProgressIndicator(
                                //                         color: Colors.black,
                                //                         value: loadingProgress
                                //                                     .expectedTotalBytes !=
                                //                                 null
                                //                             ? loadingProgress
                                //                                     .cumulativeBytesLoaded /
                                //                                 loadingProgress
                                //                                     .expectedTotalBytes!
                                //                             : null,
                                //                         strokeWidth: 4.0,
                                //                       ),
                                //                     ),
                                //                   );
                                //                 },
                                //                 errorBuilder: (context, error,
                                //                     stackTrace) {
                                //                   return const Icon(
                                //                     Icons.error,
                                //                     size: 40,
                                //                     color: Colors.red,
                                //                   );
                                //                 },
                                //               ).image,
                                //             )
                                //           ]),
                                // Image.network(
                                //   value.profileImageUrl.toString(),
                                //   width: 10.h,
                                // ),
                                SizedBox(height: 1.h),
                                GlobalText(
                                  text: value.fullName.toString(),
                                  color: Colors.white,
                                  fontSize: 12.sp,
                                  fontWeight: FontWeight.bold,
                                ),
                                // Row(
                                //   mainAxisAlignment: MainAxisAlignment.center,
                                //   children: [
                                //     Image.asset(
                                //       ImageConstants.location2,
                                //       width: 3.w,
                                //     ),
                                //     SizedBox(width: 1.w),
                                //     // GlobalText(
                                //     //   text: 'Madhapur, Hyderabad'.tr,
                                //     //   color: ThemeConstants
                                //     //       .secondaryTextColorLight,
                                //     //   fontSize: 9.sp,
                                //     //   fontWeight: FontWeight.w500,
                                //     // ),
                                //   ],
                                // ),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),

              // Stats floating over header using Positioned
              Positioned(
                top: 31.h,
                left: 0,
                right: 0,
                child: Padding(
                  padding: EdgeInsets.symmetric(horizontal: 4.w),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      _buildStatBox(value.getSummaryList['applications_count'],
                          'Applications'),
                      _buildStatBox(value.getSummaryList['invitations_count'],
                          'Invitations'),
                      _buildStatBox(value.getSummaryList['quick_hires_count'],
                          'Quick Hires'),
                    ],
                  ),
                ),
              ),

              // Remaining Content
              Padding(
                padding: EdgeInsets.only(top: 40.h),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // Section Title
                    Padding(
                      padding: EdgeInsets.symmetric(horizontal: 4.w),
                      child: GlobalText(
                        text: 'Account',
                        fontSize: 12.sp,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    SizedBox(height: 1.h),

                    // Menu List
                    Expanded(
                      child: ListView(
                        padding: EdgeInsets.symmetric(horizontal: 4.w),
                        children: [
                          _buildMenuItem(context, 'Personal Information',
                              Icons.arrow_forward_ios, onTap: () {
                            Twl.navigateToScreenAnimated(
                                PersonalInformationScreen(),
                                context: context);
                          }),
                          _buildMenuItem(context, 'My Applications',
                              Icons.arrow_forward_ios),
                          _buildMenuItem(
                              context, 'Language', Icons.arrow_forward_ios,
                              onTap: () {
                            Twl.navigateToScreenAnimated(
                                const LanguageSelectionScreen(),
                                context: context);
                          }),
                          _buildMenuItem(onTap: () {
                            Twl.navigateToScreenAnimated(
                                const PrivacyPolicyScreen(),
                                context: context);
                          }, context, 'Privacy Policy',
                              Icons.arrow_forward_ios),
                          _buildMenuItem(onTap: () {
                            Twl.navigateToScreenAnimated(const FeedBackScreen(),
                                context: context);
                          }, context, 'Feeback', Icons.arrow_forward_ios),
                          _buildMenuItem(onTap: () {
                            Twl.navigateToScreenAnimated(ContactUsScreen(),
                                context: context);
                          }, context, 'Contact us', Icons.arrow_forward_ios),
                          _buildMenuItem(onTap: () {
                            Twl.navigateToScreenAnimated(AboutUsScreen(),
                                context: context);
                          }, context, 'About Us', Icons.arrow_forward_ios),
                          SizedBox(height: 2.h),
                          // Logout Button
                          GestureDetector(
                            onTap: () {
                              Twl.showConfirmationAlert(
                                cancelBtnText: "Cancel",
                                confirmBtnText: "Logout",
                                onConfirmBtnTap: () {
                                  context.read<apiProvider>().Logout(context);
                                },
                                onCancelBtnTap: () {
                                  Twl.navigateBack();
                                },
                              );
                              //  Twl.navigateToScreenAnimated(const LanguageSelectionScreen(),
                              //  context: context);
                            },
                            child: Container(
                              padding: EdgeInsets.symmetric(vertical: 1.5.h),
                              decoration: BoxDecoration(
                                color: Colors.pink[50],
                                borderRadius: BorderRadius.circular(3.w),
                              ),
                              child: Center(
                                child: GlobalText(
                                  text: 'Logout',
                                  color: Color(0xFFFF2323),
                                  fontSize: 10.sp,
                                  fontWeight: FontWeight.w500,
                                ),
                              ),
                            ),
                          ),
                          SizedBox(
                            height: 10.h,
                          )
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ],
          );
        },
      ),
    );
  }

  Widget _buildStatBox(String count, String label) {
    return Expanded(
      child: Container(
        margin: EdgeInsets.symmetric(horizontal: 1.w),
        padding: EdgeInsets.symmetric(vertical: 1.h),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(3.w),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.05),
              blurRadius: 4,
              offset: Offset(0, 2),
            ),
          ],
        ),
        child: Column(
          children: [
            GlobalText(
              text: count.toString(),
              fontSize: 11.sp,
              fontWeight: FontWeight.bold,
            ),
            SizedBox(height: 0.5.h),
            GlobalText(
              text: label,
              fontSize: 9.sp,
              fontWeight: FontWeight.w500,
              color: Colors.grey[600],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildMenuItem(BuildContext context, String title, IconData icon,
      {VoidCallback? onTap}) {
    return Container(
      margin: EdgeInsets.only(bottom: 0.5.h),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16.0),
        border: Border.all(
          color: Color(0xFFF1F1F1),
          width: 1,
        ),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.04),
            blurRadius: 6,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: ListTile(
        contentPadding: EdgeInsets.symmetric(horizontal: 3.w),
        title: GlobalText(
          text: title,
          fontSize: 10.sp,
          color: Colors.grey[800],
        ),
        trailing: Icon(
          icon,
          size: 4.w,
          color: Colors.grey[400],
        ),
        onTap: onTap,
      ),
    );
  }
}
