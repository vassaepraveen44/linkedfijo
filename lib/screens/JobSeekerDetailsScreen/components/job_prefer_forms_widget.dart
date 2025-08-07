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

class JobPreferFormsWidget extends StatelessWidget {
  const JobPreferFormsWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Consumer<JobSeekerProvider>(
      builder: (BuildContext context, jobseekProvider, Widget? child) {
        return Column(
          children: [
            //prefred loaction
            JobSeekerFormFeild(
              initialValue: jobseekProvider.getPreferredLocation,
              maxLines: 1,
              minLines: 1,
              hintText: "Preferred Location",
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
                  return 'Please enter Preferred Location';
                }
                return null;
              },
              isErrorText: false,
              isErrorTextString: "Please enter Preferred Location",
              keyboardPopType: TextInputType.text,
              icontap: () {},
              isicon: false,
              passwordicon: Icons.visibility,
              lablename: 'Preferred Location',
              isread: true,
              textCapitalization: TextCapitalization.sentences,
              onChangeVal: (value) async {
                jobseekProvider.setPreferredLocation = value.toString();
              },
            ),
            SizedBox(
              height: 2.h,
            ),

            // prefred employeement type
            JobSeekerFormFeild(
              initialValue: jobseekProvider.getPreferredEmploymentType,
              maxLines: 1,
              minLines: 1,
              hintText: "Preferred Employment Type",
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
                  return 'Please enter Preferred Employment Type';
                }
                return null;
              },
              isErrorText: false,
              isErrorTextString: "Please enter Preferred Employment Type",
              keyboardPopType: TextInputType.text,
              icontap: () {},
              isicon: false,
              passwordicon: Icons.visibility,
              lablename: 'Preferred Employment Type',
              isread: true,
              textCapitalization: TextCapitalization.sentences,
              onChangeVal: (value) async {
                jobseekProvider.setPreferredEmploymentType = value.toString();
              },
            ),
            SizedBox(
              height: 2.h,
            ),

            //prefered to job type
            JobSeekerFormFeild(
              initialValue: jobseekProvider.getPreferredJobType,
              maxLines: 1,
              minLines: 1,
              hintText: "Preferred Job Type",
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
                  return 'Please enter Preferred Job Type';
                }
                return null;
              },
              isErrorText: false,
              isErrorTextString: "Please enter Preferred Job Type",
              keyboardPopType: TextInputType.text,
              icontap: () {},
              isicon: false,
              passwordicon: Icons.visibility,
              lablename: 'Preferred Job Type',
              isread: true,
              textCapitalization: TextCapitalization.sentences,
              onChangeVal: (value) async {
                jobseekProvider.setPreferredJobType = value.toString();
              },
            ),
            SizedBox(
              height: 2.h,
            ),
            //Preferred Shift
            JobSeekerFormFeild(
              initialValue: jobseekProvider.getPreferredShift,
              maxLines: 1,
              minLines: 1,
              hintText: "Preferred Shift",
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
                  return 'Please enter Preferred Shift';
                }
                return null;
              },
              isErrorText: false,
              isErrorTextString: "Please enter Preferred Shift",
              keyboardPopType: TextInputType.text,
              icontap: () {},
              isicon: false,
              passwordicon: Icons.visibility,
              lablename: 'Preferred Shift',
              isread: true,
              textCapitalization: TextCapitalization.sentences,
              onChangeVal: (value) async {
                jobseekProvider.setPreferredShift = value.toString();
              },
            ),

            //Availability
            SizedBox(
              height: 2.h,
            ),
            JobSeekerFormFeild(
              initialValue: jobseekProvider.getAvailability,
              maxLines: 1,
              minLines: 1,
              hintText: "Availability",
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
                  return 'Please enter Availability';
                }
                return null;
              },
              isErrorText: false,
              isErrorTextString: "Please enter Availability",
              keyboardPopType: TextInputType.text,
              icontap: () {},
              isicon: false,
              passwordicon: Icons.visibility,
              lablename: 'Availability',
              isread: true,
              textCapitalization: TextCapitalization.sentences,
              onChangeVal: (value) async {
                jobseekProvider.setAvailability = value.toString();
              },
            ),
            // Add at the bottom of the Column in build method
            SizedBox(height: 2.h),
            GlobalNormalButton(
              text: 'Next',
              width: 90.w,
              height: 6.h,
              onPressed: () {
                if (jobseekProvider.getPreferredLocation.isEmpty && 
                    jobseekProvider.getPreferredEmploymentType.isEmpty &&
                    jobseekProvider.getPreferredJobType.isEmpty) {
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
                  jobseekProvider.setJobPreferencesComplete(true);
                  jobseekProvider.setSelectedIndex(2);
                }
              },
            ),
            // GlobalNormalButton(
            //   text: 'Next',
            //   width: 90.w,
            //   height: 6.h,
            //   onPressed: () {
            //     if (jobseekProvider.getPreferredLocation.isNotEmpty &&
            //         jobseekProvider.getPreferredEmploymentType.isNotEmpty &&
            //         jobseekProvider.getPreferredJobType.isNotEmpty) {
            //       jobseekProvider.setJobPreferencesComplete(true);
            //       jobseekProvider.setSelectedIndex(2);
            //     } else {
            //       ScaffoldMessenger.of(context).showSnackBar(
            //         const SnackBar(
            //           content: Text('Please fill all Job Preference fields'),
            //         ),
            //       );
            //     }
            //   },
            // ),
          ],
        );
      },
    );
  }
}
