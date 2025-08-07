import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_starter_kit/screens/JobSeekerDetailsScreen/Provider/job_seeker_provider.dart';
import 'package:provider/provider.dart';
import 'package:sizer/sizer.dart';

import '../../../components/buttons/global_button2.dart';
import '../../../components/text/text_widget.dart';
import '../../../constants/theme_constants.dart';
import '../../../utils/helpers/twl.dart';
import '../../WorkExperienceScreen/components/common_textform_feild.dart';
import 'job_seeker_form_feild.dart';

class PersonalInfoComponent extends StatelessWidget {
  const PersonalInfoComponent({super.key});

  @override
  Widget build(BuildContext context) {
    final TextEditingController personalNameController =
        TextEditingController();
    final TextEditingController personalEmailController =
        TextEditingController();
    final TextEditingController dateOfBirthController = TextEditingController();
    final TextEditingController martitalStatusController =
        TextEditingController();
    final TextEditingController langugesKnownController =
        TextEditingController();
    final TextEditingController addressController = TextEditingController();
    return Consumer<JobSeekerProvider>(
      builder: (BuildContext context, jobseekProvider, Widget? child) {
        return GestureDetector(
          onTap: () {
            FocusScope.of(context).unfocus(); // Dismiss the keyboard
          },
          child: Column(children: [
            JobSeekerFormFeild(
              initialValue: jobseekProvider.getName,
              controller: personalNameController,
              maxLines: 1,
              minLines: 1,
              hintText: "Name",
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
                  return 'Please enter Name';
                }
                return null;
              },
              isErrorText: false,
              isErrorTextString: "Please enter Name",
              keyboardPopType: TextInputType.text,
              icontap: () {},
              isicon: false,
              passwordicon: Icons.visibility,
              lablename: 'Name',
              isread: true,
              textCapitalization: TextCapitalization.sentences,
              onChangeVal: (value) async {
                jobseekProvider.setName = value.toString();
              },
            ),
            SizedBox(
              height: 2.h,
            ),
            JobSeekerFormFeild(
              initialValue: jobseekProvider.getEmail,
              controller: personalEmailController,
              maxLines: 1,
              minLines: 1,
              hintText: "Email",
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
                  return 'Please enter Email';
                }
                return null;
              },
              isErrorText: false,
              isErrorTextString: "Please enter Email",
              keyboardPopType: TextInputType.emailAddress,
              icontap: () {},
              isicon: false,
              passwordicon: Icons.visibility,
              lablename: 'Email',
              isread: true,
              textCapitalization: TextCapitalization.sentences,
              onChangeVal: (value) async {
                jobseekProvider.setEmail = value.toString();
              },
            ),
            SizedBox(
              height: 2.h,
            ),
            JobSeekerFormFeild(
              initialValue: jobseekProvider.getDateOfBirth,
              controller: dateOfBirthController,
              maxLines: 1,
              minLines: 1,
              hintText: "Date of Birth",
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
                  return 'Please enter date of birth';
                }
                return null;
              },
              isErrorText: false,
              isErrorTextString: "Please enter date of birth",
              keyboardPopType: TextInputType.text,
              icontap: () {},
              isicon: false,
              passwordicon: Icons.visibility,
              lablename: 'Date of Birth',
              isread: true,
              textCapitalization: TextCapitalization.sentences,
              onChangeVal: (value) async {
                jobseekProvider.setDateOfBirth = value.toString();
              },
            ),
            SizedBox(
              height: 2.h,
            ),

            //Marital Status
            JobSeekerFormFeild(
              initialValue: jobseekProvider.getMaritalStatus,
              controller: martitalStatusController,
              maxLines: 1,
              minLines: 1,
              hintText: "Marital Status",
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
                  return 'Please enter Marital Status';
                }
                return null;
              },
              isErrorText: false,
              isErrorTextString: "Please enter Marital Status",
              keyboardPopType: TextInputType.text,
              icontap: () {},
              isicon: false,
              passwordicon: Icons.visibility,
              lablename: 'Marital Status',
              isread: true,
              textCapitalization: TextCapitalization.sentences,
              onChangeVal: (value) async {
                jobseekProvider.setMaritalStatus = value.toString();
              },
            ),
            SizedBox(
              height: 2.h,
            ),
            //langauges known
            JobSeekerFormFeild(
              initialValue: jobseekProvider.getLanguagesKnown,
              controller: langugesKnownController,
              maxLines: 1,
              minLines: 1,
              hintText: "Languages Known",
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
                  return 'Please enter Languages Known';
                }
                return null;
              },
              isErrorText: false,
              isErrorTextString: "Please enter Languages Known",
              keyboardPopType: TextInputType.text,
              icontap: () {},
              isicon: false,
              passwordicon: Icons.visibility,
              lablename: 'Languages Known',
              isread: true,
              textCapitalization: TextCapitalization.sentences,
              onChangeVal: (value) async {
                jobseekProvider.setLanguagesKnown = value.toString();
              },
            ),
            SizedBox(
              height: 2.h,
            ),
            //address
            JobSeekerFormFeild(
              initialValue: jobseekProvider.getAddress,
              controller: addressController,
              maxLines: 1,
              minLines: 1,
              hintText: "Address",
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
                  return 'Please enter Address';
                }
                return null;
              },
              isErrorText: false,
              isErrorTextString: "Please enter Address",
              keyboardPopType: TextInputType.text,
              icontap: () {},
              isicon: false,
              passwordicon: Icons.visibility,
              lablename: 'Address',
              isread: true,
              textCapitalization: TextCapitalization.sentences,
              onChangeVal: (value) async {
                jobseekProvider.setAddress = value.toString();
              },
            ),
            // Add at the bottom of the Column in build method
            SizedBox(height: 2.h),
            GlobalNormalButton(
              text: 'Next',
              width: 90.w,
              height: 6.h,
              onPressed: () {
                if (jobseekProvider.getName.isEmpty &&
                    jobseekProvider.getEmail.isEmpty &&
                    jobseekProvider.getDateOfBirth.isEmpty) {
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
                        text: "Please fill in all fields before proceeding.",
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
                  jobseekProvider.setPersonalInfoComplete(true);
                  jobseekProvider.setSelectedIndex(1);
                }
              },
            ),

            // GlobalNormalButton(
            // text: 'Next',
            // width: 90.w,
            // height: 6.h,
            // onPressed: () {
            // if (jobseekProvider.getName.isNotEmpty &&
            // jobseekProvider.getEmail.isNotEmpty &&
            // jobseekProvider.getDateOfBirth.isNotEmpty) {
            // jobseekProvider.setPersonalInfoComplete(true);
            // jobseekProvider.setSelectedIndex(1);
            // } else {
            // ScaffoldMessenger.of(context).showSnackBar(
            // const SnackBar(
            // content: Text('Please fill all Personal Info fields'),
            // ),
            // );
            // }
            // },
            // ),
          ]),
        );
      },
    );
  }
}
