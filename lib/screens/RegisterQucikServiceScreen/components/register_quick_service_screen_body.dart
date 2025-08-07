import 'package:flutter/material.dart';
import 'package:flutter_starter_kit/components/loaders/shimmer_loading.dart';
import 'package:flutter_starter_kit/providers/all_skill_provider.dart';
import 'package:flutter_starter_kit/screens/RegisterQucikServiceScreen/components/skills_selection_section.dart';
import 'package:gradient_borders/gradient_borders.dart';
import 'package:provider/provider.dart';
import 'package:sizer/sizer.dart';
import 'package:flutter_starter_kit/components/text/text_widget.dart';
import 'package:flutter_starter_kit/components/buttons/global_button2.dart';
import 'package:flutter_starter_kit/utils/helpers/twl.dart';
import '../../../constants/theme_constants.dart';
import '../../../providers/profile_provider.dart';
import '../../../providers/register_quick_service_provider.dart';
import 'register_map_screen.dart';
import 'service_selection_section.dart';

class RegisterQuickServiceScrenBody extends StatefulWidget {
  const RegisterQuickServiceScrenBody({Key? key}) : super(key: key);

  @override
  State<RegisterQuickServiceScrenBody> createState() =>
      _RegisterQuickServiceScrenBodyState();
}

class _RegisterQuickServiceScrenBodyState
    extends State<RegisterQuickServiceScrenBody> {
  @override
  initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) async {
      final profileProvider = context.read<ProfileProvider>();
      await profileProvider.MyProfile();

      setState(() {
        _nameController.text = profileProvider.fullName;
        _ageController.text =
            calculateAge(profileProvider.dateOfBirth).toString();
        // locationcontroller.text = profileProvider.location;
        _selectedGender = profileProvider.gender; // Set the initial gender
        context.read<ProfileProvider>().setGenderFun =
            profileProvider.gender; // Update provider state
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

  // Controllers
  final TextEditingController _nameController = TextEditingController();
  final TextEditingController _ageController = TextEditingController();
  final TextEditingController _experienceController = TextEditingController();
  final TextEditingController _cityController = TextEditingController();
  final TextEditingController _areaController = TextEditingController();

  // Selected values
  String _selectedGender = '';
  String _selectedEducation = '';
  final List<String> _paymentModes = [];
  final List<String> _selectedLanguages = [];
  List<String> _selectedDays = [];
  TimeOfDay? _startTime;
  TimeOfDay? _endTime;

  // Loading state
  bool _isLoadingLocation = false;

  // Tab selection
  int _selectedTabIndex = 0;

  // Section completion status
  bool _isBasicDetailsComplete = false;
  bool _isServiceSectionComplete = false;
  bool _isSkillsSectionComplete = false;

  // Service selection
  String _selectedService = '';
  bool _isServiceDropdownOpen = false;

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

  // Available days
  final List<String> _availableDays = [
    'Monday',
    'Tuesday',
    'Wednesday',
    'Thursday',
    'Friday',
    'Saturday',
    'Sunday'
  ];

  final List<String> _selectedSkills = [];

  // Check if skills section is complete
  bool _checkSkillsSectionComplete() {
    bool isComplete =
        context.read<AllSkillProvider>().selectedSkillIds.isNotEmpty;

    return isComplete;
  }

  // Check if basic details are complete
  // bool _checkBasicDetailsComplete() {
  //   bool isComplete = _nameController.text.isNotEmpty &&
  //       _ageController.text.isNotEmpty &&
  //       _selectedGender.isNotEmpty &&
  //       _selectedEducation.isNotEmpty &&
  //       _experienceController.text.isNotEmpty &&
  //       _cityController.text.isNotEmpty &&
  //       _areaController.text.isNotEmpty &&
  //       _selectedDays.isNotEmpty &&
  //       _startTime != null &&
  //       _endTime != null &&
  //       _selectedLanguages.isNotEmpty &&
  //       _paymentModes.isNotEmpty;

  //   if (isComplete != _isBasicDetailsComplete) {
  //     setState(() {
  //       _isBasicDetailsComplete = isComplete;
  //     });
  //   }
  //   return isComplete;
  // }
  bool _checkBasicDetailsComplete() {
    final registerProvider = context.read<RegisterQuickServiceProvider>();
    final profileProvider = context.read<ProfileProvider>();

    bool isComplete = registerProvider.education.isNotEmpty &&
        registerProvider.experience.isNotEmpty &&
        registerProvider.selectedDayIds.isNotEmpty &&
        registerProvider.startTime.isNotEmpty &&
        registerProvider.endTime.isNotEmpty &&
        registerProvider.selectedLanguages.isNotEmpty &&
        registerProvider.selectedPaymentModes.isNotEmpty;

    if (isComplete != _isBasicDetailsComplete) {
      setState(() {
        _isBasicDetailsComplete = isComplete;
      });
    }
    return isComplete;
  }

  // Check if service section is complete
  bool _checkServiceSectionComplete() {
    bool isComplete = _selectedService.isNotEmpty;

    if (isComplete != _isServiceSectionComplete) {
      setState(() {
        _isServiceSectionComplete = isComplete;
      });
    }
    // context.read<AllSkillProvider>().setSelectedSkillIds([]);
    return isComplete;
  }

  final List<String> _optionalSkills = ['ac cleaning', 'ac uninstallation'];

  @override
  Widget build(BuildContext context) {
    final registerProvider = Provider.of<RegisterQuickServiceProvider>(context);
    ChangeNotifierProvider(
      create: (_) => RegisterQuickServiceProvider(),
      child: const RegisterQuickServiceScrenBody(),
    );

    // Check completion status
    _checkBasicDetailsComplete();
    _checkServiceSectionComplete();

    return SingleChildScrollView(
      child: Padding(
        padding: EdgeInsets.symmetric(horizontal: 4.w, vertical: 2.h),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Tab selection
            _buildTabSelection(),
            SizedBox(height: 3.h),
            // Form sections
            _selectedTabIndex == 0
                ? _buildBasicDetailsForm()
                : _selectedTabIndex == 1
                    ? ServiceSelectionSection(
                        selectedService: _selectedService,
                        isDropdownOpen: _isServiceDropdownOpen,
                        // availableServices: _availableServices,
                        onServiceSelected: (service) {
                          setState(() {
                            _selectedService = service;
                            _isServiceDropdownOpen = false;
                            _checkServiceSectionComplete();
                          });
                        },
                        onDropdownTap: () {
                          setState(() {
                            _isServiceDropdownOpen = !_isServiceDropdownOpen;
                          });
                        },
                        onBackPressed: () {
                          setState(() {
                            _selectedTabIndex = 0;
                          });
                        },
                        onNextPressed: () {
                          if (_checkServiceSectionComplete()) {
                            context
                                .read<AllSkillProvider>()
                                .setSelectedSkillIds([]);
                            setState(() {
                              _selectedTabIndex = 2;
                            });
                            context
                                .read<AllSkillProvider>()
                                .GetSkillsByServiceCategory();
                          } else {
                            ScaffoldMessenger.of(context).showSnackBar(
                              const SnackBar(
                                content: Text('Please select a service'),
                              ),
                            );
                          }
                        },
                      )
                    : SkillsSelectionSection(
                        selectedSkills: _selectedSkills,
                        optionalSkills: _optionalSkills,
                        onSkillSelected: (skill) {
                          setState(() {
                            if (_selectedSkills.contains(skill)) {
                              _selectedSkills.remove(skill);
                            } else {
                              _selectedSkills.add(skill);
                            }
                            _checkSkillsSectionComplete();
                          });
                        },
                        onOptionalSkillSelected: (skill) {
                          setState(() {
                            if (_selectedSkills.contains(skill)) {
                              _selectedSkills.remove(skill);
                            } else {
                              _selectedSkills.add(skill);
                            }
                            _checkSkillsSectionComplete();
                          });
                        },
                        onAddOtherSkill: (skill) {
                          setState(() {
                            if (!_selectedSkills.contains(skill)) {
                              _selectedSkills.add(skill);
                              _checkSkillsSectionComplete();
                            }
                          });
                        },
                        onSubmit: () async {
                          if (_checkSkillsSectionComplete()) {
                            await registerProvider.RegisterServiceProvider(
                                context);
                          } else {
                            ScaffoldMessenger.of(context).showSnackBar(
                              const SnackBar(
                                content:
                                    Text('Please select at least one skill'),
                              ),
                            );
                          }
                        },
                        onBackPressed: () {
                          setState(() {
                            _selectedTabIndex = 1;
                          });
                        },
                      ),
            SizedBox(height: 3.h),
          ],
        ),
      ),
    );
  }

  Widget _buildTabSelection() {
    return Row(
      children: [
        Expanded(
          child: GestureDetector(
            onTap: () => setState(() => _selectedTabIndex = 0),
            child: Container(
              padding: EdgeInsets.symmetric(vertical: 1.h),
              decoration: BoxDecoration(
                color: _selectedTabIndex == 0
                    ? null
                    : _isBasicDetailsComplete
                        ? Colors.green.shade100
                        : const Color(0xFFF5EEFF),
                gradient: _selectedTabIndex == 0
                    ? ThemeConstants.kAppGradient
                    : _isBasicDetailsComplete
                        ? LinearGradient(
                            colors: [
                              Colors.green.shade300,
                              Colors.green.shade500
                            ],
                            begin: Alignment.topLeft,
                            end: Alignment.bottomRight,
                          )
                        : null,
                borderRadius: BorderRadius.circular(30),
              ),
              child: Center(
                child: GlobalText(
                  text: 'Basic Details',
                  fontSize: 10.sp,
                  fontWeight: FontWeight.w500,
                  color: _selectedTabIndex == 0 || _isBasicDetailsComplete
                      ? Colors.white
                      : Colors.black,
                ),
              ),
            ),
          ),
        ),
        SizedBox(width: 2.w),
        Expanded(
          child: GestureDetector(
            onTap: () {
              if (_isBasicDetailsComplete) {
                setState(() => _selectedTabIndex = 1);
              } else {
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(
                    content: Text('Please complete Basic Details first'),
                  ),
                );
              }
            },
            child: Container(
              padding: EdgeInsets.symmetric(vertical: 1.h),
              decoration: BoxDecoration(
                color: _selectedTabIndex == 1
                    ? null
                    : _isServiceSectionComplete
                        ? Colors.green.shade100
                        : const Color(0xFFF5EEFF),
                gradient: _selectedTabIndex == 1
                    ? ThemeConstants.kAppGradient
                    : _isServiceSectionComplete
                        ? LinearGradient(
                            colors: [
                              Colors.green.shade300,
                              Colors.green.shade500
                            ],
                            begin: Alignment.topLeft,
                            end: Alignment.bottomRight,
                          )
                        : null,
                borderRadius: BorderRadius.circular(30),
              ),
              child: Center(
                child: GlobalText(
                  text: 'Services',
                  fontSize: 10.sp,
                  fontWeight: FontWeight.w500,
                  color: _selectedTabIndex == 1 || _isServiceSectionComplete
                      ? Colors.white
                      : Colors.black,
                ),
              ),
            ),
          ),
        ),
        SizedBox(width: 2.w),
        Expanded(
          child: GestureDetector(
            onTap: () {
              if (_isBasicDetailsComplete && _isServiceSectionComplete) {
                setState(() => _selectedTabIndex = 2);
              } else if (!_isBasicDetailsComplete) {
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(
                    content: Text('Please complete Basic Details first'),
                  ),
                );
              } else {
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(
                    content: Text('Please select a service first'),
                  ),
                );
              }
              context.read<AllSkillProvider>().GetSkillsByServiceCategory();
            },
            child: Container(
              padding: EdgeInsets.symmetric(vertical: 1.h),
              decoration: BoxDecoration(
                color: _selectedTabIndex == 2
                    ? null
                    : _isSkillsSectionComplete
                        ? Colors.green.shade100
                        : const Color(0xFFF5EEFF),
                gradient: _selectedTabIndex == 2
                    ? ThemeConstants.kAppGradient
                    : _isSkillsSectionComplete
                        ? LinearGradient(
                            colors: [
                              Colors.green.shade300,
                              Colors.green.shade500
                            ],
                            begin: Alignment.topLeft,
                            end: Alignment.bottomRight,
                          )
                        : null,
                borderRadius: BorderRadius.circular(30),
              ),
              child: Center(
                child: GlobalText(
                  text: 'Skills',
                  fontSize: 10.sp,
                  fontWeight: FontWeight.w500,
                  color: _selectedTabIndex == 2 || _isSkillsSectionComplete
                      ? Colors.white
                      : Colors.black,
                ),
              ),
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildBasicDetailsForm() {
    final profileProvider = context.read<ProfileProvider>();
    final registerProvider = Provider.of<RegisterQuickServiceProvider>(context);
    //  profileProvider.MyProfile();
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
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
                          controller: _nameController,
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
                          controller: _ageController,
                          hintText: 'Age',
                          keyboardType: TextInputType.number,
                        ),
                      ],
                    ),
                  ),
                ],
              ),
        SizedBox(height: 2.h),

        // Gender selection
        GlobalText(
          text: 'Gender',
          fontSize: 10.sp,
          fontWeight: FontWeight.w500,
        ),
        SizedBox(height: 0.5.h),
        // Consumer<ProfileProvider>(
        //   builder: (BuildContext context, provider, Widget? child) {
        //     return Row(
        //       children: [
        //         _buildGenderOption('Male', Icons.male, provider.gender),
        //         SizedBox(width: 2.w),
        //         _buildGenderOption('Female', Icons.female, provider.gender),
        //         SizedBox(width: 2.w),
        //         _buildGenderOption(
        //             'Others', Icons.transgender, provider.gender),
        //       ],
        //     );
        //   },
        // ),
        Consumer<ProfileProvider>(
          builder: (BuildContext context, provider, Widget? child) {
            return Row(
              children: [
                _buildGenderOption('male', Icons.male, provider.gender, true),
                SizedBox(width: 2.w),
                _buildGenderOption(
                    'female', Icons.female, provider.gender, true),
                SizedBox(width: 2.w),
                _buildGenderOption(
                    'others', Icons.transgender, provider.gender, true),
              ],
            );
          },
        ),
        SizedBox(height: 2.h),

        // Education
        GlobalText(
          text: 'Education',
          fontSize: 10.sp,
          fontWeight: FontWeight.w500,
        ),
        SizedBox(height: 0.5.h),
        Row(
          children: [
            _buildEducationOption('Below 10th'),
            SizedBox(width: 2.w),
            _buildEducationOption('10th'),
            SizedBox(width: 2.w),
            _buildEducationOption('12th'),
          ],
        ),
        SizedBox(height: 1.h),
        Row(
          children: [
            _buildEducationOption('Diploma/ITI'),
            SizedBox(width: 2.w),
            _buildEducationOption('Graduate'),
            SizedBox(width: 2.w),
            _buildEducationOption('PG'),
          ],
        ),
        SizedBox(height: 2.h),

        // Experience
        GlobalText(
          text: 'Experience',
          fontSize: 10.sp,
          fontWeight: FontWeight.w500,
        ),
        SizedBox(height: 0.5.h),
        _buildTextField(
            initialValue: registerProvider.experience,
            controller: _experienceController,
            keyboardType: TextInputType.number,
            hintText: 'Experience (Years)',
            onChanged: (val) {
              registerProvider.experienceFun = val.toString();
            }),
        SizedBox(height: 2.h),

        // Location
        Row(
          children: [
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  GlobalText(
                    text: 'City',
                    fontSize: 10.sp,
                    fontWeight: FontWeight.w500,
                  ),
                  SizedBox(height: 0.5.h),
                  _buildMapTextField(
                    initialValue: registerProvider.city,
                    controller: _cityController,
                    hintText: 'Enter City',
                    onChanged: (val) {
                      registerProvider.cityFun = val.toString();
                    },
                    onTap: () async {
                      final result = await Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (_) => MapPickerScreen(),
                        ),
                      );

                      if (result != null && result is Map<String, String>) {
                        setState(() {
                          _cityController.text = result['city'] ?? '';
                          _areaController.text = result['area'] ?? '';
                          registerProvider.cityFun = result['city'] ?? '';
                          registerProvider.areaFun = result['area'] ?? '';
                        });
                      }
                    },
                  ),
                ],
              ),
            ),
            SizedBox(width: 3.w),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  GlobalText(
                    text: 'Area',
                    fontSize: 10.sp,
                    fontWeight: FontWeight.w500,
                  ),
                  SizedBox(height: 0.5.h),
                  _buildMapTextField(
                    initialValue: registerProvider.area,
                    controller: _areaController,
                    hintText: 'Enter Area',
                    onChanged: (val) {
                      registerProvider.areaFun = val.toString();
                    },
                    onTap: () async {
                      final result = await Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (_) => MapPickerScreen(),
                        ),
                      );

                      if (result != null && result is Map<String, String>) {
                        setState(() {
                          _cityController.text = result['city'] ?? '';
                          _areaController.text = result['area'] ?? '';
                          registerProvider.cityFun = result['city'] ?? '';
                          registerProvider.areaFun = result['area'] ?? '';
                        });
                      }
                    },
                  ),
                ],
              ),
            ),
          ],
        ),

        // SizedBox(height: 1.h),

        // Use current location with loading indicator
        // GestureDetector(
        //   onTap: _isLoadingLocation
        //       ? null
        //       : () {
        //           setState(() {
        //             _isLoadingLocation = true;
        //           });
        //           // Use Twl location function
        //           Twl.getCurrentLocation().then((location) {
        //             if (location.isNotEmpty) {
        //               setState(() {
        //                 // Access the placemark data from the map
        //                 if (location.containsKey('placemark')) {
        //                   final placemark = location['placemark'];
        //                   _cityController.text = placemark.locality ?? '';
        //                   _areaController.text = placemark.subLocality ?? '';
        //                 }
        //                 _isLoadingLocation = false;
        //               });
        //             } else {
        //               setState(() {
        //                 _isLoadingLocation = false;
        //               });
        //             }
        //           }).catchError((error) {
        //             setState(() {
        //               _isLoadingLocation = false;
        //             });
        //           });
        //         },
        //   child: Row(
        //     children: [
        //       _isLoadingLocation
        //           ? const SizedBox(
        //               width: 18,
        //               height: 18,
        //               child: CircularProgressIndicator(
        //                 strokeWidth: 2,
        //                 valueColor: AlwaysStoppedAnimation<Color>(
        //                     ThemeConstants.primary),
        //               ),
        //             )
        //           : const Icon(Icons.my_location,
        //               size: 18, color: ThemeConstants.primary),
        //       SizedBox(width: 1.w),
        //       GlobalText(
        //         text: _isLoadingLocation
        //             ? 'Fetching location...'
        //             : 'Use Current Location',
        //         fontSize: 10.sp,
        //         fontWeight: FontWeight.w500,
        //         color: ThemeConstants.primary,
        //       ),
        //     ],
        //   ),
        // ),
        SizedBox(height: 2.h),

        // Availability
        GlobalText(
          text: 'Availability Days',
          fontSize: 10.sp,
          fontWeight: FontWeight.w500,
        ),
        SizedBox(height: 0.5.h),
        _buildDropdownField(
          hintText: _selectedDays.isEmpty
              ? 'Availability Days'
              : _selectedDays.join(', '),
          onTap: () {
            _showDaysSelectionDialog();
          },
        ),
        SizedBox(height: 2.h),

        // Hours
        Row(
          children: [
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  _buildDropdownField(
                    hintText: _startTime == null
                        ? 'Start Hours'
                        : '${_startTime!.hour}:${_startTime!.minute.toString().padLeft(2, '0')}',
                    onTap: () {
                      _selectTime(context, true);
                    },
                  ),
                ],
              ),
            ),
            SizedBox(width: 3.w),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  _buildDropdownField(
                    hintText: _endTime == null
                        ? 'End Hours'
                        : '${_endTime!.hour}:${_endTime!.minute.toString().padLeft(2, '0')}',
                    onTap: () {
                      _selectTime(context, false);
                    },
                  ),
                ],
              ),
            ),
          ],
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
        SizedBox(height: 2.h),

        // Payment modes
        GlobalText(
          text: 'Accepted Payment Modes',
          fontSize: 12.sp,
          fontWeight: FontWeight.w600,
        ),
        SizedBox(height: 2.h),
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
          height: 3.h,
        ),
        GlobalNormalButton(
          width: 100.0.w,
          onPressed: () {
            if (_isBasicDetailsComplete) {
              // Handle next button press
              if (_selectedTabIndex < 2) {
                setState(() {
                  _selectedTabIndex++;
                });
              } else {
                // Submit form
              }
            } else {
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(
                  content: Text('Please complete Basic Details first'),
                ),
              );
            }
          },
          text: 'Next ->',
        ),
      ],
    );
  }

  Widget _buildMapTextField({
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
              color: Colors.grey.shade400,
            ),
            Icon(
              Icons.keyboard_arrow_down,
              color: Colors.grey.shade600,
              size: 20,
            ),
          ],
        ),
      ),
    );
  }

  // Widget _buildGenderOption(String label, IconData iconData) {
  //   bool isSelected = _selectedGender == label;

  //   return Expanded(
  //     child: GestureDetector(
  //       onTap: () {
  //         setState(() {
  //           _selectedGender = label;
  //         });
  //       },
  //       child: Container(
  //         padding: EdgeInsets.symmetric(vertical: 1.h),
  //         decoration: BoxDecoration(
  //           color: isSelected ? const Color(0xFFF5EEFF) : Colors.white,
  //           borderRadius: BorderRadius.circular(8),
  //           border: Border.all(
  //             color: isSelected ? ThemeConstants.primary : Colors.grey.shade200,
  //           ),
  //         ),
  //         child: Center(
  //           child: Row(
  //             mainAxisAlignment: MainAxisAlignment.center,
  //             children: [
  //               Icon(
  //                 iconData,
  //                 size: 16,
  //                 color: isSelected ? ThemeConstants.primary : Colors.black,
  //               ),
  //               SizedBox(width: 1.w),
  //               GlobalText(
  //                 text: label,
  //                 fontSize: 10.sp,
  //                 fontWeight: FontWeight.w500,
  //                 color: isSelected ? ThemeConstants.primary : Colors.black,
  //               ),
  //             ],
  //           ),
  //         ),
  //       ),
  //     ),
  //   );
  // }

  Widget _buildGenderOption(
      String gender, IconData icon, String currentGender, bool readOnly) {
    final isSelected = currentGender.toLowerCase() == gender.toLowerCase();
    return Expanded(
      child: Container(
        // Removed GestureDetector to make it non-interactive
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
    );
  }
  // Widget _buildGenderOption(
  //     String gender, IconData icon, String currentGender) {
  //   final isSelected = currentGender.toLowerCase() ==
  //       gender.toLowerCase(); // Case insensitive comparison
  //   return Expanded(
  //     child: GestureDetector(
  //       onTap: () {
  //         setState(() {
  //           context.read<ProfileProvider>().setGenderFun = gender;
  //           _selectedGender = gender;
  //           context.read<apiProvider>().gender = gender; // Update apiProvider
  //         });
  //       },
  //       child: AnimatedContainer(
  //         // Added animation for smooth transition
  //         duration: const Duration(milliseconds: 200),
  //         height: 5.h,
  //         decoration: BoxDecoration(
  //           border: isSelected
  //               ? const GradientBoxBorder(
  //                   gradient: ThemeConstants.kAppGradient,
  //                   width: 1.5,
  //                 )
  //               : Border.all(
  //                   color: Colors.grey[300]!,
  //                   width: 1,
  //                 ),
  //           borderRadius: BorderRadius.circular(2.w),
  //           color: Colors.white,
  //         ),
  //         child: Row(
  //           mainAxisAlignment: MainAxisAlignment.center,
  //           children: [
  //             Icon(
  //               icon,
  //               size: 4.w,
  //               color: isSelected ? ThemeConstants.primary : Colors.black54,
  //             ),
  //             SizedBox(width: 1.w),
  //             GlobalText(
  //               text: gender,
  //               fontSize: 10.sp,
  //               color: isSelected ? ThemeConstants.primary : Colors.black54,
  //               fontWeight: isSelected ? FontWeight.w600 : FontWeight.normal,
  //             ),
  //           ],
  //         ),
  //       ),
  //     ),
  //   );
  // }

  Widget _buildEducationOption(String label) {
    return Expanded(
      // Rebuild when the selected education changes
      child: Consumer<RegisterQuickServiceProvider>(
        builder: (context, prov, _) {
          // “isSelected” if the provider’s education string equals this label
          final isSelected = prov.education == label;

          return GestureDetector(
            onTap: () {
              // Set the provider’s education to this label
              prov.educationFun = label;
            },
            child: Container(
              padding: EdgeInsets.symmetric(vertical: 1.h),
              decoration: BoxDecoration(
                color: isSelected ? const Color(0xFFF5EEFF) : Colors.white,
                borderRadius: BorderRadius.circular(8),
                border: Border.all(
                  color: isSelected
                      ? ThemeConstants.primary
                      : Colors.grey.shade200,
                ),
              ),
              child: Center(
                child: GlobalText(
                  text: label,
                  fontSize: 9.sp,
                  fontWeight: FontWeight.w500,
                  color: isSelected ? ThemeConstants.primary : Colors.black,
                ),
              ),
            ),
          );
        },
      ),
    );
  }

  // Widget _buildCheckboxOption(String label) {
  //   bool isSelected = _paymentModes.contains(label);

  //   return GestureDetector(
  //     onTap: () {
  //       setState(() {
  //         if (isSelected) {
  //           _paymentModes.remove(label);
  //         } else {
  //           _paymentModes.add(label);
  //         }
  //       });
  //     },
  //     child: Row(
  //       children: [
  //         Container(
  //           width: 5.w,
  //           height: 5.w,
  //           decoration: BoxDecoration(
  //             borderRadius: BorderRadius.circular(4),
  //             border: Border.all(
  //               color:
  //                   isSelected ? ThemeConstants.primary : Colors.grey.shade400,
  //             ),
  //             gradient: isSelected ? ThemeConstants.kAppGradient : null,
  //             color: isSelected ? null : Colors.white,
  //           ),
  //           child: isSelected
  //               ? Icon(
  //                   Icons.check,
  //                   size: 3.w,
  //                   color: Colors.white,
  //                 )
  //               : null,
  //         ),
  //         SizedBox(width: 2.w),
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
    // listen to provider for the current selection state
    final prov = context.watch<RegisterQuickServiceProvider>();
    final isSelected = prov.selectedPaymentModes.contains(label);

    return InkWell(
      onTap: () => prov.togglePaymentMode(label),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          // the standard Checkbox widget
          Checkbox(
            visualDensity: VisualDensity(horizontal: -3),
            value: isSelected,
            onChanged: (_) => prov.togglePaymentMode(label),
            activeColor: ThemeConstants.primary,
          ),

          // some horizontal spacing
          SizedBox(width: 2.w),

          // the label text
          GlobalText(
            text: label,
            fontSize: 10.sp,
            fontWeight: FontWeight.w500,
          ),
        ],
      ),
    );
  }

  // Time picker method
  Future<void> _selectTime(BuildContext context, bool isStartTime) async {
    final registerProvider =
        Provider.of<RegisterQuickServiceProvider>(context, listen: false);

    // Convert stored string time to TimeOfDay if exists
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
      // Format time as HH:mm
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

  // Languages selection dialog
  void _showLanguagesSelectionDialog() {
    final registerProvider =
        Provider.of<RegisterQuickServiceProvider>(context, listen: false);
    final tempSelectedLanguages =
        List<String>.from(registerProvider.selectedLanguages);

    showDialog(
      context: context,
      builder: (BuildContext context) {
        return StatefulBuilder(
          builder: (context, setDialogState) {
            return AlertDialog(
              title: const Text('Select Languages'),
              content: SizedBox(
                width: double.maxFinite,
                child: ListView.builder(
                  shrinkWrap: true,
                  itemCount: _availableLanguages.length,
                  itemBuilder: (context, index) {
                    final language = _availableLanguages[index];
                    final isSelected = tempSelectedLanguages.contains(language);

                    return CheckboxListTile(
                      title: Text(language),
                      value: isSelected,
                      activeColor: ThemeConstants.primary,
                      onChanged: (bool? value) {
                        setDialogState(() {
                          if (value == true) {
                            tempSelectedLanguages.add(language);
                          } else {
                            tempSelectedLanguages.remove(language);
                          }
                          print("selected langaguge $language");
                        });
                      },
                    );
                  },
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
                    // Update both provider and local state
                    registerProvider
                        .setSelectedLanguages(tempSelectedLanguages);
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

  void _showDaysSelectionDialog() {
    final registerProvider = context.read<RegisterQuickServiceProvider>();
    final tempIds = List<int>.from(registerProvider.selectedDayIds);
    // Create a list to store selected day titles
    final List<String> selectedDayTitles = [];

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
                                }
                              } else {
                                tempIds.remove(dayId);
                              }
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

//   void _showDaysSelectionDialog() {
//     showDialog(
//       context: context,
//       builder: (BuildContext context) {
//         return StatefulBuilder(
//           builder:
//               (BuildContext context, void Function(void Function()) mystate) {
//             return AlertDialog(
//               title: const Text('Select Availability Days'),
//               content: SizedBox(
//                 width: double.maxFinite,
//                 // Use Consumer<AvailabilityProvider> here
//                 child: Consumer<RegisterQuickServiceProvider>(
//                   builder: (context, availProv, _) {
//                     return ListView.builder(
//                       shrinkWrap: true,
//                       itemCount: availProv.getavailblityList.length,
//                       itemBuilder: (context, index) {
//                         final day = availProv.getavailblityList[index]['title'];
//                         final isSelected = _selectedDays.contains(day);

//                         return CheckboxListTile(
//                           title: Text(day),
//                           value: isSelected,
//                           activeColor: ThemeConstants.primary,
//                           onChanged: (bool? value) {
//                             mystate(() {
//                               if (value == true) {
//                                 _selectedDays.add(day);
//                               } else {
//                                 _selectedDays.remove(day);
//                               }
//                             });
//                             print("objects >> $_selectedDays");
//                           },
//                         );
//                       },
//                     );
//                   },
//                 ),
//               ),
//               actions: [
//                 TextButton(
//                   onPressed: () => Navigator.of(context).pop(),
//                   child: const Text(
//                     'Done',
//                     style: TextStyle(color: ThemeConstants.primary),
//                   ),
//                 ),
//               ],
//             );
//           },
//         );
//       },
//     );
//   }
// }
}
