import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_starter_kit/components/buttons/global_button2.dart';
import 'package:flutter_starter_kit/screens/HomeTutorialFormScreen/components/Home_textfeild_component.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'package:sizer/sizer.dart';

import '../../../components/text/text_widget.dart';
import '../../../constants/theme_constants.dart';
import '../../WorkExperienceScreen/components/common_textform_feild.dart';
import '../Providers/home_tutor_provider.dart';

class HomeTutoralScreenBody extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final tutorProvider = Provider.of<HomeTutorProvider>(context);
    final TextEditingController yourNameController = TextEditingController();
    final TextEditingController yourLocationController =
        TextEditingController();
    final TextEditingController subjectKnownController =
        TextEditingController();
    final TextEditingController timingsDataController = TextEditingController();
    return SingleChildScrollView(
      child: Padding(
        padding: EdgeInsets.symmetric(horizontal: 2.5.w, vertical: 2.1.h),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            TutorCommonTextFeild(
              initialValue: tutorProvider.enterName,
              controller: yourNameController,
              maxLines: 1,
              minLines: 1,
              hintText: "Enter Your name",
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
                  return 'Please enter your Name';
                }
                return null;
              },
              isErrorText: false,
              isErrorTextString: "Please enter your Name",
              keyboardPopType: TextInputType.text,
              icontap: () {},
              isicon: false,
              passwordicon: Icons.visibility,
              lablename: 'Enter Your name',
              isread: true,
              textCapitalization: TextCapitalization.sentences,
              onChangeVal: (value) async {
                tutorProvider.enterNameFun = value.toString();
              },
            ),
            SizedBox(
              height: 2.1.h,
            ),
            //grade level
            Consumer<HomeTutorProvider>(
              builder: (BuildContext context, restProvider, Widget? child) {
                return DropdownButtonFormField<String>(
                  value: restProvider.gradelevelType.isNotEmpty
                      ? restProvider.gradelevelType
                      : null,
                  items: restProvider.gradeLevelList.map((res) {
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
                      restProvider.setgradeTypeRes(value);
                    }
                  },
                  decoration: InputDecoration(
                    hintText: "Grade level",
                    labelText: "Grade level",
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
            SizedBox(
              height: 2.1.h,
            ),
            TutorCommonTextFeild(
              initialValue: tutorProvider.enterlocation,
              controller: yourLocationController,
              maxLines: 1,
              minLines: 1,
              hintText: "Location/Address",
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
                  return 'Please enter Location/Address';
                }
                return null;
              },
              isErrorText: false,
              isErrorTextString: "Please enter Location/Address",
              keyboardPopType: TextInputType.text,
              icontap: () {},
              isicon: false,
              passwordicon: Icons.visibility,
              lablename: 'Location/Address',
              isread: true,
              textCapitalization: TextCapitalization.sentences,
              onChangeVal: (value) async {
                tutorProvider.enterlocationFun = value.toString();
              },
            ),
            SizedBox(
              height: 2.1.h,
            ),
            TutorCommonTextFeild(
              initialValue: tutorProvider.enterSubjects,
              controller: subjectKnownController,
              maxLines: 1,
              minLines: 1,
              hintText: "Subjects known",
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
                  return 'Please enter subjects known';
                }
                return null;
              },
              isErrorText: false,
              isErrorTextString: "Please enter subjects known",
              keyboardPopType: TextInputType.text,
              icontap: () {},
              isicon: false,
              passwordicon: Icons.visibility,
              lablename: 'Subjects known',
              isread: true,
              textCapitalization: TextCapitalization.sentences,
              onChangeVal: (value) async {
                tutorProvider.enterSubjectsFun = value.toString();
              },
            ),
            SizedBox(
              height: 2.1.h,
            ),
            TutorCommonTextFeild(
              initialValue: tutorProvider.enterTimings,
              controller: timingsDataController,
              maxLines: 1,
              minLines: 1,
              hintText: "Timings",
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
                  return 'Please enter Timings';
                }
                return null;
              },
              isErrorText: false,
              isErrorTextString: "Please enter Timings",
              keyboardPopType: TextInputType.text,
              icontap: () {},
              isicon: false,
              passwordicon: Icons.visibility,
              lablename: 'Timings',
              isread: true,
              textCapitalization: TextCapitalization.sentences,
              onChangeVal: (value) async {
                tutorProvider.enterTimingsFun = value.toString();
              },
            ),
            SizedBox(
              height: 2.1.h,
            ),
            Consumer<HomeTutorProvider>(
              builder: (BuildContext context, modeProvider, Widget? child) {
                return DropdownButtonFormField<String>(
                  value: modeProvider.modesType.isNotEmpty
                      ? modeProvider.modesType
                      : null,
                  items: modeProvider.modesDataList.map((res) {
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
                      modeProvider.setModeTypeRes(value);
                    }
                  },
                  decoration: InputDecoration(
                    hintText: "Mode",
                    labelText: "Mode",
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
          ],
        ),
      ),
    );
  }
}
