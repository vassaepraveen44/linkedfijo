import 'package:flutter/material.dart';
import 'package:flutter_starter_kit/components/loaders/shimmer_loading.dart';
import 'package:flutter_starter_kit/constants/theme_constants.dart';
import 'package:flutter_starter_kit/providers/apiProvider.dart';
import 'package:flutter_starter_kit/providers/hire_history_provider.dart';
import 'package:flutter_starter_kit/providers/home_job_listings_provider.dart';
import 'package:flutter_starter_kit/providers/profile_provider.dart';
import 'package:flutter_starter_kit/providers/service_list_provider.dart';
import 'package:flutter_starter_kit/screens/HireStaffSearchScreen/hire_staff_search_screen.dart';
import 'package:flutter_starter_kit/screens/QuickServiceSearchScreen/Providers/quick_service_filter_provider.dart';
import 'package:flutter_starter_kit/utils/helpers/twl.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'package:sizer/sizer.dart';
import '../../../components/forms/global_search_filed.dart';
import '../../../components/text/text_widget.dart';
import '../../../constants/image_constants.dart';
import '../../../providers/quick_services_categories_provider.dart';
import '../../FindJobSearchScreen/components/find_job_filter_Component.dart';
import '../../QuickServiceSearchScreen/components/filter_search_Component.dart';
import '../../QuickServiceSearchScreen/quick_services_search_screen.dart';
import '../../ServicesScreen/quick_services_list.dart';

class ProfileHeaderBar extends StatelessWidget {
  ProfileHeaderBar({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final TextEditingController searchFeildController = TextEditingController();
    return Stack(
      children: [
        // Background Image with curved corners
        ClipRRect(
          borderRadius: BorderRadius.only(
            bottomLeft: Radius.circular(4.h),
            bottomRight: Radius.circular(4.h),
          ),
          child: Image.asset(
            ImageConstants.backgroundimage2,
            height: 20.h,
            color: ThemeConstants.primary,
            width: double.infinity,
            fit: BoxFit.cover,
          ),
        ),

        // Overlay content
        Positioned.fill(
          child: Padding(
            padding: EdgeInsets.symmetric(horizontal: 4.w, vertical: 3.h),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Hello, John! + Location + Refresh
                ChangeNotifierProvider(
                  create: (BuildContext context) {
                    return ProfileProvider()
                      ..MyProfile()
                      ..getCurrentLocation();
                  },
                  child: Consumer<ProfileProvider>(
                    builder: (BuildContext context, ProfileProvider value,
                        Widget? child) {
                      if (value.isLoading) {
                        return SmallLoader();
                      }
                      if (value.fullName == null || value.fullName.isEmpty) {
                        return Center(
                          child: GlobalText(text: "profile not found"),
                        );
                      }
                      return Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              GlobalText(
                                text: value.fullName,
                                fontSize: 14.sp,
                                fontWeight: FontWeight.bold,
                                color: Colors.white,
                              ),
                              SizedBox(height: 0.5.h),
                              SizedBox(
                                width: 50.w,
                                child: GlobalText(
                                  maxLines: 1,
                                  overflow: TextOverflow.ellipsis,
                                  // Add null check for currentlocation
                                  text: value.currentlocation != null
                                      ? "${value.currentlocation['address'] ?? 'Location not available'},"
                                      : "Location not available",
                                  fontSize: 10.sp,
                                  color: Colors.white.withOpacity(0.9),
                                ),
                              ),
                            ],
                          ),
                          GestureDetector(
                            onTap: () {
                              Twl.navigateBack();
                            },
                            child: Container(
                                width: 18.w,
                                height: 4.h,
                                decoration: const BoxDecoration(
                                    shape: BoxShape.circle,
                                    color: Colors.white),
                                child: Image.asset(
                                  ImageConstants.undo,
                                  scale: 4,
                                )),
                          ),
                        ],
                      );
                    },
                  ),
                ),
                const Spacer(),
                // Search bar with filter
                // Search bar with filter
                // Search bar with filter icon - clean style like image
                TextFormField(
                  controller:
                      searchFeildController, // Replace with your actual controller
                  autofocus: false,
                  readOnly: true, // or true if needed
                  onTap: () {
                    // Optional search tap callback
                    Twl.navigateToScreenAnimated(const QuickServicesList(),
                        context: context);
                  },

                  onChanged: (value) {
                    // Handle changes
                  },
                  onFieldSubmitted: (value) {
                    // Handle submission
                  },
                  validator: (value) {
                    // Your validation logic
                    return null;
                  },
                  autovalidateMode: AutovalidateMode.onUserInteraction,
                  style: GoogleFonts.quicksand(
                    fontSize: 16.0,
                    color: Colors.black87,
                  ),
                  decoration: InputDecoration(
                    contentPadding: const EdgeInsets.symmetric(
                      horizontal: 16.0,
                      vertical: 12.0,
                    ),
                    hintText: 'Search Services..',
                    hintStyle: GoogleFonts.quicksand(
                      fontSize: 10.sp,
                      fontWeight: FontWeight.w600,
                      color: Colors.grey,
                    ),
                    filled: true,
                    fillColor: Colors.white,
                    prefixIcon: Icon(
                      Icons.search,
                      color: Colors.grey,
                    ),
                    enabledBorder: OutlineInputBorder(
                      borderSide: BorderSide(color: Color(0xFFE0E0E0)),
                      borderRadius: BorderRadius.circular(16.0),
                    ),
                    focusedBorder: OutlineInputBorder(
                      borderSide:
                          BorderSide(color: Color(0xFFE0E0E0), width: 1.5),
                      borderRadius: BorderRadius.circular(16.0),
                    ),
                    errorBorder: OutlineInputBorder(
                      borderSide: BorderSide(color: Colors.red),
                      borderRadius: BorderRadius.circular(16.0),
                    ),
                    focusedErrorBorder: OutlineInputBorder(
                      borderSide: BorderSide(color: Colors.red, width: 1.5),
                      borderRadius: BorderRadius.circular(16.0),
                    ),
                  ),
                )
              ],
            ),
          ),
        ),
      ],
    );
  }
}

// fliter app bar
class FilterCommonAppBar extends StatefulWidget {
  const FilterCommonAppBar({Key? key}) : super(key: key);

  @override
  State<FilterCommonAppBar> createState() => _FilterCommonAppBarState();
}

class _FilterCommonAppBarState extends State<FilterCommonAppBar> {
  bool wishList = false;
  @override
  Widget build(BuildContext context) {
    TextEditingController searchFeildController = TextEditingController();
    return Stack(
      children: [
        // Background Image with curved corners
        SizedBox(
          child: Image.asset(
            ImageConstants.backgroundimage3,
            color: ThemeConstants.primary,
          ),
        ),
        // Overlay content
        Positioned.fill(
          child: Padding(
            padding: EdgeInsets.symmetric(horizontal: 4.w, vertical: 2.5.h),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Expanded(
                      flex: 8,
                      child: TextFormField(
                        controller:
                            searchFeildController, // Replace with your actual controller
                        autofocus: false,
                        readOnly: false, // or true if needed
                        onTap: () {
                          // Optional search tap callback
                        },

                        onChanged: (value) {
                          // Handle changes
                        },
                        onFieldSubmitted: (value) {
                          // Handle submission
                        },
                        validator: (value) {
                          // Your validation logic
                          return null;
                        },
                        autovalidateMode: AutovalidateMode.onUserInteraction,
                        style: GoogleFonts.quicksand(
                          fontSize: 16.0,
                          color: Colors.black87,
                        ),
                        decoration: InputDecoration(
                          contentPadding: const EdgeInsets.symmetric(
                            horizontal: 16.0,
                            vertical: 12.0,
                          ),
                          hintText: 'Search Services..',
                          hintStyle: GoogleFonts.quicksand(
                            fontSize: 10.sp,
                            fontWeight: FontWeight.w600,
                            color: Colors.grey,
                          ),
                          filled: true,
                          fillColor: Colors.white,
                          prefixIcon: Icon(
                            Icons.search,
                            color: Colors.grey,
                          ),
                          suffixIcon: GestureDetector(
                            onTap: () async {
                              await context
                                  .read<FilterProvider>()
                                  .GetSkillsByServiceCategory();
                              showModalBottomSheet(
                                context: context,
                                isScrollControlled: true,
                                backgroundColor: Colors.transparent,
                                builder: (context) {
                                  return FilterQuickServiceComponent(
                                    onClose: () {
                                      Navigator.pop(context);
                                    },
                                  );
                                },
                              );
                            },
                            child: Padding(
                              padding: EdgeInsets.all(0.5.h),
                              child: Container(
                                decoration: BoxDecoration(
                                  color: Colors.deepPurple.shade50,
                                  borderRadius: BorderRadius.circular(5),
                                ),
                                child: Padding(
                                  padding: EdgeInsets.all(0.8.h),
                                  child: Image.asset(
                                    ImageConstants.filter,
                                    height: 1.8.h,
                                    width: 1.8.h,
                                  ),
                                ),
                              ),
                            ),
                          ),
                          enabledBorder: OutlineInputBorder(
                            borderSide: BorderSide(color: Color(0xFFE0E0E0)),
                            borderRadius: BorderRadius.circular(16.0),
                          ),
                          focusedBorder: OutlineInputBorder(
                            borderSide: BorderSide(
                                color: Color(0xFFE0E0E0), width: 1.5),
                            borderRadius: BorderRadius.circular(16.0),
                          ),
                          errorBorder: OutlineInputBorder(
                            borderSide: BorderSide(color: Colors.red),
                            borderRadius: BorderRadius.circular(16.0),
                          ),
                          focusedErrorBorder: OutlineInputBorder(
                            borderSide:
                                BorderSide(color: Colors.red, width: 1.5),
                            borderRadius: BorderRadius.circular(16.0),
                          ),
                        ),
                      ),
                    ),
                    Consumer<ServiceListProvider>(
                      builder: (BuildContext context, ServiceListProvider value,
                          Widget? child) {
                        return Expanded(
                          child: InkWell(
                            onTap: () {
                              value.ToggleFavoriteCategory();
                              print("wishlist  response>> ${value.iswishlist}");
                              setState(() => wishList = !wishList);
                            },
                            child: value.iswishlist
                                ? ShaderMask(
                                    shaderCallback: (Rect bounds) {
                                      return ThemeConstants.kAppGradient
                                          .createShader(bounds);
                                    },
                                    child: Icon(
                                      Icons.bookmark,
                                      size: 3.h,
                                      color: Colors.white,
                                    ),
                                  )
                                : Icon(
                                    Icons.bookmark_outline,
                                    color: ThemeConstants.whiteBackgroundCLR,
                                    size: 3.h,
                                  ),
                          ),
                        );
                      },
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }
}

class CommonAppBar extends StatefulWidget {
  const CommonAppBar({Key? key}) : super(key: key);

  @override
  State<CommonAppBar> createState() => _CommonAppBarState();
}

class _CommonAppBarState extends State<CommonAppBar> {
  @override
  Widget build(BuildContext context) {
    // TextEditingController searchFeildController = TextEditingController();
    return Stack(
      children: [
        // Background Image with curved corners
        SizedBox(
          child: Image.asset(
            ImageConstants.backgroundimage3,
          ),
        ),
        // Overlay content
        Positioned.fill(
          child: Padding(
            padding: EdgeInsets.symmetric(horizontal: 4.w, vertical: 2.5.h),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Consumer<QuickServicesCategoriesProvider>(
                  builder: (BuildContext context, value, Widget? child) {
                    return TextFormField(
                      controller: value
                          .searchFeildController, // Replace with your actual controller
                      autofocus: false,
                      readOnly: false, // or true if needed
                      onTap: () {
                        // Optional search tap callback
                      },

                      onChanged: (item) {
                        // Handle changes
                        if (item.isEmpty) {
                          value.setTitle(""); // Clear search
                        } else if (item.length >= 2) {
                          value.setTitle(
                              item); // Search when 2 or more characters
                        }
                      },
                      onFieldSubmitted: (value) {
                        // Handle submission
                      },
                      validator: (value) {
                        // Your validation logic
                        return null;
                      },
                      autovalidateMode: AutovalidateMode.onUserInteraction,
                      style: GoogleFonts.quicksand(
                        fontSize: 16.0,
                        color: Colors.black87,
                      ),
                      decoration: InputDecoration(
                        contentPadding: const EdgeInsets.symmetric(
                          horizontal: 16.0,
                          vertical: 12.0,
                        ),
                        hintText: 'Search Services..',
                        hintStyle: GoogleFonts.quicksand(
                          fontSize: 10.sp,
                          fontWeight: FontWeight.w600,
                          color: Colors.grey,
                        ),
                        filled: true,
                        fillColor: Colors.white,
                        prefixIcon: Icon(
                          Icons.search,
                          color: Colors.grey,
                        ),
                        enabledBorder: OutlineInputBorder(
                          borderSide: BorderSide(color: Color(0xFFE0E0E0)),
                          borderRadius: BorderRadius.circular(16.0),
                        ),
                        focusedBorder: OutlineInputBorder(
                          borderSide:
                              BorderSide(color: Color(0xFFE0E0E0), width: 1.5),
                          borderRadius: BorderRadius.circular(16.0),
                        ),
                        errorBorder: OutlineInputBorder(
                          borderSide: BorderSide(color: Colors.red),
                          borderRadius: BorderRadius.circular(16.0),
                        ),
                        focusedErrorBorder: OutlineInputBorder(
                          borderSide: BorderSide(color: Colors.red, width: 1.5),
                          borderRadius: BorderRadius.circular(16.0),
                        ),
                      ),
                    );
                  },
                )
              ],
            ),
          ),
        ),
      ],
    );
  }
}


class CommonJobCategoryAppBar extends StatefulWidget {
  const CommonJobCategoryAppBar({Key? key}) : super(key: key);

  @override
  State<CommonJobCategoryAppBar> createState() => _CommonJobCategoryAppBarState();
}

class _CommonJobCategoryAppBarState extends State<CommonJobCategoryAppBar> {
  @override
  Widget build(BuildContext context) {
    // TextEditingController searchFeildController = TextEditingController();
    return Stack(
      children: [
        // Background Image with curved corners
        SizedBox(
          child: Image.asset(
            ImageConstants.backgroundimage3,
          ),
        ),
        // Overlay content
        Positioned.fill(
          child: Padding(
            padding: EdgeInsets.symmetric(horizontal: 4.w, vertical: 2.5.h),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Consumer<QuickServicesCategoriesProvider>(
                  builder: (BuildContext context, value, Widget? child) {
                    return TextFormField(
                      controller: value
                          .searchFeildController, // Replace with your actual controller
                      autofocus: false,
                      readOnly: false, // or true if needed
                      onTap: () {
                        // Optional search tap callback
                      },

                      onChanged: (item) {
                        // Handle changes
                        // if (item.isEmpty) {
                        //   value.setTitle(""); // Clear search
                        // } else if (item.length >= 2) {
                        //   value.setTitle(
                        //       item); // Search when 2 or more characters
                        // }
                      },
                      onFieldSubmitted: (value) {
                        // Handle submission
                      },
                      validator: (value) {
                        // Your validation logic
                        return null;
                      },
                      autovalidateMode: AutovalidateMode.onUserInteraction,
                      style: GoogleFonts.quicksand(
                        fontSize: 16.0,
                        color: Colors.black87,
                      ),
                      decoration: InputDecoration(
                        contentPadding: const EdgeInsets.symmetric(
                          horizontal: 16.0,
                          vertical: 12.0,
                        ),
                        hintText: 'Search Jobs here..',
                        hintStyle: GoogleFonts.quicksand(
                          fontSize: 10.sp,
                          fontWeight: FontWeight.w600,
                          color: Colors.grey,
                        ),
                        filled: true,
                        fillColor: Colors.white,
                        prefixIcon: Icon(
                          Icons.search,
                          color: Colors.grey,
                        ),
                        enabledBorder: OutlineInputBorder(
                          borderSide: BorderSide(color: Color(0xFFE0E0E0)),
                          borderRadius: BorderRadius.circular(16.0),
                        ),
                        focusedBorder: OutlineInputBorder(
                          borderSide:
                              BorderSide(color: Color(0xFFE0E0E0), width: 1.5),
                          borderRadius: BorderRadius.circular(16.0),
                        ),
                        errorBorder: OutlineInputBorder(
                          borderSide: BorderSide(color: Colors.red),
                          borderRadius: BorderRadius.circular(16.0),
                        ),
                        focusedErrorBorder: OutlineInputBorder(
                          borderSide: BorderSide(color: Colors.red, width: 1.5),
                          borderRadius: BorderRadius.circular(16.0),
                        ),
                      ),
                    );
                  },
                )
              ],
            ),
          ),
        ),
      ],
    );
  }
}



class ProfileDetailsCard extends StatefulWidget {
  final String profileName, loactionDetails;
  final VoidCallback searchTap, notificationTap, filterTap;
  // final void Function(String) onChanged;
  const ProfileDetailsCard({
    Key? key,
    required this.profileName,
    required this.loactionDetails,
    required this.searchTap,
    required this.notificationTap,
    required this.filterTap,
    // required this.onChanged
  }) : super(key: key);

  @override
  State<ProfileDetailsCard> createState() => _ProfileDetailsCardState();
}

class _ProfileDetailsCardState extends State<ProfileDetailsCard> {
  @override
  initState() {
    super.initState();
    // Initialize any necessary data or state here
    Future.delayed(Duration.zero, () {
      final provider =
          Provider.of<HomeJobListingsProvider>(context, listen: false);
      provider.searchFeildController.clear();
      provider.setTitle("");
    });
  }

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        // Background Image with curved corners
        Image.asset(
          ImageConstants.backgroundimage2,
          height: 23.h,
          width: double.infinity,
          fit: BoxFit.cover,
        ),

        // Overlay content
        Positioned.fill(
          child: Padding(
            padding: EdgeInsets.symmetric(horizontal: 4.w, vertical: 3.h),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Hello, John! + Location + Refresh
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        GlobalText(
                          text: widget.profileName,
                          fontSize: 14.sp,
                          fontWeight: FontWeight.bold,
                          color: Colors.white,
                        ),
                        SizedBox(height: 0.5.h),
                        SizedBox(
                          width: 65.w,
                          child: GlobalText(
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                              text: widget.loactionDetails,
                              fontSize: 9.sp,
                              color: Colors.white),
                        ),
                      ],
                    ),
                    Padding(
                      padding: const EdgeInsets.only(right: 10),
                      child: InkWell(
                        onTap: widget.notificationTap,
                        child: Image.asset(
                          "assets/icons/notification_unselected.png",
                          scale: 3,
                          color: Colors.white,
                        ),
                      ),
                    ),
                  ],
                ),
                const Spacer(),
                // Search bar with filter
                // Search bar with filter
                // Search bar with filter icon - clean style like image
                Consumer<HomeJobListingsProvider>(
                  builder: (BuildContext context, value, Widget? child) {
                    return JobSearchField(
                      controller: value.searchFeildController,
                      isReadOnly: false,
                      searchTap: widget.searchTap,
                      filterTap: widget.filterTap,
                      onChanged: (item) {
                        if (item.isEmpty) {
                          value.setTitle(""); // Clear search
                        } else if (item.length >= 2) {
                          value.setTitle(
                              item); // Search when 2 or more characters
                        }
                      },
                    );
                  },
                ),
                const SizedBox(
                  height: 20,
                )
              ],
            ),
          ),
        ),
      ],
    );
  }
}

// categories app bar
// class CategoriesAppBar extends StatelessWidget {
//   const CategoriesAppBar({Key? key}) : super(key: key);

//   @override
//   Widget build(BuildContext context) {
//     return Stack(
//       children: [
//         // Background Image with curved corners
//         SizedBox(
//           child: Image.asset(
//             ImageConstants.backgroundimage3,
//           ),
//         ),
//         // Overlay content
//         Positioned.fill(
//           child: Padding(
//             padding: EdgeInsets.symmetric(horizontal: 4.w, vertical: 2.h),
//             child: Column(
//               crossAxisAlignment: CrossAxisAlignment.start,
//               children: [
//                TextField(
//       onTap: (){},
//       readOnly:  false,
//       controller: controller,
//       autofocus: autoFocus,
//       onChanged: onChanged,
//       onSubmitted: onSubmitted,
//       style: GoogleFonts.quicksand(
//         fontSize: 16.0,
//         color: Colors.black87,
//       ),
//       decoration: InputDecoration(
//         contentPadding: const EdgeInsets.symmetric(
//           horizontal: 16.0,
//           vertical: 12.0,
//         ),
//         hintText: "Search Services",
//         hintStyle: GoogleFonts.quicksand(
//           fontSize: 10.sp,
//           fontWeight: FontWeight.w600,
//           color: Colors.grey,
//         ),
//         suffixIcon: InkWell(
//           onTap: (){

//           },
//           child: Padding(
//             padding: EdgeInsets.all(0.5.h),
//             child: Container(
//               decoration: BoxDecoration(
//                 color: Colors.deepPurple.shade50,
//                 borderRadius: BorderRadius.circular(6 - 5),
//               ),
//               child: Padding(
//                 padding: EdgeInsets.all(0.8.h),
//                 child: Image.asset(
//                   ImageConstants.filter,
//                   height: 1.8.h,
//                   width: 1.8.h,
//                 ),
//               ),
//             ),
//           ),
//         ),
//         filled: true,
//         fillColor: ThemeConstants.whiteBackgroundCLR,
//         prefixIcon: Icon(
//           Icons.search,
//           color: ThemeConstants.greytext,
//         ),
//         enabledBorder: OutlineInputBorder(
//           borderSide: BorderSide(color: ThemeConstants.bordercolor),
//           borderRadius: BorderRadius.circular(6),
//         ),
//         focusedBorder: OutlineInputBorder(
//           borderSide: BorderSide(color: ThemeConstants.bordercolor, width: 1.5),
//           borderRadius: BorderRadius.circular(6),
//         ),
//       ),
//     );
//               ],
//             ),
//           ),
//         ),
//       ],
//     );
//   }
// }
