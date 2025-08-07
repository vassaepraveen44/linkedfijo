import 'package:animated_custom_dropdown/custom_dropdown.dart'
    as animated_dropdown;
import 'package:animated_custom_dropdown/custom_dropdown.dart';
import 'package:multi_dropdown/multi_dropdown.dart' as multi_dropdown;
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_starter_kit/components/buttons/global_button2.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:multi_dropdown/multi_dropdown.dart';
import 'package:provider/provider.dart';
import 'package:sizer/sizer.dart';

import '../../../components/text/text_widget.dart';
import '../../../constants/theme_constants.dart';
import '../../../utils/helpers/twl.dart';
import '../../WorkExperienceScreen/components/common_textform_feild.dart';
import '../Provider/job_prefrence_provider.dart';
import '../Provider/work_experinece_provider.dart';
import 'skills_component.dart';

class JobPreferenceComponent extends StatefulWidget {
  const JobPreferenceComponent({super.key});

  @override
  State<JobPreferenceComponent> createState() => _JobPreferenceComponentState();
}

class _JobPreferenceComponentState extends State<JobPreferenceComponent> {
  TextEditingController preferJobController = TextEditingController();
  TextEditingController expectedSalaryController = TextEditingController();
  TextEditingController noticePeriodController = TextEditingController();

  final GlobalKey<FormState> refrenceKey = GlobalKey<FormState>();

  String? jobTyper;

  final List<String> jobTypesList = [
    'Flutter Developer',
    'Andriod Developer',
    'PHP Developer',
    'React JS Developer'
  ];

  String? preferLocation;

  final multi_dropdown.MultiSelectController<String> locationController =
      multi_dropdown.MultiSelectController<String>();

  List<String> selectedLocations = [];
  String selectedLocationsString = "";

  final List<DropdownItem<String>> locationItems = [
    DropdownItem(label: 'Delhi', value: 'Delhi'),
    DropdownItem(label: 'Mumbai', value: 'Mumbai'),
    DropdownItem(label: 'Bengaluru', value: 'Bengaluru'),
    DropdownItem(label: 'Hyderabad', value: 'Hyderabad'),
    DropdownItem(label: 'Chennai', value: 'Chennai'),
    DropdownItem(label: 'Kolkata', value: 'Kolkata'),
    DropdownItem(label: 'Pune', value: 'Pune'),
    DropdownItem(label: 'Ahmedabad', value: 'Ahmedabad'),
  ];

  @override
  Widget build(BuildContext context) {
    final jobprovider = context.read<JobPrefrenceProvider>();
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 2.5.w, vertical: 2.1.h),
      child: Column(
        children: [
          JobCommonTextFeild(
            initialValue: jobprovider.preferJobRole,
            controller: preferJobController,
            maxLines: 1,
            minLines: 1,
            hintText: "Preferred Job Role",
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
                return 'Please enter Preferred Job Role';
              }
              return null;
            },
            isErrorText: false,
            isErrorTextString: "Please enter Preferred Job Role",
            keyboardPopType: TextInputType.text,
            icontap: () {},
            isicon: false,
            passwordicon: Icons.visibility,
            lablename: '',
            isread: true,
            textCapitalization: TextCapitalization.sentences,
            onChangeVal: (value) {
              jobprovider.preferJobRoleFun = value.toString();
            },
          ),
          SizedBox(
            height: 2.1.h,
          ),
          CustomDropdown<String>(
            hintText: 'Job type',
            items: jobTypesList,
            initialItem: jobprovider.jobtypeName.isEmpty
                ? null
                : jobprovider.jobtypeName,
            onChanged: (value) {
              setState(() => jobTyper = value);
              jobprovider.jobtypeFun = value.toString();
            },
            decoration: CustomDropdownDecoration(
              listItemStyle: GoogleFonts.inter(
                textStyle: TextStyle(
                    color: ThemeConstants.blackColor,
                    fontSize: 9.sp,
                    fontWeight: FontWeight.w500),
              ),
              closedFillColor: ThemeConstants.textFeildFillColor,
              closedBorder: Border.all(
                color: ThemeConstants.textFeildBorder,
                width: 0.2.w,
              ),
              closedBorderRadius: BorderRadius.circular(6),

              hintStyle: GoogleFonts.inter(
                textStyle: TextStyle(
                    color: ThemeConstants.backgroundColorDark,
                    fontSize: 9.sp,
                    fontWeight: FontWeight.w500),
              ),
              // increase line height to add vertical spacing above/below error text
              errorStyle: TextStyle(
                color: Colors.red,
                fontSize: 8.sp,
                height: 1.5,

                // <-- this multiplier adds gap
              ),
            ),
            validator: (value) {
              if (value == null || value.isEmpty) {
                return 'Please select Job type';
              }
              return null;
            },
          ),
          SizedBox(
            height: 2.1.h,
          ),
          MultiDropdown<String>(
            controller: locationController,
            items: locationItems,
            enabled: true,
            searchEnabled: true,
            chipDecoration: ChipDecoration(
                labelStyle: GoogleFonts.inter(
                    fontSize: 9.sp,
                    color: ThemeConstants.whiteBackgroundCLR,
                    fontWeight: FontWeight.w500),
                backgroundColor: ThemeConstants.primary,
                wrap: true,
                spacing: 10,
                deleteIcon: Icon(
                  Icons.clear,
                  size: 2.1.h,
                  color: ThemeConstants.whiteBackgroundCLR,
                )),
            fieldDecoration: FieldDecoration(
              showClearIcon: true,
              hintText: 'Select your preferred locations',
              hintStyle: GoogleFonts.inter(
                  fontSize: 9.sp,
                  color: ThemeConstants.greytext,
                  fontWeight: FontWeight.w500),
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(6),
                borderSide: BorderSide(
                    color: ThemeConstants.textFeildBorder, width: 0.2.w),
              ),
              focusedBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(6),
                borderSide: BorderSide(
                    color: ThemeConstants.textFeildBorder, width: 0.2.w),
              ),
            ),
            dropdownDecoration: DropdownDecoration(
              maxHeight: 300,
              marginTop: 5,
            ),
            dropdownItemDecoration: const DropdownItemDecoration(
              selectedBackgroundColor: ThemeConstants.primary,
              selectedTextColor: ThemeConstants.whiteBackgroundCLR,
            ),
            validator: (value) {
              if (value == null || value.isEmpty) {
                return 'Please select at least one location';
              }
              return null;
            },
            onSelectionChange: (selectedItems) {
              selectedLocations = selectedItems;
              selectedLocationsString = selectedItems.join(", ");

              debugPrint("Selected Locations: $selectedLocationsString");
            },
          ),
          SizedBox(
            height: 2.1.h,
          ),
          JobCommonTextFeild(
            initialValue: jobprovider.expectSalary,
            controller: expectedSalaryController,
            maxLines: 1,
            minLines: 1,
            hintText: "Expected Salary",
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
                return 'Please enter Expected Salary';
              }
              return null;
            },
            isErrorText: false,
            isErrorTextString: "Please enter Expected Salary",
            keyboardPopType: TextInputType.text,
            icontap: () {},
            isicon: false,
            passwordicon: Icons.visibility,
            lablename: '',
            isread: true,
            textCapitalization: TextCapitalization.sentences,
            onChangeVal: (value) {
              jobprovider.expectedFun = value.toString();
            },
          ),
          SizedBox(
            height: 2.1.h,
          ),
          JobCommonTextFeild(
            initialValue: jobprovider.noticePeriod,
            controller: noticePeriodController,
            maxLines: 1,
            minLines: 1,
            hintText: "Notice period",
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
                return 'Please enter Notice period';
              }
              return null;
            },
            isErrorText: false,
            isErrorTextString: "Please enter Notice period",
            keyboardPopType: TextInputType.text,
            icontap: () {},
            isicon: false,
            passwordicon: Icons.visibility,
            lablename: '',
            isread: true,
            textCapitalization: TextCapitalization.sentences,
            onChangeVal: (value) {
              jobprovider.noticePeriodFun = value.toString();
            },
          ),
          SizedBox(
            height: 2.1.h,
          ),
          GlobalNormalButton(
              width: 62.1.w,
              text: "Save",
              onPressed: () {
                if (jobprovider.preferJobRole.trim().isEmpty ||
                    jobprovider.jobtypeName.trim().isEmpty ||
                    selectedLocationsString.trim().isEmpty ||
                    jobprovider.expectSalary.trim().isEmpty ||
                    jobprovider.noticePeriod.trim().isEmpty) {
                  showDialog(
                    context: context,
                    builder: (context) => AlertDialog(
                      title: GlobalText(
                        text: "Incomplete Form",
                        fontSize: 9.sp,
                        color: ThemeConstants.primary,
                        fontWeight: FontWeight.w500,
                      ),
                      content: GlobalText(
                        text: "Please select at least one role before saving.",
                        fontSize: 9.sp,
                        color: ThemeConstants.callcolor,
                        fontWeight: FontWeight.w400,
                      ),
                      actions: [
                        TextButton(
                          onPressed: () => Navigator.of(context).pop(),
                          child: GlobalText(
                            text: "OK",
                            color: ThemeConstants.primaryColorDark,
                            fontSize: 9.sp,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ],
                    ),
                  );
                  return;
                } else {
                  Twl.navigateBack();
                }

                // if (refrenceKey.currentState!.validate()) {
                //   Twl.navigateBack();
                // }
              })
        ],
      ),
    );
  }
}

class UserLocations {
  final String name;
  final int id;

  UserLocations({required this.name, required this.id});

  @override
  String toString() {
    return 'User(name: $name, id: $id)';
  }
}
