import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_starter_kit/components/buttons/global_button2.dart';
import 'package:get/get.dart';
import 'package:gradient_borders/gradient_borders.dart';
import 'package:provider/provider.dart';
import 'package:sizer/sizer.dart';

import '../../../components/loaders/shimmer_loading.dart';
import '../../../components/text/text_widget.dart';
import '../../../constants/theme_constants.dart';
import '../../../providers/all_skill_provider.dart';
import '../../../providers/dashboard_active_provider.dart';
import '../../../providers/dashboard_active_provider.dart';
import '../../../providers/profile_provider.dart';
import '../../../providers/quick_services_categories_provider.dart';
import '../../../providers/register_quick_service_provider.dart';
import '../../EmployerDetailsScreen/components/employer_custom_feilds.dart';
import '../../WorkExperienceScreen/components/common_textform_feild.dart';
import 'edit_map_location_screen.dart';

class EditQuickServiceDetailsScreenBody extends StatefulWidget {
  final String selectedService;
  final bool isDropdownOpen;
  final Function(String) onServiceSelected;
  final VoidCallback onDropdownTap;
  final VoidCallback onBackPressed;
  final VoidCallback onNextPressed;
  final List<String> selectedSkills;
  final List<String> optionalSkills;
  final Function(String) onSkillSelected;
  final Function(String) onOptionalSkillSelected;
  final Function(String) onAddOtherSkill;
  final Future<void> Function() onSubmit;
  const EditQuickServiceDetailsScreenBody(
      {super.key,
      required this.isDropdownOpen,
      required this.selectedService,
      required this.onServiceSelected,
      required this.onDropdownTap,
      required this.onBackPressed,
      required this.onNextPressed,
      required this.selectedSkills,
      required this.optionalSkills,
      required this.onSkillSelected,
      required this.onOptionalSkillSelected,
      required this.onAddOtherSkill,
      required this.onSubmit});

  @override
  State<EditQuickServiceDetailsScreenBody> createState() =>
      _EditQuickServiceDetailsScreenBodyState();
}

class _EditQuickServiceDetailsScreenBodyState
    extends State<EditQuickServiceDetailsScreenBody> {
  TimeOfDay? _startTime;
  TimeOfDay? _endTime;

  List<dynamic> _selectedLanguages = [];
  List<dynamic> _selectedDays = [];
  List<dynamic> _yourSkills = [];

  // Available languages
  final List<String> _availableLanguages = [
    'English',
    'Hindi',
    'Tamil',
    'Telugu',
    'Kannada',
    'Malayalam',
    'Bengali',
    'Marathi',
    'Gujarati',
    'Punjabi'
  ];

  bool isdays = false;
  final TextEditingController optionalController = TextEditingController();
  @override
  initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) async {
      await context
          .read<DashboardActiveProvider>()
          .GetServiceProviderDetails(context);
      // await context
      //     .read<QuickServicesCategoriesProvider>()
      //     .getAllServiceCategories();

      final profileProvider = context.read<ProfileProvider>();
      await profileProvider.MyProfile();

      final dashProvider =
          Provider.of<DashboardActiveProvider>(context, listen: false);

      setState(() {
        dashProvider.nameController.text = profileProvider.fullName;
        dashProvider.ageController.text =
            calculateAge(profileProvider.dateOfBirth).toString();
        // locationcontroller.text = profileProvider.location;
        dashProvider.genderController.text =
            profileProvider.gender; // Set the initial gender
        context.read<ProfileProvider>().setGenderFun =
            profileProvider.gender; // Update provider state
        dashProvider.eduactionController.text =
            context.read<DashboardActiveProvider>().getEducationName;
        dashProvider.experienceController.text =
            context.read<DashboardActiveProvider>().getExperienceName;

        dashProvider.serviceController.text =
            context.read<DashboardActiveProvider>().getServiceName;
        dashProvider.idSetController.text =
            context.read<DashboardActiveProvider>().getserviceId.toString();

        dashProvider.locationcontroller.text =
            context.read<DashboardActiveProvider>().getCityName;
        dashProvider.arealoactionController.text =
            context.read<DashboardActiveProvider>().getAreaName;

        var availableDays =
            context.read<DashboardActiveProvider>().getAvailbleDaysList;

        if (availableDays.isNotEmpty) {
          _selectedDays = availableDays.map((day) => day['day']).toList();
        }

        var availbleLangauge =
            context.read<DashboardActiveProvider>().getAvailableLangaugeList;
        if (availbleLangauge.isNotEmpty) {
          _selectedLanguages = availbleLangauge.toList();
        }

        // Set initial times if available
        final registerProvider =
            Provider.of<RegisterQuickServiceProvider>(context, listen: false);
        _startTime = registerProvider.startTime.isNotEmpty
            ? TimeOfDay(
                hour: int.parse(registerProvider.startTime.split(':')[0]),
                minute: int.parse(registerProvider.startTime.split(':')[1]),
              )
            : null;
        _endTime = registerProvider.endTime.isNotEmpty
            ? TimeOfDay(
                hour: int.parse(registerProvider.endTime.split(':')[0]),
                minute: int.parse(registerProvider.endTime.split(':')[1]),
              )
            : null;
      });
    });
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

  Future<void> _selectTime(BuildContext context, bool isStartTime) async {
    final registerProvider =
        Provider.of<RegisterQuickServiceProvider>(context, listen: false);

    TimeOfDay? initialTime;
    if (isStartTime && registerProvider.startTime.isNotEmpty) {
      final timeParts = registerProvider.startTime.split(':');
      initialTime = TimeOfDay(
          hour: int.parse(timeParts[0]), minute: int.parse(timeParts[1]));
    } else if (!isStartTime && registerProvider.endTime.isNotEmpty) {
      final timeParts = registerProvider.endTime.split(':');
      initialTime = TimeOfDay(
          hour: int.parse(timeParts[0]), minute: int.parse(timeParts[1]));
    }

    final TimeOfDay? picked = await showTimePicker(
      context: context,
      initialTime: initialTime ?? TimeOfDay.now(),
      builder: (BuildContext context, Widget? child) {
        return Theme(
          data: ThemeData.light().copyWith(
            colorScheme: const ColorScheme.light(
              primary: ThemeConstants.primary,
            ),
          ),
          child: child!,
        );
      },
    );

    if (picked != null) {
      final formattedTime =
          '${picked.hour.toString().padLeft(2, '0')}:${picked.minute.toString().padLeft(2, '0')}';

      if (isStartTime) {
        registerProvider.startTime = formattedTime;
        setState(() {
          _startTime = picked;
        });
      } else {
        registerProvider.endTimeFun = formattedTime;
        setState(() {
          _endTime = picked;
        });
      }
    }
  }

  final List<String> services = [
    'Ac Installation',
    'Ac Repair & Servicing',
    'Gas Refilling',
    'Cooling Efficiency Check',
  ];

  List<bool> checked = [false, false, false, false];

  @override
  Widget build(BuildContext context) {
    final profileProvider = context.read<ProfileProvider>();
    final registerProvider = Provider.of<RegisterQuickServiceProvider>(context);
    return Consumer<DashboardActiveProvider>(
      builder: (BuildContext context, editProv, Widget? child) {
        //     if (editProv.getloading) {
        //   return ShimmerLoading(height: 6.5.h);
        // }

        return SingleChildScrollView(
          child: Padding(
            padding: EdgeInsets.symmetric(horizontal: 2.1.w, vertical: 2.1.h),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Code for Basic screen body with four blocks
                // Name and Age
                profileProvider.isLoading
                    ? ShimmerLoading(height: 2.1.h)
                    : Row(
                        children: [
                          // Name field
                          Expanded(
                            flex: 3,
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                GlobalText(
                                  text: 'Name',
                                  fontSize: 10.sp,
                                  fontWeight: FontWeight.w500,
                                ),
                                SizedBox(height: 0.5.h),
                                _buildTextField(
                                  readOnlytype: true,
                                  controller: editProv.nameController,
                                  hintText: 'Enter Name',
                                ),
                              ],
                            ),
                          ),
                          SizedBox(width: 3.w),
                          // Age field
                          Expanded(
                            flex: 2,
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                GlobalText(
                                  text: 'Age',
                                  fontSize: 10.sp,
                                  fontWeight: FontWeight.w500,
                                ),
                                SizedBox(height: 0.5.h),
                                _buildTextField(
                                  readOnlytype: true,
                                  controller: editProv.ageController,
                                  hintText: 'Age',
                                  keyboardType: TextInputType.number,
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                SizedBox(height: 2.h),
                Row(
                  children: [
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          GlobalText(
                            text: 'Gender',
                            fontSize: 10.sp,
                            fontWeight: FontWeight.w500,
                          ),
                          SizedBox(
                            height: 0.5.h,
                          ),
                          _buildTextField(
                            readOnlytype: true,
                            controller: editProv.genderController,
                            hintText: 'Gender',
                            keyboardType: TextInputType.number,
                          ),
                        ],
                      ),
                    ),
                    Expanded(child: Container())
                  ],
                ),
                SizedBox(
                  height: 2.1.h,
                ),
                // education
                Row(
                  children: [
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          GlobalText(
                            text: 'Education',
                            fontSize: 10.sp,
                            fontWeight: FontWeight.w500,
                          ),
                          SizedBox(
                            height: 0.5.h,
                          ),
                          _buildTextField(
                            readOnlytype: true,
                            controller: editProv.eduactionController,
                            hintText: 'Education',
                            keyboardType: TextInputType.text,
                          ),
                        ],
                      ),
                    ),
                    SizedBox(
                      width: 1.5.w,
                    ),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          GlobalText(
                            text: 'Experience',
                            fontSize: 10.sp,
                            fontWeight: FontWeight.w500,
                          ),
                          SizedBox(
                            height: 0.5.h,
                          ),
                          _buildTextField(
                            readOnlytype: false,
                            controller: editProv.experienceController,
                            hintText: 'Experience',
                            keyboardType: TextInputType.number,
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
                SizedBox(
                  height: 2.1.h,
                ),
                Row(
                  children: [
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          GlobalText(
                            text: 'Location',
                            fontSize: 10.sp,
                            fontWeight: FontWeight.w500,
                          ),
                          SizedBox(
                            height: 0.5.h,
                          ),
                          _buildTextField(
                              initialValue: editProv.getCityName,
                              readOnlytype: true,
                              controller: editProv.locationcontroller,
                              hintText: 'Location',
                              keyboardType: TextInputType.text,
                              onChanged: (value) {
                                editProv.setCityName = value.toString();
                              }),
                        ],
                      ),
                    ),
                    SizedBox(
                      width: 1.5.w,
                    ),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          GlobalText(
                            text: '',
                            fontSize: 10.sp,
                            fontWeight: FontWeight.w500,
                          ),
                          SizedBox(
                            height: 0.5.h,
                          ),
                          _buildTextField(
                            readOnlytype: true,
                            initialValue: editProv.getAreaName,
                            controller: editProv.arealoactionController,
                            hintText: 'Area',
                            keyboardType: TextInputType.number,
                            onChanged: (value) {
                              editProv.setAreaName = value.toString();
                            },
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
                SizedBox(
                  height: 1.2.h,
                ),
                GestureDetector(
                  behavior: HitTestBehavior.opaque,
                  onTap: () async {
                    final result = await Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => EditMapLocationScreen(),
                      ),
                    );

                    // if (result != null) {
                    //   locationcontroller.text = result['city'];
                    //   arealoactionController.text = result['area'];
                    // }
                    if (result != null) {
                      editProv.locationcontroller.text = result['city'];
                      editProv.arealoactionController.text = result['area'];
                      context
                          .read<DashboardActiveProvider>()
                          .setLatitiudeValue = result['latitude'].toString();
                      context
                          .read<DashboardActiveProvider>()
                          .setLongitudeValue = result['longitude'].toString();
                      // Optional: store latitude/longitude somewhere
                      print(
                          "Lat: ${result['latitude']}, Lng: ${result['longitude']}");
                    }
                  },
                  child: Align(
                    alignment: Alignment.center,
                    child: Padding(
                      padding: EdgeInsets.symmetric(horizontal: 2.0.w),
                      child: const Row(
                        mainAxisSize: MainAxisSize.min,
                        mainAxisAlignment: MainAxisAlignment.center,
                        crossAxisAlignment: CrossAxisAlignment.center,
                        children: [
                          Icon(
                            Icons.my_location, // Location target icon
                            size: 20,
                            color: Colors.black,
                          ),
                          SizedBox(width: 4), // Space between icon and text
                          Text(
                            'Use Current Location',
                            style: TextStyle(
                              color: Colors.blue,
                              decoration: TextDecoration.underline,
                              fontSize: 14,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
                SizedBox(
                  height: 1.2.h,
                ),
                GlobalText(
                  text: 'Availability Days',
                  fontSize: 10.sp,
                  fontWeight: FontWeight.w500,
                ),
                SizedBox(height: 0.5.h),
                // (editProv.getAvailbleDaysList.isNotEmpty)
                //     ?

                // GestureDetector(
                //   onTap: () {
                //     setState(() {
                //       isdays = !isdays;
                //     });
                //   },
                //   child: Container(
                //     height: 4.5.h,
                //     padding: EdgeInsets.symmetric(horizontal: 2.w),
                //     decoration: BoxDecoration(
                //       borderRadius: BorderRadius.circular(8),
                //       color: ThemeConstants.whiteBackgroundCLR,
                //       border: Border.all(color: ThemeConstants.textFeildBorder),
                //     ),
                //     child: ListView.builder(
                //       scrollDirection: Axis.horizontal, // 👈 horizontal scroll
                //       itemCount: editProv.getAvailbleDaysList.length,
                //       itemBuilder: (_, i) {
                //         final day = editProv.getAvailbleDaysList[i];

                //         return Container(
                //           padding:
                //               EdgeInsets.symmetric(horizontal: 8, vertical: 6),
                //           margin: EdgeInsets.symmetric(horizontal: 4),
                //           decoration: BoxDecoration(
                //             // color: ThemeConstants.lightGrey, // Optional: a tag-like background
                //             borderRadius: BorderRadius.circular(16),
                //           ),
                //           child: Center(
                //             child: GlobalText(
                //               text: day['day'].toString(),
                //               fontSize: 10.sp,
                //               fontWeight: FontWeight.w500,
                //             ),
                //           ),
                //         );
                //       },
                //     ),
                //   ),
                // ),
                // :

                _buildDropdownField(
                  hintText: _selectedDays.isEmpty
                      ? 'Availability Days'
                      : _selectedDays.join(', '),
                  onTap: () {
                    _showDaysSelectionDialog();
                  },
                ),
                SizedBox(
                  height: 1.2.h,
                ),
                // TIME and DAY
                GlobalText(
                  text: 'Time and Day',
                  fontSize: 10.sp,
                  fontWeight: FontWeight.w500,
                ),

                SizedBox(height: 0.5.h),
                Consumer<RegisterQuickServiceProvider>(
                  builder: (context, provider, _) {
                    return Row(
                      children: [
                        Expanded(
                          child: _buildDropdownField(
                            hintText: provider.startTime.isEmpty
                                ? 'Start Hours'
                                : provider.startTime,
                            onTap: () {
                              _selectTime(context, true);
                            },
                          ),
                        ),
                        SizedBox(width: 12),
                        Expanded(
                          child: _buildDropdownField(
                            hintText: provider.endTime.isEmpty
                                ? 'End Hours'
                                : provider.endTime,
                            onTap: () {
                              _selectTime(context, false);
                            },
                          ),
                        ),
                      ],
                    );
                  },
                ),
                SizedBox(height: 2.h),
                // Languages
                GlobalText(
                  text: 'Select Languages',
                  fontSize: 10.sp,
                  fontWeight: FontWeight.w500,
                ),
                SizedBox(height: 0.5.h),
                _buildDropdownField(
                  hintText: _selectedLanguages.isEmpty
                      ? 'Select Languages'
                      : _selectedLanguages.join(', '),
                  onTap: () {
                    _showLanguagesSelectionDialog();
                  },
                ),
                // Container(
                //   height: 6.5.h,
                //   padding: EdgeInsets.symmetric(horizontal: 2.w),
                //   decoration: BoxDecoration(
                //     borderRadius: BorderRadius.circular(8),
                //     color: ThemeConstants.whiteBackgroundCLR,
                //     border: Border.all(color: ThemeConstants.textFeildBorder),
                //   ),
                //   child: Center(
                //     child: GlobalText(
                //       text: editProv.getLanguagesList.join(', '),
                //       fontSize: 10.sp,
                //       fontWeight: FontWeight.w500,
                //     ),
                //   ),
                // ),

                SizedBox(height: 2.h),
                GlobalText(
                  text: 'Accepted Payment Modes',
                  fontSize: 10.sp,
                  fontWeight: FontWeight.w500,
                ),
                Row(
                  children: [
                    _buildCheckboxOption('cash'),
                    SizedBox(width: 5.w),
                    _buildCheckboxOption('upi'),
                    SizedBox(width: 5.w),
                    _buildCheckboxOption('credit Card'),
                  ],
                ),

                SizedBox(
                  height: 1.3.h,
                ),
                //selected Service

                EmployerCustomFeilds(
                  initialValue: editProv.getServiceName,
                  controller: editProv.serviceController,
                  maxLines: 1,
                  minLines: 1,
                  hintText: "Ac Technian",
                  isPassword: false,
                  isSuffixPressed: () {},
                  isObscureText: false,
                  typeOfRed: <TextInputFormatter>[
                    SingleSpaceFormatter(), // Custom formatter to allow only one middle space
                    // FilteringTextInputFormatter.deny(RegExp(r'^\s')),
                    // FilteringTextInputFormatter.allow(
                    //     RegExp(r'[0-9\s]')), // Allow letters,

                    // LengthLimitingTextInputFormatter(10),
                  ],
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return 'Please enter Service';
                    }
                    return null;
                  },
                  isErrorText: false,
                  isErrorTextString: "Please enter Service",
                  keyboardPopType: TextInputType.text,
                  icontap: () {},
                  isicon: false,
                  passwordicon: Icons.visibility,
                  lablename: 'Selected Service',
                  isread: false,
                  textCapitalization: TextCapitalization.sentences,
                  onChangeVal: (value) async {
                    editProv.setserviceId = value.toString();
                  },
                ),

                SizedBox(height: 2.h),
                // skills selection
                GlobalText(
                  text: 'Select Your skills',
                  fontSize: 14.sp,
                  fontWeight: FontWeight.w600,
                ),
                SizedBox(height: 2.h),
                // Consumer<DashboardActiveProvider>(
                //   builder: (context, prov, child) {
                //     return ListView.builder(
                //       shrinkWrap: true,
                //       physics: NeverScrollableScrollPhysics(),
                //       itemCount: prov.skillsList.length,
                //       itemBuilder: (context, index) {
                //         final skill = prov.skillsList[index];
                //         final isSelected = prov.selectedSkills.contains(skill);

                //         return CheckboxListTile(
                //           title: Text(
                //             skill,
                //             style: TextStyle(
                //               fontSize: 14.sp,
                //               fontWeight: FontWeight.w400,
                //               color: Colors.black,
                //             ),
                //           ),
                //           value: isSelected,
                //           onChanged: (value) {
                //             prov.toggleSkill(skill);
                //           },
                //           controlAffinity: ListTileControlAffinity.leading,
                //           contentPadding: EdgeInsets.symmetric(horizontal: 0),
                //         );
                //       },
                //     );
                //   },
                // ),
                Consumer<DashboardActiveProvider>(
                  builder: (BuildContext context, provider, Widget? child) {
                    return ListView.builder(
                      shrinkWrap: true,
                      itemCount: provider.selectedSkills.length,
                      itemBuilder: (context, index) {
                        final skill = provider.selectedSkills[index];
                        final skillId = skill['id'];
                        final skillName = skill['name'];

                        return StatefulBuilder(
                          builder: (BuildContext context,
                              void Function(void Function()) mystate) {
                            final isSelected =
                                provider.selectedSkillIds.contains(skillId);
                            return CheckboxListTile(
                              visualDensity:
                                  VisualDensity(horizontal: -3, vertical: -4),
                              dense: true,
                              title: Text(
                                skillName,
                                style: TextStyle(fontSize: 16),
                              ),
                              value: isSelected,
                              onChanged: (bool? value) {
                                mystate(() {
                                  if (value == true) {
                                    if (!provider.selectedSkillIds
                                        .contains(skillId)) {
                                      provider.selectedSkillIds.add(skillId);
                                    }
                                  } else {
                                    provider.selectedSkillIds.remove(skillId);
                                  }
                                });

                                print(
                                    "Selected skill IDs: ${editProv.selectedSkillIds}");
                              },
                              controlAffinity: ListTileControlAffinity.leading,
                            );
                          },
                        );
                      },
                    );
                  },
                ),

                SizedBox(height: 2.h),
                //optional skills

                Row(
                  children: [
                    Expanded(
                      child: Container(
                        padding: EdgeInsets.symmetric(horizontal: 12),
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(12),
                          border: Border.all(color: Colors.grey.shade300),
                        ),
                        child: TextField(
                          controller: optionalController,
                          decoration: InputDecoration(
                            border: InputBorder.none,
                            hintText: "Add Other Skills",
                          ),
                        ),
                      ),
                    ),
                    SizedBox(width: 8),
                    OutlinedButton(
                      style: OutlinedButton.styleFrom(
                        side: BorderSide(color: Colors.purpleAccent),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                      ),
                      child: Text("Add"),
                      onPressed: () {
                        editProv.addSkill(optionalController.text.trim());
                        optionalController.clear();
                      },
                    ),
                  ],
                ),
                SizedBox(height: 12),
                if (editProv.optionalGetskills.isNotEmpty)
                  SizedBox(
                    height: 40,
                    child: ListView.builder(
                      scrollDirection: Axis.horizontal,
                      itemCount: editProv.optionalGetskills.length,
                      itemBuilder: (context, index) {
                        final skill = editProv.optionalGetskills[index];
                        return Container(
                          margin: EdgeInsets.only(right: 8),
                          padding: EdgeInsets.symmetric(horizontal: 12),
                          decoration: BoxDecoration(
                            color: Colors.purple.withOpacity(0.1),
                            borderRadius: BorderRadius.circular(20),
                          ),
                          child: Row(
                            children: [
                              Text(skill),
                              SizedBox(width: 4),
                              GestureDetector(
                                onTap: () => editProv.removeSkill(skill),
                                child: Icon(Icons.clear, size: 18),
                              ),
                            ],
                          ),
                        );
                      },
                    ),
                  ),

                SizedBox(height: 2.h),

                editProv.getloading
                    ? SmallLoader()
                    : GlobalNormalButton(
                        width: Get.width,
                        text: "Update",
                        onPressed: () async {
                          await context
                              .read<DashboardActiveProvider>()
                              .UpdateServiceProvider(context);
                        })
              ],
            ),
          ),
        );
      },
    );
  }

//payment modes
  // Widget _buildCheckboxOption(String label) {
  //   // listen to provider for the current selection state
  //   final prov = context.watch<RegisterQuickServiceProvider>();
  //   final isSelected = prov.selectedPaymentModes.contains(label);

  //   return InkWell(
  //     onTap: () => prov.togglePaymentMode(label),
  //     child: Row(
  //       mainAxisSize: MainAxisSize.min,
  //       children: [
  //         // the standard Checkbox widget
  //         Checkbox(
  //           visualDensity: VisualDensity(horizontal: -3),
  //           value: isSelected,
  //           onChanged: (_) => prov.togglePaymentMode(label),
  //           activeColor: ThemeConstants.primary,
  //         ),

  //         // some horizontal spacing
  //         SizedBox(width: 2.w),

  //         // the label text
  //         GlobalText(
  //           text: label,
  //           fontSize: 10.sp,
  //           fontWeight: FontWeight.w500,
  //         ),
  //       ],
  //     ),
  //   );
  // }
  Widget _buildCheckboxOption(String label) {
    final prov = context.watch<DashboardActiveProvider>();
    final isSelected = prov.selectedPaymentModes.contains(label);

    return InkWell(
      onTap: () => prov.togglePaymentMode(label),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Checkbox(
            visualDensity: VisualDensity(horizontal: -3),
            value: isSelected,
            onChanged: (_) => prov.togglePaymentMode(label),
            activeColor: ThemeConstants.primary,
          ),
          SizedBox(width: 2.w),
          GlobalText(
            text: label,
            fontSize: 10.sp,
            fontWeight: FontWeight.w500,
          ),
        ],
      ),
    );
  }

// availblity days
  void _showDaysSelectionDialog() {
    final registerProvider = context.read<RegisterQuickServiceProvider>();
    final tempIds = List<int>.from(registerProvider.selectedDayIds);
    // Create a list to store selected day titles
    final List<String> selectedDayTitles = [];
    final Map<int, String> dayNames = {
      1: "Sunday",
      2: "Monday",
      3: "Tuesday",
      4: "Wednesday",
      5: "Thursday",
      6: "Friday",
      7: "Saturday",
    };
    List<String> selectedDayNames = [];

    showDialog(
      context: context,
      builder: (BuildContext context) {
        return StatefulBuilder(
          builder: (context, setDialogState) {
            return AlertDialog(
              title: const Text('Select Availability Days'),
              content: SizedBox(
                width: double.maxFinite,
                child: Consumer<RegisterQuickServiceProvider>(
                  builder: (context, availProv, _) {
                    if (availProv.getLoading) {
                      // your shimmer loading UI…
                    }

                    final list = availProv.getavailblityList;
                    return ListView.builder(
                      shrinkWrap: true,
                      itemCount: list.length,
                      itemBuilder: (context, index) {
                        final dayMap = list[index];
                        final dayTitle = dayMap['title'] as String;
                        final dayId = dayMap['id'] as int;

                        final isChecked = tempIds.contains(dayId);
                        return CheckboxListTile(
                          title: GlobalText(
                            text: dayTitle,
                            color: ThemeConstants.blackColor,
                            fontSize: 9.sp,
                            fontWeight: FontWeight.w400,
                            maxLines: 2,
                            overflow: TextOverflow
                                .ellipsis, // Add this to handle text overflow
                          ),
                          dense: true,
                          contentPadding:
                              EdgeInsets.symmetric(horizontal: 16.0),
                          value: isChecked,
                          onChanged: (bool? checked) {
                            setDialogState(() {
                              if (checked == true) {
                                if (!tempIds.contains(dayId)) {
                                  tempIds.add(dayId);

                                  final dayName = dayNames[dayId];
                                  if (dayName != null &&
                                      !selectedDayNames.contains(dayName)) {
                                    selectedDayNames.add(dayName);
                                  }
                                }
                              } else {
                                tempIds.remove(dayId);

                                final dayName = dayNames[dayId];
                                selectedDayNames.remove(dayName);
                              }

                              // ✅ Print selected day names and IDs
                              print("Selected Day Names: $selectedDayNames");
                              print("Selected Day IDs: $tempIds");

                              // ✅ Send selected IDs to provider
                              context
                                  .read<DashboardActiveProvider>()
                                  .setDaysIdFun = tempIds.toList();
                            });
                          },
                        );
                      },
                    );
                  },
                ),
              ),
              actions: [
                TextButton(
                  child: const Text('Cancel'),
                  onPressed: () => Navigator.of(context).pop(),
                ),
                TextButton(
                  child: const Text('Done'),
                  onPressed: () {
                    // Get the titles of selected days
                    selectedDayTitles.clear();
                    final list = registerProvider.getavailblityList;
                    for (var day in list) {
                      if (tempIds.contains(day['id'] as int)) {
                        selectedDayTitles.add(day['title'] as String);
                      }
                    }

                    // Update provider and local state
                    registerProvider.setSelectedDayIds(tempIds);
                    setState(() {
                      _selectedDays = selectedDayTitles;
                    });
                    Navigator.of(context).pop();
                  },
                ),
              ],
            );
          },
        );
      },
    );
  }

// Languages selection dialog
  // void _showLanguagesSelectionDialog() {
  //   final registerProvider =
  //       Provider.of<RegisterQuickServiceProvider>(context, listen: false);
  //   final tempSelectedLanguages =
  //       List<String>.from(registerProvider.selectedLanguages);

  //   showDialog(
  //     context: context,
  //     builder: (BuildContext context) {
  //       return StatefulBuilder(
  //         builder: (context, setDialogState) {
  //           return AlertDialog(
  //             title: const Text('Select Languages'),
  //             content: SizedBox(
  //               width: double.maxFinite,
  //               child: ListView.builder(
  //                 shrinkWrap: true,
  //                 itemCount: _availableLanguages.length,
  //                 itemBuilder: (context, index) {
  //                   final language = _availableLanguages[index];
  //                   final isSelected = tempSelectedLanguages.contains(language);

  //                   return CheckboxListTile(
  //                     title: Text(language),
  //                     value: isSelected,
  //                     activeColor: ThemeConstants.primary,
  //                     onChanged: (bool? value) {
  //                       setDialogState(() {
  //                         if (value == true) {
  //                           tempSelectedLanguages.add(language);
  //                         } else {
  //                           tempSelectedLanguages.remove(language);
  //                         }
  //                         print("selected langaguge $language");
  //                       });
  //                       context.read<DashboardActiveProvider>().setLangaugeFun =language.toString();
  //                     },
  //                   );
  //                 },
  //               ),
  //             ),
  //             actions: [
  //               TextButton(
  //                 onPressed: () => Navigator.of(context).pop(),
  //                 child: const Text('Cancel',
  //                     style: TextStyle(color: ThemeConstants.primary)),
  //               ),
  //               TextButton(
  //                 onPressed: () {
  //                   // Update both provider and local state
  //                   registerProvider
  //                       .setSelectedLanguages(tempSelectedLanguages);
  //                   setState(() {
  //                     _selectedLanguages.clear();
  //                     _selectedLanguages.addAll(tempSelectedLanguages);
  //                   });
  //                   Navigator.of(context).pop();
  //                 },
  //                 child: const Text('Done',
  //                     style: TextStyle(color: ThemeConstants.primary)),
  //               ),
  //             ],
  //           );
  //         },
  //       );
  //     },
  //   );
  // }
  // void _showLanguagesSelectionDialog() {
  //   final registerProvider =
  //       Provider.of<RegisterQuickServiceProvider>(context, listen: false);
  //   // Create a temporary list to store selected languages
  //   final List<String> tempSelectedLanguages =
  //       List<String>.from(registerProvider.selectedLanguages);

  //   showDialog(
  //     context: context,
  //     builder: (BuildContext context) {
  //       return StatefulBuilder(
  //         builder: (context, setDialogState) {
  //           return AlertDialog(
  //             title: const Text('Select Languages'),
  //             content: SizedBox(
  //               width: double.maxFinite,
  //               child: ListView.builder(
  //                 shrinkWrap: true,
  //                 itemCount: _availableLanguages.length,
  //                 itemBuilder: (context, index) {
  //                   final language = _availableLanguages[index];
  //                   final isSelected = tempSelectedLanguages.contains(language);

  //                   return CheckboxListTile(
  //                     title: Text(language),
  //                     value: isSelected,
  //                     activeColor: ThemeConstants.primary,
  //                     onChanged: (bool? value) {
  //                       setDialogState(() {
  //                         if (value == true) {
  //                           if (!tempSelectedLanguages.contains(language)) {
  //                             tempSelectedLanguages.add(language);
  //                           }
  //                         } else {
  //                           tempSelectedLanguages.remove(language);
  //                         }

  //                         print("Selected language: $language");
  //                         print("Current list: $tempSelectedLanguages");
  //                       });

  //                       registerProvider
  //                           .setSelectedLanguages(tempSelectedLanguages);
  //                     },
  //                   );
  //                 },
  //               ),
  //             ),
  //             actions: [
  //               TextButton(
  //                 onPressed: () => Navigator.of(context).pop(),
  //                 child: const Text('Cancel',
  //                     style: TextStyle(color: ThemeConstants.primary)),
  //               ),
  //               TextButton(
  //                 onPressed: () {
  //                   // ✅ Print final selected list
  //                   print("Final selected languages: $tempSelectedLanguages");

  //                   // ✅ Send to provider
  //                   registerProvider
  //                       .setSelectedLanguages(tempSelectedLanguages);

  //                   // ✅ Update UI local state
  //                   setState(() {
  //                     _selectedLanguages.clear();
  //                     _selectedLanguages.addAll(tempSelectedLanguages);
  //                   });

  //                   Navigator.of(context).pop();
  //                 },
  //                 child: const Text('Done',
  //                     style: TextStyle(color: ThemeConstants.primary)),
  //               ),
  //             ],
  //           );
  //         },
  //       );
  //     },
  //   );
  // }
  void _showLanguagesSelectionDialog() {
    final dashboardProvider =
        Provider.of<DashboardActiveProvider>(context, listen: false);

    // Create a temporary list to store selected languages
    final List<String> tempSelectedLanguages =
        List<String>.from(dashboardProvider.selectedLanguages);

    showDialog(
      context: context,
      builder: (BuildContext context) {
        return StatefulBuilder(
          builder: (context, setDialogState) {
            return AlertDialog(
              title: Text("Select Languages"),
              content: SingleChildScrollView(
                child: SizedBox(
                  width: double.maxFinite,
                  child: Column(
                    children: [
                      // List of available languages to choose from
                      ..._availableLanguages.map((language) {
                        return CheckboxListTile(
                          title: Text(language),
                          value: tempSelectedLanguages.contains(language),
                          onChanged: (bool? value) {
                            setDialogState(() {
                              if (value == true) {
                                if (!tempSelectedLanguages.contains(language)) {
                                  tempSelectedLanguages.add(language);
                                }
                              } else {
                                tempSelectedLanguages.remove(language);
                              }

                              print("Selected language: $language");
                              print("Current list: $tempSelectedLanguages");
                            });

                            // Pass the updated list to the Provider
                            dashboardProvider
                                .setSelectedLanguages(tempSelectedLanguages);
                          },
                        );
                      }).toList(),
                    ],
                  ),
                ),
              ),
              actions: [
                TextButton(
                  onPressed: () => Navigator.of(context).pop(),
                  child: const Text('Cancel',
                      style: TextStyle(color: ThemeConstants.primary)),
                ),
                TextButton(
                  onPressed: () {
                    // ✅ Print final selected list
                    print("Final selected languages: $tempSelectedLanguages");

                    // ✅ Send to provider
                    dashboardProvider
                        .setSelectedLanguages(tempSelectedLanguages);

                    // ✅ Update UI local state
                    setState(() {
                      _selectedLanguages.clear();
                      _selectedLanguages.addAll(tempSelectedLanguages);
                    });

                    Navigator.of(context).pop();
                  },
                  child: const Text('Done',
                      style: TextStyle(color: ThemeConstants.primary)),
                ),
              ],
            );
          },
        );
      },
    );
  }

  Widget _buildTextField({
    required TextEditingController controller,
    required String hintText,
    TextInputType keyboardType = TextInputType.text,
    Function(String)? onChanged,
    bool? readOnlytype,
    String? initialValue,
  }) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(8),
        border: Border.all(color: Colors.grey.shade200),
      ),
      child: TextFormField(
        readOnly: readOnlytype ?? false,
        controller: controller,
        keyboardType: keyboardType,
        onChanged: onChanged,
        decoration: InputDecoration(
          hintText: hintText,
          hintStyle: TextStyle(
            color: Colors.grey.shade400,
            fontSize: 10.sp,
          ),
          contentPadding:
              EdgeInsets.symmetric(horizontal: 3.w, vertical: 1.5.h),
          border: InputBorder.none,
        ),
      ),
    );
  }

  Widget _buildDropdownField({
    required String hintText,
    required VoidCallback onTap,
  }) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: EdgeInsets.symmetric(horizontal: 3.w, vertical: 1.5.h),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(8),
          border: Border.all(color: Colors.grey.shade200),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            GlobalText(
              text: hintText,
              fontSize: 10.sp,
              color: Colors.black,
            ),
            Icon(
              Icons.keyboard_arrow_down,
              color: Colors.black,
              size: 20,
            ),
          ],
        ),
      ),
    );
  }
}
