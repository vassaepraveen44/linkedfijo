import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:multi_dropdown/multi_dropdown.dart';
import 'package:provider/provider.dart';
import 'package:sizer/sizer.dart';

import '../../../components/buttons/global_button2.dart';
import '../../../components/loaders/shimmer_loading.dart';
import '../../../components/text/text_widget.dart';
import '../../../constants/theme_constants.dart';
import '../../../utils/helpers/twl.dart';
import '../../WorkExperienceScreen/components/common_textform_feild.dart';
import '../Providers/employer_Provider.dart';
import 'employer_custom_feilds.dart';

class PerksComponentForm extends StatelessWidget {
  const PerksComponentForm({super.key});

  @override
  Widget build(BuildContext context) {
    List<String> selectedLocations = [];
    String selectedLocationsString = "";

    final List<DropdownItem<String>> perkLanguageItems = [
      DropdownItem(label: 'C', value: 'C'),
      DropdownItem(label: 'C++', value: 'C++'),
      DropdownItem(label: 'JAVA', value: 'JAVA'),
      DropdownItem(label: 'Dot NET', value: 'Dot NET'),
      DropdownItem(label: 'Python', value: 'Python'),
    ];
    final TextEditingController perksController = TextEditingController();
    final TextEditingController interviewLocationController =
        TextEditingController();
    final TextEditingController hrContactController = TextEditingController();
    return Consumer<EmployerProvider>(
      builder:
          (BuildContext context, EmployerProvider provider, Widget? child) {
        return GestureDetector(
          onTap: () => FocusScope.of(context).unfocus(),
          child: Column(
            children: [
              // perks
              EmployerCustomFeilds(
                initialValue: provider.perks,
                controller: perksController,
                maxLines: 1,
                minLines: 1,
                hintText: "Perks",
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
                    return 'Please enter Perks';
                  }
                  return null;
                },
                isErrorText: false,
                isErrorTextString: "Please enter Perks",
                keyboardPopType: TextInputType.text,
                icontap: () {},
                isicon: false,
                passwordicon: Icons.visibility,
                lablename: 'Perks',
                isread: true,
                textCapitalization: TextCapitalization.sentences,
                onChangeVal: (value) async {
                  provider.setPerks = value.toString();
                },
              ),
              SizedBox(height: 2.1.h),
              Consumer<EmployerProvider>(
                builder: (BuildContext context, perkProvider, Widget? child) {
                  return DropdownButtonFormField<String>(
                    value: perkProvider.modesapply.isNotEmpty
                        ? perkProvider.modesapply
                        : null,
                    items: perkProvider.modesofApplyList.map((res) {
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
                        perkProvider.setModeOfApplies(value);
                      }
                    },
                    decoration: InputDecoration(
                      hintText: "Mode of Apply",
                      labelText: "Mode of Apply",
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
              SizedBox(height: 2.1.h),
              //Interview Location
              // EmployerCustomFeilds(
              //   initialValue: provider.perkInterviewLocation,
              //   controller: interviewLocationController,
              //   maxLines: 1,
              //   minLines: 1,
              //   hintText: "Interview Location",
              //   isPassword: false,
              //   isSuffixPressed: () {},
              //   isObscureText: false,
              //   typeOfRed: <TextInputFormatter>[
              //     SingleSpaceFormatter(), // Custom formatter to allow only one middle space
              //     // FilteringTextInputFormatter.deny(RegExp(r'^\s')),
              //     // FilteringTextInputFormatter.allow(
              //     //     RegExp(r'[0-9\s]')), // Allow letters,

              //     // LengthLimitingTextInputFormatter(10),
              //   ],
              //   validator: (value) {
              //     if (value == null || value.isEmpty) {
              //       return 'Please enter Interview Location';
              //     }
              //     return null;
              //   },
              //   isErrorText: false,
              //   isErrorTextString: "Please enter Interview Location",
              //   keyboardPopType: TextInputType.text,
              //   icontap: () {},
              //   isicon: false,
              //   passwordicon: Icons.visibility,
              //   lablename: 'Interview Location',
              //   isread: true,
              //   textCapitalization: TextCapitalization.sentences,
              //   onChangeVal: (value) async {
              //     provider.setPerkInterviewLocation = value.toString();
              //   },
              // ),
              // SizedBox(height: 2.1.h),

              //hr contact
              EmployerCustomFeilds(
                initialValue: provider.hrContactNumber,
                controller: hrContactController,
                maxLines: 1,
                minLines: 1,
                hintText: "HR contact",
                isPassword: false,
                isSuffixPressed: () {},
                isObscureText: false,
                typeOfRed: <TextInputFormatter>[
                  SingleSpaceFormatter(), // Custom formatter to allow only one middle space
                  // FilteringTextInputFormatter.deny(RegExp(r'^\s')),
                  // FilteringTextInputFormatter.allow(
                  //     RegExp(r'[0-9\s]')), // Allow letters,

                  LengthLimitingTextInputFormatter(10),
                ],
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'Please enter HR contact';
                  }
                  return null;
                },
                isErrorText: false,
                isErrorTextString: "Please enter HR contact",
                keyboardPopType: TextInputType.number,
                icontap: () {},
                isicon: false,
                passwordicon: Icons.visibility,
                lablename: 'HR contact',
                isread: true,
                textCapitalization: TextCapitalization.sentences,
                onChangeVal: (value) async {
                  provider.setHrContactNumber = value.toString();
                },
              ),
              SizedBox(height: 28.1.h),
              provider.getLoading
                  ? Center(child: SmallLoader())
                  : GlobalNormalButton(
                      text: 'Submit',
                      width: 90.w,
                      height: 6.h,
                      onPressed: () {
                        if (provider.perks.trim().isEmpty ||
                            provider.hrContactNumber.trim().isEmpty) {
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
                                text:
                                    "Please fill in all fields before submitting.",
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
                        } else {
                          provider.setPerksComplete(true);
                          // Handle final submission
                          provider.RegisterEmployer(context);
                        }
                      })
              // GlobalNormalButton(
              //   text: 'Next',
              //   width: 90.w,
              //   height: 6.h,
              //   onPressed: () {
              //     if (provider.perks.trim().isEmpty ||
              //         provider.perkInterviewLocation.trim().isEmpty ||
              //         provider.hrContactNumber.trim().isEmpty) {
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
              // SizedBox(
              //   height: 2.1.h,
              // ),
            ],
          ),
        );
      },
    );
  }
}
