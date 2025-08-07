import 'dart:io';

import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_starter_kit/providers/profile_provider.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:gradient_borders/gradient_borders.dart';
import 'package:intl/intl.dart';
import 'package:provider/provider.dart';
import 'package:shimmer/shimmer.dart';
import 'package:sizer/sizer.dart';

import '../../../components/buttons/global_button.dart';
import '../../../components/text/gradient_text_widget.dart';
import '../../../components/text/text_widget.dart';
import '../../../constants/theme_constants.dart';
import '../../../providers/apiProvider.dart';
import '../../../providers/location_Map_provider.dart';
import '../../../providers/user_details_provider.dart';
import '../../../utils/helpers/twl.dart';
import '../../CreateProfileScreen/components/location_map_screen.dart';
import 'profile_shimmer.dart';

class EditProfileScreenBody extends StatefulWidget {
  const EditProfileScreenBody({Key? key}) : super(key: key);
  State<EditProfileScreenBody> createState() => _EditProfileScreenBodyState();
}

class _EditProfileScreenBodyState extends State<EditProfileScreenBody> {
  final profileProvider =
      Provider.of<ProfileProvider>(Get.context!, listen: false);
  @override
  initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) async {
      final profileProvider = context.read<ProfileProvider>();
      await profileProvider.MyProfile();

      setState(() {
        namecontoller.text = profileProvider.fullName;
        agecontroller.text =
            calculateAge(profileProvider.dateOfBirth).toString();
        profileProvider.emailcontroller.text = profileProvider.getemail;
        locationcontroller.text = profileProvider.location;
        selectedGender = profileProvider.gender; // Set the initial gender
        context.read<ProfileProvider>().setGenderFun =
            profileProvider.gender; // Update provider state
      });
    });
  }
  // Initialize the

  String selectedGender = '';
  TextEditingController namecontoller = TextEditingController();
  TextEditingController agecontroller = TextEditingController();
  TextEditingController locationcontroller = TextEditingController();

  // Make sure this is defined

  DateTime? agepicked; // declared at the top

  Future<void> _pickDateOfBirth() async {
    final now = DateTime.now();
    final picked = await showDatePicker(
      context: context,
      initialDate: now, // ← open on today
      firstDate: DateTime(1900),
      lastDate: now, // ← can’t pick future
      initialDatePickerMode:
          DatePickerMode.day, // ← show calendar grid, not year selector first
      helpText: 'Select your birth date', // optional: custom header label
      builder: (ctx, child) {
        return Theme(
          data: Theme.of(ctx).copyWith(
            dialogBackgroundColor: Colors.white,
            colorScheme: const ColorScheme.light(
              primary: ThemeConstants.primary, // header background
              onPrimary: Colors.white, // header text color
              onSurface: Colors.black, // body text color
            ),
          ),
          child: child!,
        );
      },
    );
    if (picked != null) {
      final age = calculateAge(picked.toString());
      agecontroller.text = '$age';
    }
    agepicked = picked;
  }

  int calculateAge(String dobString) {
    final dob = DateTime.parse(dobString);
    final today = DateTime.now();
    int age = today.year - dob.year;
    if (today.month < dob.month ||
        (today.month == dob.month && today.day < dob.day)) {
      age--;
    }
    return age;
  }

  @override
  void dispose() {
    agecontroller.dispose();
    super.dispose();
  }

  // Add validation methods
  bool validateInputs() {
    if (namecontoller.text.isEmpty) {
      Twl.showErrorSnackbar('Please enter your name');
      return false;
    }

    if (agecontroller.text.isEmpty) {
      Twl.showErrorSnackbar('Please enter your age');
      return false;
    }

    if (profileProvider.emailcontroller.text.isEmpty) {
      Twl.showErrorSnackbar('Please enter your email');
      return false;
    }

    // Validate age is a number and within reasonable range
    try {
      int age = int.parse(agecontroller.text);
      if (age < 13 || age > 120) {
        Twl.showErrorSnackbar('Please enter a valid age between 13 and 120');
        return false;
      }
    } catch (e) {
      Twl.showErrorSnackbar('Please enter a valid age');
      return false;
    }

    if (selectedGender.isEmpty) {
      Twl.showErrorSnackbar('Please select your gender');
      return false;
    }

    if (locationcontroller.text.isEmpty) {
      Twl.showErrorSnackbar(
          'Please enter your location or use current location');
      return false;
    }

    return true;
  }

  @override
  Widget build(BuildContext context) {
    final loactionProvider = Provider.of<LocationMapProvider>(context);

    return GestureDetector(
      onTap: () {
        FocusScope.of(context).unfocus();
      },
      child: Scaffold(
        appBar: AppBar(
          automaticallyImplyLeading: true,
          backgroundColor: Colors.transparent,
          elevation: 0,
          centerTitle: true,
          systemOverlayStyle: ThemeConstants.kTransparentStatusBar,
          title: GlobalText(
            text: 'Edit Profile',
            fontSize: 12.sp,
            color: ThemeConstants.blackColor,
            fontWeight: FontWeight.w600,
          ),
        ),
        body: Consumer<ProfileProvider>(
          builder:
              (BuildContext context, ProfileProvider value, Widget? child) {
            return value.isLoading
                ? Padding(
                    padding: EdgeInsets.symmetric(horizontal: 5.w),
                    child: const ProfileShimmer())
                : SingleChildScrollView(
                    child: Padding(
                      padding: EdgeInsets.symmetric(
                        horizontal: 5.w,
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.center,
                        children: [
                          SizedBox(height: 2.h),

                          //image part
                          value.profileImageUrl.isNotEmpty
                              ? CachedNetworkImage(
                                  imageUrl: value.profileImageUrl.toString(),
                                  imageBuilder: (context, imageProvider) =>
                                      CircleAvatar(
                                    radius: 35.sp,
                                    backgroundImage: imageProvider,
                                  ),
                                  placeholder: (context, url) => SizedBox(
                                    width: 6.0.w,
                                    height: 6.0.h,
                                    child: const Center(
                                      child: CircularProgressIndicator(
                                          strokeWidth: 2),
                                    ),
                                  ),
                                  errorWidget: (context, url, error) =>
                                      const CircleAvatar(
                                    radius: 30,
                                    child: Icon(
                                      Icons.error,
                                      size: 30,
                                      color: Colors.red,
                                    ),
                                  ),
                                )
                              : Center(
                                  child: GestureDetector(
                                    onTap: () async {
                                      // context
                                      //     .read<UserDetailsProvider>()
                                      //     .showImagePickerBottomSheet(context);
                                    },
                                    child: Container(
                                      width: 25.w,
                                      height: 25.w,
                                      decoration: BoxDecoration(
                                        color: Colors.grey[300],
                                        shape: BoxShape.circle,
                                      ),
                                      child: Consumer<UserDetailsProvider>(
                                        builder: (context, provider, child) {
                                          return provider.imagePath != null
                                              ? ClipOval(
                                                  child: Image.file(
                                                    File(provider.imagePath!),
                                                    width: 25.w,
                                                    height: 25.w,
                                                    fit: BoxFit.cover,
                                                  ),
                                                )
                                              : Icon(
                                                  Icons.camera_alt,
                                                  size: 10.w,
                                                  color: Colors.grey[600],
                                                );
                                        },
                                      ),
                                    ),
                                  ),
                                ),
                          SizedBox(height: 2.h),
                          GestureDetector(
                            onTap: () async {
                              context
                                  .read<UserDetailsProvider>()
                                  .showImagePickerBottomSheet(context);
                            },
                            child: Container(
                              height: 4.h,
                              width: 25.w,
                              decoration: BoxDecoration(
                                border: Border.all(color: Colors.black),
                                borderRadius: BorderRadius.circular(2.w),
                              ),
                              child: Center(
                                child: GlobalText(
                                  text: 'Upload',
                                  fontSize: 10.sp,
                                  fontWeight: FontWeight.w500,
                                  color: Colors.black,
                                ),
                              ),
                            ),
                          ),
                          SizedBox(height: 3.h),
                          Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Container(
                                height: 6.h,
                                decoration: BoxDecoration(
                                    border:
                                        Border.all(color: Colors.grey[300]!),
                                    borderRadius: BorderRadius.circular(2.w)),
                                child: Center(
                                  child: TextFormField(
                                    controller: namecontoller,
                                    decoration: InputDecoration(
                                      hintText: 'Please Enter Your Name',
                                      hintStyle: GoogleFonts.quicksand(
                                          fontSize: 10.sp),
                                      contentPadding:
                                          EdgeInsets.symmetric(horizontal: 4.w),
                                      border: InputBorder.none,
                                    ),
                                  ),
                                ),
                              ),
                            ],
                          ),

                          SizedBox(
                            height: 2.h,
                          ),
                          Container(
                            height: 6.h,
                            decoration: BoxDecoration(
                                border: Border.all(color: Colors.grey[300]!),
                                borderRadius: BorderRadius.circular(2.w)),
                            child: Center(
                              child: TextFormField(
                                controller: value.emailcontroller,
                                decoration: InputDecoration(
                                  hintText: 'Please Enter Your Email',
                                  hintStyle:
                                      GoogleFonts.quicksand(fontSize: 10.sp),
                                  contentPadding:
                                      EdgeInsets.symmetric(horizontal: 4.w),
                                  border: InputBorder.none,
                                ),
                                onChanged: (item) {
                                  value.emailFun = item.toString();
                                },
                              ),
                            ),
                          ),
                          SizedBox(height: 2.h),
                          Container(
                            height: 6.h,
                            decoration: BoxDecoration(
                              border: Border.all(color: Colors.grey[300]!),
                              borderRadius: BorderRadius.circular(2.w),
                            ),
                            child: Center(
                              child: TextFormField(
                                readOnly: true,
                                controller: agecontroller,
                                keyboardType: TextInputType.number,
                                decoration: InputDecoration(
                                  hintText: 'Please Enter Your Age',
                                  hintStyle:
                                      GoogleFonts.quicksand(fontSize: 10.sp),
                                  contentPadding:
                                      EdgeInsets.symmetric(horizontal: 4.w),
                                  border: InputBorder.none,
                                ),
                                onTap: _pickDateOfBirth,
                                onEditingComplete: () {
                                  setState(() {});
                                },
                              ),
                            ),
                          ),
                          SizedBox(height: 2.h),
                          Consumer<ProfileProvider>(
                            builder: (context, provider, child) {
                              return Row(
                                children: [
                                  _buildGenderOption(
                                      'Male', Icons.male, provider.gender),
                                  SizedBox(width: 2.w),
                                  _buildGenderOption(
                                      'Female', Icons.female, provider.gender),
                                  SizedBox(width: 2.w),
                                  _buildGenderOption('Others',
                                      Icons.transgender, provider.gender),
                                ],
                              );
                            },
                          ),

                          // Update the _buildGenderOption method

                          SizedBox(height: 2.h),

                          _buildCurrentMapTextField(
                            initialValue:
                                '${loactionProvider.city}, ${loactionProvider.area}',
                            controller: locationcontroller,
                            hintText: 'Enter City, Area',
                            onChanged: (val) {
                              // Optional: Split by comma if you want to extract city and area
                              final parts = val.split(',');
                              loactionProvider.cityFun =
                                  parts.isNotEmpty ? parts[0].trim() : '';
                              loactionProvider.areaFun =
                                  parts.length > 1 ? parts[1].trim() : '';
                            },
                            onTap: () async {
                              final result = await Navigator.push(
                                context,
                                MaterialPageRoute(
                                  builder: (_) => LocationMapScreen(),
                                ),
                              );

                              if (result != null &&
                                  result is Map<String, dynamic>) {
                                final city = result['city'] ?? '';
                                final area = result['area'] ?? '';
                                final latitude = result['latitude'];
                                final longitude = result['longitude'];

                                setState(() {
                                  locationcontroller.text = '$city, $area';
                                  loactionProvider.cityFun = city;
                                  loactionProvider.areaFun = area;

                                  // Update apiProvider with latitude and longitude
                                  if (latitude != null && longitude != null) {
                                    context.read<apiProvider>().latitude =
                                        latitude.toString();
                                    context.read<apiProvider>().longitude =
                                        longitude.toString();
                                  }
                                });
                              }
                            },
                          ),
                          SizedBox(
                            height: 3.h,
                          ),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              SizedBox(width: 1.w),
                              GestureDetector(
                                onTap: () async {
                                  // Show loading dialog
                                  final result = await Navigator.push(
                                    context,
                                    MaterialPageRoute(
                                      builder: (_) => LocationMapScreen(),
                                    ),
                                  );

                                  if (result != null &&
                                      result is Map<String, dynamic>) {
                                    final city = result['city'] ?? '';
                                    final area = result['area'] ?? '';
                                    final latitude = result['latitude'];
                                    final longitude = result['longitude'];

                                    setState(() {
                                      locationcontroller.text = '$city, $area';
                                      loactionProvider.cityFun = city;
                                      loactionProvider.areaFun = area;

                                      // Update apiProvider with latitude and longitude
                                      if (latitude != null &&
                                          longitude != null) {
                                        context.read<apiProvider>().latitude =
                                            latitude.toString();
                                        context.read<apiProvider>().longitude =
                                            longitude.toString();
                                      }
                                    });
                                  }
                                },
                                child: Row(
                                  children: [
                                    Icon(
                                      Icons.my_location,
                                      size: 4.w,
                                      color: Colors.deepPurpleAccent,
                                    ),
                                    SizedBox(width: 1.w),
                                    GradientText(
                                      isUnderlined: true,
                                      text: 'Use Location',
                                      fontSize: 10.sp,
                                      fontWeight: FontWeight.bold,
                                    ),
                                  ],
                                ),
                              ),
                            ],
                          ),

                          // Container(
                          //   height: 6.h,
                          //   decoration: BoxDecoration(
                          //     border: Border.all(color: Colors.grey[300]!),
                          //     borderRadius: BorderRadius.circular(2.w),
                          //   ),
                          //   child: Center(
                          //     child: TextFormField(
                          //       readOnly: true,
                          //       controller: locationcontroller,
                          //       decoration: InputDecoration(
                          //         hintText: 'Enter Your Location',
                          //         hintStyle:
                          //             GoogleFonts.quicksand(fontSize: 10.sp),
                          //         contentPadding:
                          //             EdgeInsets.symmetric(horizontal: 4.w),
                          //         border: InputBorder.none,
                          //       ),
                          //     ),
                          //   ),
                          // ),
                          // SizedBox(height: 3.h),
                          // GlobalText(
                          //   text: 'OR',
                          //   fontSize: 10.sp,
                          //   color: Colors.grey,
                          // ),
                          // SizedBox(height: 2.h),
                          // Row(
                          //   mainAxisAlignment: MainAxisAlignment.center,
                          //   children: [
                          //     SizedBox(width: 1.w),
                          //     InkWell(
                          //       onTap: () async {
                          //         // Show loading dialog
                          //         showDialog(
                          //           context: context,
                          //           barrierDismissible: false,
                          //           builder: (BuildContext context) {
                          //             return Center(
                          //               child: Container(
                          //                 padding: EdgeInsets.all(4.w),
                          //                 decoration: BoxDecoration(
                          //                   color: Colors.white,
                          //                   borderRadius:
                          //                       BorderRadius.circular(2.w),
                          //                 ),
                          //                 child: Column(
                          //                   mainAxisSize: MainAxisSize.min,
                          //                   children: [
                          //                     const CircularProgressIndicator(
                          //                       valueColor:
                          //                           AlwaysStoppedAnimation<
                          //                               Color>(
                          //                         ThemeConstants.primary,
                          //                       ),
                          //                     ),
                          //                     SizedBox(height: 2.h),
                          //                     GlobalText(
                          //                       text:
                          //                           'Getting your location...',
                          //                       fontSize: 10.sp,
                          //                       color: Colors.black54,
                          //                     ),
                          //                   ],
                          //                 ),
                          //               ),
                          //             );
                          //           },
                          //         );

                          //         // Get location
                          //         final locationData =
                          //             await Twl.getCurrentLocation();

                          //         // Hide loading dialog
                          //         Navigator.pop(context);

                          //         if (locationData.isNotEmpty &&
                          //             locationData['address'] != null) {
                          //           setState(() {
                          //             locationcontroller.text =
                          //                 locationData['address'];
                          //             context.read<apiProvider>().latitude =
                          //                 locationData['latitude'].toString();
                          //             context.read<apiProvider>().longitude =
                          //                 locationData['longitude'].toString();
                          //           });
                          //         }
                          //       },
                          //       child: Row(
                          //         children: [
                          //           Icon(
                          //             Icons.my_location,
                          //             size: 4.w,
                          //             color: Colors.deepPurpleAccent,
                          //           ),
                          //           SizedBox(width: 1.w),
                          //           GradientText(
                          //             isUnderlined: true,
                          //             text: 'Use Current Location',
                          //             fontSize: 10.sp,
                          //             fontWeight: FontWeight.bold,
                          //           ),
                          //         ],
                          //       ),
                          //     ),
                          //   ],
                          // ),
                          SizedBox(height: 12.h),
                          GlobalAnimateButton(
                              text: 'Next',
                              width: 100.w,
                              height: 6.h,
                              fontSize: 12.sp,
                              onPressed:
                                  (startloading, stoploading, btnstate) async {
                                if (!validateInputs()) return;

                                if (agepicked == null) {
                                  Twl.showErrorSnackbar(
                                      'Please select your date of birth.');
                                  return;
                                }

                                startloading();
                                try {
                                  // Listen for image path changes
                                  final provider =
                                      context.read<UserDetailsProvider>();
                                  if (provider.imagePath != null) {
                                    // Upload to Firebase and get URL
                                    final imageUrl =
                                        await Twl.uploadImageToFirebase(
                                      File(provider.imagePath!),
                                      customPath:
                                          'profile_images/${DateTime.now().millisecondsSinceEpoch}.jpg',
                                      context:
                                          context, // Pass context for loading dialog
                                    );
                                    if (imageUrl != null) {
                                      // Set the URL in apiProvider
                                      context
                                          .read<apiProvider>()
                                          .profileImageUrl = imageUrl;
                                    }
                                  } // 2) format the picked date as yyyy-MM-dd

                                  final formattedDate = DateFormat('yyyy-MM-dd')
                                      .format(agepicked!);
                                  context.read<apiProvider>().dateOfBirthFun =
                                      formattedDate;
                                  print('Selected date: $formattedDate');

                                  context.read<apiProvider>().fullName =
                                      namecontoller.text;
                                  context.read<apiProvider>().gender =
                                      selectedGender;

                                  await context
                                      .read<apiProvider>()
                                      .UpdateProfile(context);
                                } catch (e) {
                                  print("Errrr----- $e");
                                  Twl.showErrorSnackbar(
                                      'Error updating profile: $e');
                                } finally {
                                  stoploading();
                                }
                              }),
                          // GlobalAnimateButton(
                          //   text: 'Next',
                          //   width: 100.w,
                          //   height: 6.h,
                          //   fontSize: 12.sp,
                          //   onPressed:
                          //       (startloading, stoploading, btnstate) async {
                          //     if (!validateInputs()) {
                          //       return;
                          //     }
                          //     startloading();
                          //     try {
                          //       // Listen for image path changes
                          //       // final provider = context.read<UserDetailsProvider>();
                          //       // if (provider.imagePath != null) {
                          //       //   // Upload to Firebase and get URL
                          //       //   final imageUrl = await Twl.uploadImageToFirebase(
                          //       //     File(provider.imagePath!),
                          //       //     customPath:
                          //       //         'profile_images/${DateTime.now().millisecondsSinceEpoch}.jpg',
                          //       //     context: context, // Pass context for loading dialog
                          //       //   );
                          //       //   if (imageUrl != null) {
                          //       //     // Set the URL in apiProvider
                          //       //     context.read<apiProvider>().profileImageUrl = imageUrl;
                          //       //   }
                          //       // }  // 2) format the picked date as yyyy-MM-dd
                          //       final formattedDate =
                          //           DateFormat('yyyy-MM-dd').format(agepicked!);
                          //       context.read<apiProvider>().dateOfBirthFun =
                          //           formattedDate.toString();
                          //       print('Selected date: $formattedDate');
                          //       context.read<apiProvider>().fullName =
                          //           namecontoller.text;
                          //       context.read<apiProvider>().gender =
                          //           selectedGender;
                          //       await context
                          //           .read<apiProvider>()
                          //           .UpdateProfile(context);
                          //     } catch (e) {
                          //       Twl.showErrorSnackbar(
                          //           'Error updating profile: $e');
                          //     } finally {
                          //       stoploading();
                          //     }
                          //   },
                          // ),
                        ],
                      ),
                    ),
                  );
          },
        ),
      ),
    );
  }

  Widget _buildCurrentMapTextField({
    required String initialValue,
    required TextEditingController controller,
    required String hintText,
    required Function(String) onChanged,
    required VoidCallback onTap,
  }) {
    return GestureDetector(
        onTap: onTap,
        child: AbsorbPointer(
          // prevents the default keyboard
          child: TextFormField(
            controller: controller,
            decoration: InputDecoration(
                hintText: hintText,
                hintStyle: TextStyle(
                  color: Colors.grey.shade400,
                  fontSize: 10.sp,
                ),
                enabledBorder: OutlineInputBorder(
                  borderSide: BorderSide(color: Colors.grey.shade200),
                  borderRadius: BorderRadius.circular(8),
                )),
            onChanged: onChanged,
          ),
        ));
  }

  Widget _buildGenderOption(
      String gender, IconData icon, String currentGender) {
    final isSelected = currentGender.toLowerCase() ==
        gender.toLowerCase(); // Case insensitive comparison
    return Expanded(
      child: GestureDetector(
        onTap: () {
          setState(() {
            context.read<ProfileProvider>().setGenderFun = gender;
            selectedGender = gender;
            context.read<apiProvider>().gender = gender; // Update apiProvider
          });
        },
        child: Container(
          // Added animation for smooth transition

          height: 5.h,
          decoration: BoxDecoration(
            border: isSelected
                ? const GradientBoxBorder(
                    gradient: ThemeConstants.kAppGradient,
                    width: 1.5,
                  )
                : Border.all(
                    color: Colors.grey[300]!,
                    width: 1,
                  ),
            borderRadius: BorderRadius.circular(2.w),
            color: Colors.white,
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(
                icon,
                size: 4.w,
                color: isSelected ? ThemeConstants.primary : Colors.black54,
              ),
              SizedBox(width: 1.w),
              GlobalText(
                text: gender,
                fontSize: 10.sp,
                color: isSelected ? ThemeConstants.primary : Colors.black54,
                fontWeight: isSelected ? FontWeight.w600 : FontWeight.normal,
              ),
            ],
          ),
        ),
      ),
    );
  }
}

// Replace the name TextFormField


