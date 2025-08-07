import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_starter_kit/components/loaders/shimmer_loading.dart';
import 'package:form_searchable_dropdown/form_searchable_dropdown.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:multi_dropdown/multi_dropdown.dart';
import 'package:multi_select_flutter/multi_select_flutter.dart';
import 'package:provider/provider.dart';
import 'package:sizer/sizer.dart';

import '../../../components/buttons/global_button2.dart';
import '../../../components/text/text_widget.dart';
import '../../../constants/theme_constants.dart';
import '../../../providers/find_job_catgories_provider.dart';
import '../../../utils/helpers/twl.dart';
import '../../WorkExperienceScreen/components/common_textform_feild.dart';
import '../Providers/employer_Provider.dart';
import 'employer_custom_feilds.dart';

class JobDetailsForm extends StatefulWidget {
  const JobDetailsForm({super.key});

  @override
  State<JobDetailsForm> createState() => _JobDetailsFormState();
}

class _JobDetailsFormState extends State<JobDetailsForm> {
  List<SkillItem> _selectedSkills = [];

  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) async {
      await context
          .read<FindJobCatgoriesProvider>()
          .fetchFindJobCategories(context: context);
      if (_selectedSkills.isNotEmpty &&
          !context.read<EmployerProvider>().getfindSkillsList.any(
              (e) => _selectedSkills.any((s) => s.id == e['id'].toString()))) {
        // If none of the old selections exist in new list
        setState(() {
          _selectedSkills.clear();
        });
      }
    });
  }

  String? selectedCategoryId;
  String? selectedCategoryName;
  String? donation_type_selection;
  @override
  Widget build(BuildContext context) {
    final TextEditingController jobTitleController = TextEditingController();

    final TextEditingController locationController = TextEditingController();
    final TextEditingController optionalSKillsController =  TextEditingController();
    final TextEditingController minimumExperienceController =
        TextEditingController();
    final TextEditingController numberOfVacanciesController =
        TextEditingController();
    final TextEditingController expectedStartTimeController =
        TextEditingController();
    final TextEditingController expectedSalaryController =
        TextEditingController();
    final TextEditingController jobresponsibilitiesController =
        TextEditingController();
    final TextEditingController jobDescriptionController =
        TextEditingController();
    final TextEditingController jobDurationController = TextEditingController();
    final TextEditingController qualificationsController =
        TextEditingController();

    return Consumer<EmployerProvider>(builder: (context, provider, child) {
      return GestureDetector(
        onTap: () {
          FocusScope.of(context).unfocus(); // Dismiss the keyboard
        },
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Consumer<FindJobCatgoriesProvider>(
            //   builder: (BuildContext context, value, Widget? child) {
            //     if (value.isLoading) {
            //       return const Center(child: CircularProgressIndicator());
            //     }

            //     return DropdownButtonFormField<String>(
            //       isExpanded: true,
            //       autovalidateMode: AutovalidateMode.onUserInteraction,
            //       icon: const Icon(
            //         Icons.keyboard_arrow_down_outlined,
            //         color: Colors.black,
            //       ),
            //       value: value.categoryId, // This can be null
            //       hint: Text(
            //         'Select Category Type',
            //         style: GoogleFonts.inter(
            //           fontSize: 8.sp,
            //           color: Colors.black54,
            //           fontWeight: FontWeight.w500,
            //         ),
            //       ),
            //       items: value.getFindCategoryList
            //           .map<DropdownMenuItem<String>>((option) {
            //         return DropdownMenuItem<String>(
            //           value: option['id'].toString(),
            //           child: Text(
            //             option['name'] ?? '',
            //             style: GoogleFonts.montserrat(
            //               fontSize: 12,
            //               color: Colors.black,
            //               fontWeight: FontWeight.w600,
            //             ),
            //           ),
            //         );
            //       }).toList(),
            //       onChanged: (newValue) {
            //         value.setCategoryId(newValue);
            //         print("selection id: ${value.categoryId}");
            //       },
            //       decoration: InputDecoration(
            //         label: GlobalText(
            //           text: "Job Category",
            //           fontSize: 8.sp,
            //           color: ThemeConstants.greytext,
            //           fontWeight: FontWeight.w400,
            //         ),
            //         contentPadding: const EdgeInsets.symmetric(
            //             horizontal: 20, vertical: 10),
            //         floatingLabelBehavior: FloatingLabelBehavior.auto,
            //         enabled: true,
            //         border: OutlineInputBorder(
            //             borderRadius: BorderRadius.circular(7)),
            //         focusedBorder: OutlineInputBorder(
            //             borderRadius: BorderRadius.circular(7)),
            //       ),
            //       validator: (value) {
            //         if (value == null || value.isEmpty) {
            //           return 'Please select a category type';
            //         }
            //         return null;
            //       },
            //     );
            //   },
            // ),

            SizedBox(
              height: 2.1.h,
            ),
            Consumer<FindJobCatgoriesProvider>(
              builder: (BuildContext context, value, Widget? child) {
                if (value.isLoading) {
                  return const Center(child: CircularProgressIndicator());
                }

                return FormSearchableDropdown<String>(
                  inputDecoration: InputDecoration(
                    label: GlobalText(
                      text: "Job Category",
                      fontSize: 8.sp,
                      color: ThemeConstants.greytext,
                      fontWeight: FontWeight.w400,
                    ),
                    contentPadding: const EdgeInsets.symmetric(
                        horizontal: 20, vertical: 10),
                    floatingLabelBehavior: FloatingLabelBehavior.auto,
                    enabled: true,
                    border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(7)),
                    focusedBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(7)),
                    suffixIcon: const Icon(
                      Icons.keyboard_arrow_down_outlined,
                      color: Colors.black,
                    ),
                  ),
                  items: value.getFindCategoryList
                      .map((option) => option['name'].toString())
                      .toList(),
                  hintText: 'Select Category Type',
                  hintStyle: GoogleFonts.inter(
                    fontSize: 8.sp,
                    color: Colors.black54,
                    fontWeight: FontWeight.w500,
                  ),
                  onChanged: (selected) async {
                    if (selected != null) {
                      String? selectedId = value.getFindCategoryList
                          .firstWhere(
                              (element) => element['name'] == selected)['id']
                          .toString();
                      value.setCategoryId(selectedId);
                      print("selection id: ${value.categoryId}");

                      context
                          .read<EmployerProvider>()
                          .setSkillsCategoryId(value.categoryId.toString());
                      // Fetch skills based on the selected category

                      await context
                          .read<EmployerProvider>()
                          .GetSkillsByFindJobCategory();
                    }
                  },
                );
              },
            ),

            SizedBox(
              height: 2.1.h,
            ), // Consumer<FindJobCatgoriesProvider>(
            //   builder: (context, jobCategoriesProvider, child) {
            //     return GestureDetector(
            //       onTap: () {
            //         FocusScope.of(context).unfocus();
            //       },
            //       child: FormSearchableDropdown<String>(
            //         items: jobCategoriesProvider.isLoading
            //             ? []
            //             : jobCategoriesProvider.categoryNames,
            //         hintText: "Job categories",
            //         onChanged: (selected) {
            //           if (selected != null) {
            //             jobCategoriesProvider.setTitle(selected);
            //             print("object >> $selected");
            //           }
            //         },
            //       ),
            //     );
            //   },
            // ),

            // SizedBox(height: 2.h),
            EmployerCustomFeilds(
              initialValue: provider.jobTitle,
              controller: jobTitleController,
              maxLines: 1,
              minLines: 1,
              hintText: "Job Title",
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
                  return 'Please enter Job Title';
                }
                return null;
              },
              isErrorText: false,
              isErrorTextString: "Please enter Job Title",
              keyboardPopType: TextInputType.text,
              icontap: () {},
              isicon: false,
              passwordicon: Icons.visibility,
              lablename: 'Job Title',
              isread: true,
              textCapitalization: TextCapitalization.sentences,
              onChangeVal: (value) async {
                provider.setJobTitle = value.toString();
              },
            ),
            SizedBox(
              height: 2.1.h,
            ),

            // MultiDropdown<String>(
            //   // controller: locationController,
            //   items: locationItems,
            //   enabled: true,
            //   searchEnabled: true,
            //   chipDecoration: ChipDecoration(
            //       labelStyle: GoogleFonts.inter(
            //           fontSize: 9.sp,
            //           color: ThemeConstants.whiteBackgroundCLR,
            //           fontWeight: FontWeight.w500),
            //       backgroundColor: ThemeConstants.primary,
            //       wrap: true,
            //       spacing: 10,
            //       deleteIcon: Icon(
            //         Icons.clear,
            //         size: 2.1.h,
            //         color: ThemeConstants.whiteBackgroundCLR,
            //       )),
            //   fieldDecoration: FieldDecoration(
            //     showClearIcon: true,
            //     hintText: 'Job Locations (Multiple Allowed)',
            //     hintStyle: GoogleFonts.inter(
            //         fontSize: 9.sp,
            //         color: ThemeConstants.greytext,
            //         fontWeight: FontWeight.w500),
            //     border: OutlineInputBorder(
            //       borderRadius: BorderRadius.circular(6),
            //       borderSide: BorderSide(
            //           color: ThemeConstants.textFeildBorder, width: 0.2.w),
            //     ),
            //     focusedBorder: OutlineInputBorder(
            //       borderRadius: BorderRadius.circular(6),
            //       borderSide: BorderSide(
            //           color: ThemeConstants.textFeildBorder, width: 0.2.w),
            //     ),
            //   ),
            //   dropdownDecoration: const DropdownDecoration(
            //     maxHeight: 300,
            //     marginTop: 5,
            //   ),
            //   dropdownItemDecoration: const DropdownItemDecoration(
            //     selectedBackgroundColor: ThemeConstants.primary,
            //     selectedTextColor: ThemeConstants.whiteBackgroundCLR,
            //   ),
            //   validator: (value) {
            //     if (value == null || value.isEmpty) {
            //       return 'Please select at least one location';
            //     }
            //     return null;
            //   },
            //   onSelectionChange: (selectedItems) {
            //     selectedLocations = selectedItems;
            //     selectedLocationsString = selectedItems.join(", ");

            //     debugPrint("Selected Locations: $selectedLocationsString");
            //   },
            // ),
            EmployerCustomFeilds(
              initialValue: provider.multipleLocation,
              controller: locationController,
              maxLines: 1,
              minLines: 1,
              hintText: "Job Locations (Multiple Allowed)",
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
                  return 'Please enter job locations';
                }
                if (!value.contains(',')) {
                  return 'Separate multiple locations using commas';
                }
                return null;
              },
              isErrorText: false,
              isErrorTextString: "Please enter job locations",
              keyboardPopType: TextInputType.text,
              icontap: () {},
              isicon: false,
              passwordicon: Icons.visibility,
              lablename: 'Job Locations',
              isread: true,
              textCapitalization: TextCapitalization.sentences,
              onChangeVal: (value) async {
                provider.setmutipleLocation = value.toString();
              },
              // onChangeVal: (value) async {
              //   try {
              //     final raw = value?.toString() ?? "";
              //     final List<String> locationList = raw
              //         .split(',')
              //         .map((e) => e.trim())
              //         .where((e) => e.isNotEmpty)
              //         .toList();

              //     provider.setmutipleLocationList(locationList);
              //     print(
              //         "Parsed Locations: $locationList"); // ["Mumbai", "Pune"]
              //   } catch (e, stack) {
              //     debugPrint("Error parsing location input: $e\n$stack");
              //     provider.setmutipleLocationList([]);
              //   }
              // }
            ),
            SizedBox(
              height: 2.1.h,
            ),
            //minimum experience required
            EmployerCustomFeilds(
              initialValue: provider.minimumExperience,
              controller: minimumExperienceController,
              maxLines: 1,
              minLines: 1,
              hintText: "Minimum Experience Required",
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
                  return 'Please enter Minimum Experience';
                }
                return null;
              },
              isErrorText: false,
              isErrorTextString: "Please enter Minimum Experience",
              keyboardPopType: TextInputType.number,
              icontap: () {},
              isicon: false,
              passwordicon: Icons.visibility,
              lablename: 'Minimum Experience',
              isread: true,
              textCapitalization: TextCapitalization.sentences,
              onChangeVal: (value) async {
                provider.setMinimumExperience = value.toString();
              },
            ),
            SizedBox(
              height: 2.1.h,
            ),
            //number of vaccinces
            EmployerCustomFeilds(
              initialValue: provider.numberOfVacancies,
              controller: numberOfVacanciesController,
              maxLines: 1,
              minLines: 1,
              hintText: "Number of Vacancies",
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
                  return 'Please enter Number of Vacancies';
                }
                return null;
              },
              isErrorText: false,
              isErrorTextString: "Please enter Number of Vacancies",
              keyboardPopType: TextInputType.number,
              icontap: () {},
              isicon: false,
              passwordicon: Icons.visibility,
              lablename: 'Number of Vacancies',
              isread: true,
              textCapitalization: TextCapitalization.sentences,
              onChangeVal: (value) async {
                provider.setNumberOfVacancies = value.toString();
              },
            ),
            SizedBox(
              height: 2.1.h,
            ),
            EmployerCustomFeilds(
              initialValue: provider.jobDuration,
              controller: jobDurationController,
              maxLines: 1,
              minLines: 1,
              hintText: "Job Duration",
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
                  return 'Please enter Job Duration';
                }
                return null;
              },
              isErrorText: false,
              isErrorTextString: "Please enter Job Duration",
              keyboardPopType: TextInputType.text,
              icontap: () {},
              isicon: false,
              passwordicon: Icons.visibility,
              lablename: 'Job Duration',
              isread: true,
              textCapitalization: TextCapitalization.sentences,
              onChangeVal: (value) async {
                provider.setJobDuration = value.toString();
              },
            ),
            SizedBox(
              height: 2.1.h,
            ),
            //expeteced salary
            EmployerCustomFeilds(
              initialValue: provider.expectedStartTime,
              controller: expectedStartTimeController,
              maxLines: 1,
              minLines: 1,
              hintText: "Expected Start Time",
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
                  return 'Please enter Expected Start Time';
                }
                return null;
              },
              isErrorText: false,
              isErrorTextString: "Please enter Expected Start Time",
              keyboardPopType: TextInputType.text,
              icontap: () {},
              isicon: false,
              passwordicon: Icons.visibility,
              lablename: 'Expected Start Time',
              isread: true,
              textCapitalization: TextCapitalization.sentences,
              onChangeVal: (value) async {
                provider.setExpectedStartTime = value.toString();
              },
            ),
            SizedBox(
              height: 2.1.h,
            ),
            //salary

            EmployerCustomFeilds(
              initialValue: provider.expectedSalary,
              controller: expectedSalaryController,
              maxLines: 1,
              minLines: 1,
              hintText: "Salary (Optional)",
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
                  return 'Please enter Salary (Optional)';
                }
                return null;
              },
              isErrorText: false,
              isErrorTextString: "Please enter Salary (Optional)",
              keyboardPopType: TextInputType.text,
              icontap: () {},
              isicon: false,
              passwordicon: Icons.visibility,
              lablename: 'Salary (Optional)',
              isread: true,
              textCapitalization: TextCapitalization.sentences,
              onChangeVal: (value) async {
                provider.setExpectedSalary = value.toString();
              },
            ),
            SizedBox(
              height: 2.1.h,
            ),
            // required skills
            // Consumer<EmployerProvider>(
            //   builder: (BuildContext context, employProv, Widget? child) {
            //     if (employProv.getLoading) {
            //       return const Center(child: SmallLoader());
            //     }

            //     return FormSearchableDropdown<String>(
            //       inputDecoration: InputDecoration(
            //         label: GlobalText(
            //           text: "Required Skills",
            //           fontSize: 8.sp,
            //           color: ThemeConstants.greytext,
            //           fontWeight: FontWeight.w400,
            //         ),
            //         contentPadding: const EdgeInsets.symmetric(
            //             horizontal: 20, vertical: 10),
            //         floatingLabelBehavior: FloatingLabelBehavior.auto,
            //         enabled: true,
            //         border: OutlineInputBorder(
            //             borderRadius: BorderRadius.circular(7)),
            //         focusedBorder: OutlineInputBorder(
            //             borderRadius: BorderRadius.circular(7)),
            //         suffixIcon: const Icon(
            //           Icons.keyboard_arrow_down_outlined,
            //           color: Colors.black,
            //         ),
            //       ),
            //       items: employProv.getfindSkillsList
            //           .map((option) => option['name'].toString())
            //           .toList(),
            //       hintText: 'Select Skill Type',
            //       hintStyle: GoogleFonts.inter(
            //         fontSize: 8.sp,
            //         color: Colors.black54,
            //         fontWeight: FontWeight.w500,
            //       ),
            //       onChanged: (selected) {
            //         if (selected != null) {
            //           String? selectedId = employProv.getfindSkillsList
            //               .firstWhere(
            //                   (element) => element['name'] == selected)['id']
            //               .toString();
            //           employProv.setSkillsCategoryId(selectedId);
            //           print("selection id: ${employProv.skillcategoryId}");
            //         }
            //       },
            //     );
            //   },
            // ),

            Consumer<EmployerProvider>(
              builder: (context, employeprovider, child) {
                // Create updated list every time from provider
                List<SkillItem> skills = employeprovider.getfindSkillsList
                    .map((item) => SkillItem(
                          id: item['id'].toString(),
                          name: item['name'].toString(),
                        ))
                    .toList();

                return MultiSelectDialogField<SkillItem>(
                  items: skills
                      .map((skill) =>
                          MultiSelectItem<SkillItem>(skill, skill.name))
                      .toList(),
                  title: const Text("Select Skills"),
                  selectedColor: Colors.blue,

                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(7),
                    border: Border.all(
                      color: ThemeConstants.textFeildBorder,
                      width: 0.2.w,
                    ),
                  ),
                  buttonIcon: const Icon(
                    Icons.keyboard_arrow_down,
                    color: Colors.black,
                  ),
                  buttonText: Text(
                    _selectedSkills.isEmpty
                        ? "Select Skill Type"
                        : _selectedSkills
                            .map((e) => e.name)
                            .join(', '), // Show selected
                    style: GoogleFonts.inter(
                      fontSize: 8.sp,
                      color: Colors.black87,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                  searchable: true,
                  initialValue: _selectedSkills, // Keeps selections visible
                  onConfirm: (values) {
                    setState(() {
                      _selectedSkills = values;
                    });

                    // Extract IDs and send to provider
                    List<String> selectedIds =
                        values.map((skill) => skill.id).toList();
                    employeprovider.setSelectedSkills(selectedIds);

                    print("Selected IDs: $selectedIds");
                  },
                  chipDisplay: MultiSelectChipDisplay(
                    chipColor: Colors.blue.shade100,
                    textStyle: TextStyle(fontSize: 8.sp),
                    onTap: (value) {
                      setState(() {
                        _selectedSkills.remove(value);
                      });

                      // Update provider as well
                      List<String> updatedIds =
                          _selectedSkills.map((e) => e.id).toList();
                      employeprovider.setSelectedSkills(updatedIds);
                    },
                  ),
                );
              },
            ),
            SizedBox(
              height: 2.1.h,
            ),

            //optional skills
            EmployerCustomFeilds(
              initialValue: provider.optionalSkills,
              controller: optionalSKillsController,
              maxLines: 7,
              minLines: 5,
              hintText: "Optional SKills",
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
                  return 'Please enter Optional SKills';
                }
                return null;
              },
              isErrorText: false,
              isErrorTextString: "Please enter Optional SKills",
              keyboardPopType: TextInputType.text,
              icontap: () {},
              isicon: false,
              passwordicon: Icons.visibility,
              lablename: 'Optional SKills',
              isread: true,
              textCapitalization: TextCapitalization.sentences,
              onChangeVal: (value) async {
                provider.setJobResponsibilitiesFun = value.toString();
              },
            ),
            SizedBox(
              height: 2.1.h,
            ),
            Consumer<EmployerProvider>(
              builder: (BuildContext context, typeProv, Widget? child) {
                return DropdownButtonFormField<String>(
                  value: typeProv.jobtypeSelect.isNotEmpty
                      ? typeProv.jobtypeSelect
                      : null,
                  items: typeProv.jobTypesList.map((res) {
                    return DropdownMenuItem<String>(
                      value: res,
                      child: GlobalText(
                        text: res,
                        color: ThemeConstants.primary,
                        fontSize: 9.sp,
                        fontWeight: FontWeight.w500,
                      ),
                    );
                  }).toList(),
                  onChanged: (value) {
                    if (value != null) {
                      typeProv.setJobTypeFun(value);
                    }
                  },
                  decoration: InputDecoration(
                    hintText: "job type",
                    labelText: "job type",
                    hintStyle: GoogleFonts.inter(
                      textStyle: TextStyle(
                          color: ThemeConstants.hintTextColor,
                          fontSize: 9.sp,
                          fontWeight: FontWeight.w500),
                    ),
                    labelStyle: GoogleFonts.inter(
                      textStyle: TextStyle(
                          color: ThemeConstants.hintTextColor,
                          fontSize: 9.sp,
                          fontWeight: FontWeight.w500),
                    ),
                    filled: true,
                    fillColor: ThemeConstants.textFeildFillColor,
                    contentPadding: EdgeInsets.symmetric(
                      horizontal: 2.2.w,
                      vertical: 1.8.h,
                    ),
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(6),
                      borderSide: BorderSide(
                        color: ThemeConstants.textFeildBorder,
                        width: 0.2.w,
                      ),
                    ),
                    enabledBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(6),
                      borderSide: BorderSide(
                        color: ThemeConstants.textFeildBorder,
                        width: 0.2.w,
                      ),
                    ),
                    focusedBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(6),
                      borderSide: BorderSide(
                        color: ThemeConstants.textFeildBorder,
                        width: 0.2.w,
                      ),
                    ),
                  ),
                  icon: Icon(Icons.arrow_drop_down),
                );
              },
            ),

//work mode
            SizedBox(
              height: 2.1.h,
            ),
            Consumer<EmployerProvider>(
              builder: (BuildContext context, typeProv, Widget? child) {
                return DropdownButtonFormField<String>(
                  value: typeProv.workModeSelect.isNotEmpty
                      ? typeProv.workModeSelect
                      : null,
                  items: typeProv.workModeList.map((res) {
                    return DropdownMenuItem<String>(
                      value: res,
                      child: GlobalText(
                        text: res,
                        color: ThemeConstants.primary,
                        fontSize: 9.sp,
                        fontWeight: FontWeight.w500,
                      ),
                    );
                  }).toList(),
                  onChanged: (value) {
                    if (value != null) {
                      typeProv.setWorkModeFun(value);
                    }
                  },
                  decoration: InputDecoration(
                    hintText: "Work Mode",
                    labelText: "Work Mode",
                    hintStyle: GoogleFonts.inter(
                      textStyle: TextStyle(
                          color: ThemeConstants.hintTextColor,
                          fontSize: 9.sp,
                          fontWeight: FontWeight.w500),
                    ),
                    labelStyle: GoogleFonts.inter(
                      textStyle: TextStyle(
                          color: ThemeConstants.hintTextColor,
                          fontSize: 9.sp,
                          fontWeight: FontWeight.w500),
                    ),
                    filled: true,
                    fillColor: ThemeConstants.textFeildFillColor,
                    contentPadding: EdgeInsets.symmetric(
                      horizontal: 2.2.w,
                      vertical: 1.8.h,
                    ),
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(6),
                      borderSide: BorderSide(
                        color: ThemeConstants.textFeildBorder,
                        width: 0.2.w,
                      ),
                    ),
                    enabledBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(6),
                      borderSide: BorderSide(
                        color: ThemeConstants.textFeildBorder,
                        width: 0.2.w,
                      ),
                    ),
                    focusedBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(6),
                      borderSide: BorderSide(
                        color: ThemeConstants.textFeildBorder,
                        width: 0.2.w,
                      ),
                    ),
                  ),
                  icon: Icon(Icons.arrow_drop_down),
                );
              },
            ),

// responsbolities
            SizedBox(
              height: 2.1.h,
            ),
            EmployerCustomFeilds(
              initialValue: provider.jobResponsibilities,
              controller: jobresponsibilitiesController,
              maxLines: 7,
              minLines: 5,
              hintText: "job Responsibilities",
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
                  return 'Please enter Job Responsibilities';
                }
                return null;
              },
              isErrorText: false,
              isErrorTextString: "Please enter Job Responsibilities",
              keyboardPopType: TextInputType.text,
              icontap: () {},
              isicon: false,
              passwordicon: Icons.visibility,
              lablename: 'Job Responsibilities',
              isread: true,
              textCapitalization: TextCapitalization.sentences,
              onChangeVal: (value) async {
                provider.setJobResponsibilitiesFun = value.toString();
              },
            ),
            SizedBox(
              height: 2.1.h,
            ),

            EmployerCustomFeilds(
              initialValue: provider.qualifications,
              controller: qualificationsController,
              maxLines: 7,
              minLines: 5,
              hintText: "qualifications",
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
                  return 'Please enter qualifications';
                }
                return null;
              },
              isErrorText: false,
              isErrorTextString: "Please enter qualifications",
              keyboardPopType: TextInputType.text,
              icontap: () {},
              isicon: false,
              passwordicon: Icons.visibility,
              lablename: 'qualifications',
              isread: true,
              textCapitalization: TextCapitalization.sentences,
              onChangeVal: (value) async {
                provider.setqualificationsFun = value.toString();
              },
            ),
            SizedBox(
              height: 2.1.h,
            ),
            //job description
            EmployerCustomFeilds(
              initialValue: provider.jobDescription,
              controller: jobDescriptionController,
              maxLines: 7,
              minLines: 5,
              hintText: "Job Description",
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
                  return 'Please enter Job Description';
                }
                return null;
              },
              isErrorText: false,
              isErrorTextString: "Please enter Job Description",
              keyboardPopType: TextInputType.text,
              icontap: () {},
              isicon: false,
              passwordicon: Icons.visibility,
              lablename: 'Job Description',
              isread: true,
              textCapitalization: TextCapitalization.sentences,
              onChangeVal: (value) async {
                provider.setJobDescription = value.toString();
              },
            ),
            SizedBox(
              height: 3.1.h,
            ),
            GlobalNormalButton(
              text: 'Next',
              width: 90.w,
              height: 6.h,
              onPressed: () {
                if (provider.jobTitle.trim().isEmpty ||
                    provider.companyName.trim().isEmpty ||
                    provider.minimumExperience.trim().isEmpty ||
                    provider.numberOfVacancies.trim().isEmpty ||
                    provider.jobDuration.trim().isEmpty ||
                    provider.expectedStartTime.trim().isEmpty ||
                    provider.expectedSalary.trim().isEmpty ||
                    provider.jobDescription.trim().isEmpty) {
                  // Show Dialog if any field is empty
                  showDialog(
                    context: context,
                    builder: (context) => AlertDialog(
                      title: GlobalText(
                        text: "InComplete Form",
                        fontSize: 9.sp,
                        color: ThemeConstants.primary,
                        fontWeight: FontWeight.w500,
                      ),
                      content: GlobalText(
                        text: "Please fill in all fields before saving.",
                        fontSize: 9.sp,
                        color: ThemeConstants.callcolor,
                        fontWeight: FontWeight.w400,
                      ),
                      actions: [
                        TextButton(
                          onPressed: () => Navigator.of(context).pop(),
                          child: GlobalText(
                            text: "ok",
                            color: ThemeConstants.primaryColorDark,
                            fontSize: 9.sp,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ],
                    ),
                  );
                } else {
                  // All fields are filled
                  // Twl.navigateBack();
                  provider.setJobDetailsComplete(true);
                  provider.setSelectedIndex(2);
                }
              },
            ),
            // GlobalNormalButton(
            //   text: 'Next',
            //   width: 90.w,
            //   height: 6.h,
            //   onPressed: () {
            //     if (provider.jobTitle.trim().isEmpty ||
            //         provider.companyName.trim().isEmpty ||
            //         provider.minimumExperience.trim().isEmpty ||
            //         provider.numberOfVacancies.trim().isEmpty ||
            //         provider.jobDuration.trim().isEmpty ||
            //         provider.expectedStartTime.trim().isEmpty ||
            //         provider.expectedSalary.trim().isEmpty ||
            //         provider.requiredSkills.trim().isEmpty ||
            //         provider.jobDescription.trim().isEmpty) {
            //       // Show Dialog if any field is empty
            //       showDialog(
            //         context: context,
            //         builder: (context) => AlertDialog(
            //           title: GlobalText(
            //             text: "InComplete Form",
            //             fontSize: 9.sp,
            //             color: ThemeConstants.primary,
            //             fontWeight: FontWeight.w500,
            //           ),
            //           content: GlobalText(
            //             text: "Please fill in all fields before saving.",
            //             fontSize: 9.sp,
            //             color: ThemeConstants.callcolor,
            //             fontWeight: FontWeight.w400,
            //           ),
            //           actions: [
            //             TextButton(
            //               onPressed: () => Navigator.of(context).pop(),
            //               child: GlobalText(
            //                 text: "ok",
            //                 color: ThemeConstants.primaryColorDark,
            //                 fontSize: 9.sp,
            //                 fontWeight: FontWeight.w600,
            //               ),
            //             ),
            //           ],
            //         ),
            //       );
            //     } else {
            //       // All fields are filled
            //       Twl.navigateBack();
            //     }
            //     //  if (certificateKey.currentState!.validate()) {
            //     //     Twl.navigateBack();
            //     //   }
            //   },
            // ),
            SizedBox(
              height: 2.1.h,
            ),
          ],
        ),
      );
    });
  }
}

class SkillItem {
  final String id;
  final String name;

  SkillItem({required this.id, required this.name});
}
