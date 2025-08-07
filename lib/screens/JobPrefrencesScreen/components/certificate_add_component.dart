import 'dart:io';

import 'package:animated_custom_dropdown/custom_dropdown.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_pdfview/flutter_pdfview.dart';
import 'package:flutter_starter_kit/components/buttons/global_button.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'package:sizer/sizer.dart';

import '../../../components/buttons/global_button2.dart';
import '../../../components/text/text_widget.dart';
import '../../../constants/image_constants.dart';
import '../../../constants/theme_constants.dart';
import '../../../providers/profile_provider.dart';
import '../../../utils/helpers/twl.dart';
import '../../WorkExperienceScreen/components/common_textform_feild.dart';
import '../Provider/certificate_skill_provider.dart';
import '../Provider/resume_upload_provider.dart';
import 'certificate_component.dart';

class AddCertificateComponent extends StatefulWidget {
  const AddCertificateComponent({super.key});

  @override
  State<AddCertificateComponent> createState() =>
      _AddCertificateComponentState();
}

class _AddCertificateComponentState extends State<AddCertificateComponent> {
  TextEditingController certificateTitleController = TextEditingController();
  TextEditingController issueingOragnizationController =
      TextEditingController();
  final GlobalKey<FormState> certificateKey = GlobalKey<FormState>();
  String? completedYear;

  final List<String> YearsOfComplete =
      List.generate(30, (index) => (DateTime.now().year - index).toString());

  @override
  Widget build(BuildContext context) {
    final certificateprovider = Provider.of<CertificateSkillProvider>(context);

    final provider = context.watch<ResumeProvider>();
    final file = certificateprovider.resumeSkillFile;
    // final jobTitle = provider1.jobtitle;

    return Scaffold(
      resizeToAvoidBottomInset: true,
      backgroundColor: ThemeConstants.whiteBackgroundCLR,
      appBar: AppBar(
        automaticallyImplyLeading: false,
        backgroundColor: ThemeConstants.whiteBackgroundCLR,
        surfaceTintColor: ThemeConstants.whiteBackgroundCLR,
        leading: Padding(
          padding: EdgeInsets.all(1.3.h),
          child: InkWell(
              onTap: () {
                Twl.navigateBack();
              },
              child: Image.asset(
                ImageConstants.backicon,
              )),
        ),
        title: GlobalText(
          text: "Certification",
          style: GoogleFonts.inter(
            fontSize: 12.sp,
            fontWeight: FontWeight.w600,
            color: ThemeConstants.blackColor,
          ),
        ),
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: 2.5.w, vertical: 2.1.h),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              JobCommonTextFeild(
                initialValue: certificateprovider.certificateName,
                controller: certificateTitleController,
                maxLines: 1,
                minLines: 1,
                hintText: "Certificate Title",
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
                    return 'Please enter Certificate Title';
                  }
                  return null;
                },
                isErrorText: false,
                isErrorTextString: "Please enter Certificate Title",
                keyboardPopType: TextInputType.text,
                icontap: () {},
                isicon: false,
                passwordicon: Icons.visibility,
                lablename: '',
                isread: true,
                textCapitalization: TextCapitalization.sentences,
                onChangeVal: (value) {
                  certificateprovider.certificateNameFun = value.toString();
                },
              ),
              SizedBox(
                height: 2.1.h,
              ),
              JobCommonTextFeild(
                initialValue: certificateprovider.issueOragan,
                controller: issueingOragnizationController,
                maxLines: 1,
                minLines: 1,
                hintText: "Issuing organization",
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
                    return 'Please enter Issuing organization';
                  }
                  return null;
                },
                isErrorText: false,
                isErrorTextString: "Please enter Issuing organization",
                keyboardPopType: TextInputType.text,
                icontap: () {},
                isicon: false,
                passwordicon: Icons.visibility,
                lablename: '',
                isread: true,
                textCapitalization: TextCapitalization.sentences,
                onChangeVal: (value) {
                  certificateprovider.issueOraganFun = value.toString();
                },
              ),
              SizedBox(
                height: 2.1.h,
              ),
              CustomDropdown<String>(
                hintText: 'Year of completion',
                items: YearsOfComplete,
                initialItem: certificateprovider.yearOfName.isEmpty
                    ? null
                    : certificateprovider.yearOfName,
                onChanged: (value) {
                  setState(() => completedYear = value);
                  certificateprovider.yearOfNameFun = value.toString();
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
                    return 'Please select a graduation year';
                  }
                  return null;
                },
              ),
              SizedBox(
                height: 2.1.h,
              ),
              file == null
                  // 👉 No file yet: show upload UI
                  ? _buildUploadCard(context)
                  // 👉 File loaded: show inline PDF + “tap to view”
                  : _buildPdfPreview(context, file),
              // InkWell(
              //   onTap: () {
              //     provider.pickResume();
              //   },
              //   child: Center(
              //     child: Image.asset(
              //       ImageConstants.uploadResumeIcon,
              //       height: 18.5.h,
              //     ),
              //   ),
              // ),
              SizedBox(
                height: 2.1.h,
              ),
              Center(
                child: GlobalAnimateButton(
                  width: 70.1.w,
                  onPressed: (startLoading, stopLoading, btnstate) async {
                    startLoading();
                    print("object$file");
                    if (certificateprovider.certificateName.trim().isEmpty ||
                            certificateprovider.issueOragan.trim().isEmpty ||
                            certificateprovider.yearOfName.trim().isEmpty
                        // file.toString().isEmpty ||
                        // file == null ||
                        // file == ""

                        ) {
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
                                "Please select at least one role before saving.",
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
                      // Twl.navigateBack();
                      await context
                          .read<CertificateSkillProvider>()
                          .SaveCertificate(context);
                      context.read<ProfileProvider>().ViewJobseekerProfile();
                      stopLoading();
                    }

                    // if (certificateKey.currentState!.validate()) {
                    //   Twl.navigateBack();
                    // }
                  },
                  text: 'Save'.tr,
                ),
              )
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildUploadCard(BuildContext context) {
    final provider = context.read<ResumeProvider>();
    return GestureDetector(
      onTap: () => provider.pickResume(),
      child: Center(
        child: Image.asset(
          ImageConstants.uploadResumeIcon,
          height: 18.5.h,
        ),
      ),
    );
  }

  Widget _buildPdfPreview(BuildContext context, File file) {
    return GestureDetector(
      onTap: () {
        Navigator.of(context).push(MaterialPageRoute(
          builder: (_) => FullScreenPdfPage(file: file),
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
            child: Container(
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
              onPressed: () => context.read<ResumeProvider>().clearResume(),
            ),
          ),
        ],
      ),
    );
  }
}
