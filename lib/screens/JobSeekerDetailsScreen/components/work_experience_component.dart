import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_pdfview/flutter_pdfview.dart';
import 'package:flutter_starter_kit/screens/JobSeekerDetailsScreen/Provider/job_seeker_provider.dart';
import 'package:gradient_borders/gradient_borders.dart';
import 'package:provider/provider.dart';
import 'package:sizer/sizer.dart';

import '../../../components/buttons/global_button2.dart';
import '../../../components/text/gradient_text_widget.dart';
import '../../../components/text/text_widget.dart';
import '../../../constants/theme_constants.dart';
import '../../../utils/helpers/twl.dart';
import '../../JobFilledScreen/components/resume_card.dart';
import '../../WorkExperienceScreen/components/common_textform_feild.dart';
import '../Provider/job_seeker_resume_provider.dart';
import 'job_seeker_form_feild.dart';

class WorkExperienceComponent extends StatelessWidget {
  const WorkExperienceComponent({super.key});

  @override
  Widget build(BuildContext context) {
    //  final resumeUploadProvider =
    //     Provider.of<ResumeDocumentUploadProvider>(context);
    // final fileNameUpload = resumeUploadProvider.resumeDocFile;
    return Consumer<JobSeekerProvider>(
      builder: (BuildContext context, jobseekProvider, Widget? child) {
        final resumeUploadProvider =
            Provider.of<JobSeekerResumeProvider>(context);
        final fileNameUpload = resumeUploadProvider.resumeDocFile;
        // JobSeekerResumeProvider
        return Column(
          children: [
//Total Work Experience
            JobSeekerFormFeild(
              initialValue: jobseekProvider.getTotalWorkExperience,
              maxLines: 1,
              minLines: 1,
              hintText: "Total Work Experience",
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
                  return 'Please enter Total Work Experience';
                }
                return null;
              },
              isErrorText: false,
              isErrorTextString: "Please enter Total Work Experience",
              keyboardPopType: TextInputType.text,
              icontap: () {},
              isicon: false,
              passwordicon: Icons.visibility,
              lablename: 'Total Work Experience',
              isread: true,
              textCapitalization: TextCapitalization.sentences,
              onChangeVal: (value) async {
                jobseekProvider.setTotalWorkExperience = value.toString();
              },
            ),
            SizedBox(
              height: 2.h,
            ),
            //skills
            JobSeekerFormFeild(
              initialValue: jobseekProvider.getSkills,
              maxLines: 1,
              minLines: 1,
              hintText: "Skills",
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
                  return 'Please enter Skills';
                }
                return null;
              },
              isErrorText: false,
              isErrorTextString: "Please enter Skills",
              keyboardPopType: TextInputType.text,
              icontap: () {},
              isicon: false,
              passwordicon: Icons.visibility,
              lablename: 'Skills',
              isread: true,
              textCapitalization: TextCapitalization.sentences,
              onChangeVal: (value) async {
                jobseekProvider.setSkills = value.toString();
              },
            ),

            // eduaction background
            SizedBox(
              height: 2.h,
            ),

            JobSeekerFormFeild(
              initialValue: jobseekProvider.getEducationBackground,
              maxLines: 1,
              minLines: 1,
              hintText: "Education Background",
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
                  return 'Please enter Educational Background';
                }
                return null;
              },
              isErrorText: false,
              isErrorTextString: "Please enter Educational Background",
              keyboardPopType: TextInputType.text,
              icontap: () {},
              isicon: false,
              passwordicon: Icons.visibility,
              lablename: 'Educational Background',
              isread: true,
              textCapitalization: TextCapitalization.sentences,
              onChangeVal: (value) async {
                jobseekProvider.setEducationBackground = value.toString();
              },
            ),
            SizedBox(
              height: 2.h,
            ),
            //graduation

            JobSeekerFormFeild(
              initialValue: jobseekProvider.getGraduation,
              maxLines: 1,
              minLines: 1,
              hintText: "Graduation",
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
                  return 'Please enter Graduation';
                }
                return null;
              },
              isErrorText: false,
              isErrorTextString: "Please enter Graduation",
              keyboardPopType: TextInputType.text,
              icontap: () {},
              isicon: false,
              passwordicon: Icons.visibility,
              lablename: 'Graduation',
              isread: true,
              textCapitalization: TextCapitalization.sentences,
              onChangeVal: (value) async {
                jobseekProvider.setGraduation = value.toString();
              },
            ),
            SizedBox(
              height: 2.h,
            ),
            // College Name
            JobSeekerFormFeild(
              initialValue: jobseekProvider.getCollegeName,
              maxLines: 1,
              minLines: 1,
              hintText: "College Name",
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
                  return 'Please enter College Name';
                }
                return null;
              },
              isErrorText: false,
              isErrorTextString: "Please enter College Name",
              keyboardPopType: TextInputType.text,
              icontap: () {},
              isicon: false,
              passwordicon: Icons.visibility,
              lablename: 'College Name',
              isread: true,
              textCapitalization: TextCapitalization.sentences,
              onChangeVal: (value) async {
                jobseekProvider.setCollegeName = value.toString();
              },
            ),
            SizedBox(
              height: 2.h,
            ),
            //Percentage:
            JobSeekerFormFeild(
              initialValue: jobseekProvider.getPercentage,
              maxLines: 1,
              minLines: 1,
              hintText: "Percentage",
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
                  return 'Please enter Percentage';
                }
                return null;
              },
              isErrorText: false,
              isErrorTextString: "Please enter Percentage",
              keyboardPopType: TextInputType.text,
              icontap: () {},
              isicon: false,
              passwordicon: Icons.visibility,
              lablename: 'Percentage',
              isread: true,
              textCapitalization: TextCapitalization.sentences,
              onChangeVal: (value) async {
                jobseekProvider.setPercentage = value.toString();
              },
            ),
            SizedBox(
              height: 2.h,
            ),

            //Year of Graduation:
            JobSeekerFormFeild(
              initialValue: jobseekProvider.getYearOfGraduation,
              maxLines: 1,
              minLines: 1,
              hintText: "Year of Graduation",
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
                  return 'Please enter Year of Graduation';
                }
                return null;
              },
              isErrorText: false,
              isErrorTextString: "Please enter Year of Graduation",
              keyboardPopType: TextInputType.text,
              icontap: () {},
              isicon: false,
              passwordicon: Icons.visibility,
              lablename: 'Year of Graduation',
              isread: true,
              textCapitalization: TextCapitalization.sentences,
              onChangeVal: (value) async {
                jobseekProvider.setYearOfGraduation = value.toString();
              },
            ),
            SizedBox(
              height: 2.h,
            ),
            //Certification

            JobSeekerFormFeild(
              initialValue: jobseekProvider.getCertification,
              maxLines: 1,
              minLines: 1,
              hintText: "Certification",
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
                  return 'Please enter Certification';
                }
                return null;
              },
              isErrorText: false,
              isErrorTextString: "Please enter Certification",
              keyboardPopType: TextInputType.text,
              icontap: () {},
              isicon: false,
              passwordicon: Icons.visibility,
              lablename: 'Certification',
              isread: true,
              textCapitalization: TextCapitalization.sentences,
              onChangeVal: (value) async {
                jobseekProvider.setCertification = value.toString();
              },
            ),
            SizedBox(
              height: 2.h,
            ),
            //Expected Salary
            JobSeekerFormFeild(
              initialValue: jobseekProvider.getExpectedSalary,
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
              lablename: 'Expected Salary',
              isread: true,
              textCapitalization: TextCapitalization.sentences,
              onChangeVal: (value) async {
                jobseekProvider.setExpectedSalary = value.toString();
              },
            ),
            SizedBox(
              height: 2.h,
            ),
// resume upload part
            Container(
              decoration: ThemeConstants.gradientBorderDecoration,
              child: fileNameUpload == null
                  ? _buildUploadResume(context)
                  // 👉 File loaded: show inline PDF + “tap to view”
                  : _buildResumePreview(context, fileNameUpload),
            ),
            // Add at the bottom of the Column in build method
            SizedBox(height: 2.h),
            GlobalNormalButton(
              text: 'Submit',
              width: 90.w,
              height: 6.h,
              onPressed: () {
                if (jobseekProvider.getTotalWorkExperience.isEmpty &&
                    jobseekProvider.getSkills.isEmpty &&
                    jobseekProvider.getEducationBackground.isEmpty) {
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
                  jobseekProvider.setWorkExperienceComplete(true);
                  // Handle final submission
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(
                      content: Text('Profile completed successfully!'),
                    ),
                  );
                  // Navigate back or to next screen
                  Navigator.pop(context);
                }
              },
            ),
            // ),
          ],
        );
      },
    );
  }

  Widget _buildUploadResume(BuildContext context) {
    final provider = context.read<JobSeekerResumeProvider>();
    return Container(
      width: double.infinity,
      child: Padding(
          padding: const EdgeInsets.all(12.0),
          child: Column(
            children: [
              SizedBox(height: 3.h),
              Column(
                children: [
                  Icon(
                    Icons.upload_outlined,
                    size: 3.h,
                    color: Colors.black54,
                  ),
                  SizedBox(height: 1.h),
                  GlobalText(
                    text: 'Upload Resume',
                    fontSize: 11.sp,
                    color: Colors.grey[400],
                  ),
                  SizedBox(height: 1.h),
                  GlobalText(
                    text: 'No choosen file',
                    fontSize: 9.sp,
                    color: ThemeConstants.blackColor,
                    fontWeight: FontWeight.w400,
                  ),
                  SizedBox(height: 2.h),
                  InkWell(
                    onTap: () => provider.pickDocumentResume(),
                    child: Container(
                      padding: EdgeInsets.symmetric(
                          horizontal: 6.w, vertical: 0.5.h),
                      decoration: BoxDecoration(
                        border: const GradientBoxBorder(
                          gradient: ThemeConstants.kAppGradient,
                          width: 1,
                        ), // Add a border radi
                        borderRadius: BorderRadius.circular(25),
                      ),
                      child: GradientText(
                        text: 'Upload resume',
                        fontSize: 10.sp,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ),
                  SizedBox(height: 1.h),
                ],
              ),
            ],
          )),
    );

    // GestureDetector(
    //   onTap: () => provider.pickDocumentResume(),
    //   child: Center(
    //     child: Image.asset(
    //       ImageConstants.uploadResumeIcon,
    //       height: 18.5.h,
    //     ),
    //   ),
    // );
  }

  Widget _buildResumePreview(BuildContext context, File file) {
    return GestureDetector(
      onTap: () {
        Navigator.of(context).push(MaterialPageRoute(
          builder: (_) => FullViewPdfResumePage(file: file),
        ));
      },
      child: Stack(
        alignment: Alignment.center,
        children: [
          // Inline PDF preview (first page only, small height)
          Card(
            shape:
                RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
            elevation: 2,
            child: SizedBox(
              height: 200,
              child: PDFView(
                filePath: file.path,
                enableSwipe: false,
                swipeHorizontal: false,
                autoSpacing: false,
                pageSnap: false,
                pageFling: false,
                defaultPage: 0,
              ),
            ),
          ),
          // “Tap to view” overlay
          Container(
            height: 200,
            decoration: BoxDecoration(
              color: Colors.black12,
              borderRadius: BorderRadius.circular(8),
            ),
            child: Center(
              child: GlobalText(
                text: "Tap to view",
                fontSize: 18.sp,
                color: ThemeConstants.whiteBackgroundCLR,
                fontWeight: FontWeight.w500,
              ),
            ),
          ),
          // Optional “Re-upload” button
          Positioned(
            top: 8,
            right: 8,
            child: IconButton(
              icon: Icon(
                Icons.refresh,
                color: Colors.white,
                size: 3.5.h,
              ),
              onPressed: () =>
                  context.read<JobSeekerResumeProvider>().clearResume(),
            ),
          ),
        ],
      ),
    );
  }
}

class FullViewPdfResumePage extends StatelessWidget {
  final File file;
  const FullViewPdfResumePage({super.key, required this.file});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Your Resume')),
      body: PDFView(
        filePath: file.path,
        enableSwipe: true,
        swipeHorizontal: true,
        autoSpacing: true,
        pageFling: true,
      ),
    );
  }
}
