import 'package:animated_custom_dropdown/custom_dropdown.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_starter_kit/components/buttons/global_button.dart';
import 'package:flutter_starter_kit/components/buttons/global_button2.dart';
import 'package:flutter_starter_kit/components/loaders/shimmer_loading.dart';
import 'package:flutter_starter_kit/components/text/text_widget.dart';
import 'package:flutter_starter_kit/constants/theme_constants.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'package:sizer/sizer.dart';
import '../../../constants/image_constants.dart';
import '../../../utils/helpers/twl.dart';
import '../../WorkExperienceScreen/components/common_textform_feild.dart';
import '../Provider/educate_provider.dart';

class EducationComponent extends StatefulWidget {
  const EducationComponent({super.key});

  @override
  State<EducationComponent> createState() => _EducationComponentState();
}

class _EducationComponentState extends State<EducationComponent> {
  TextEditingController degreeTextController = TextEditingController();
  TextEditingController feildOfStudyController = TextEditingController();
  TextEditingController institueNameController = TextEditingController();
  TextEditingController gradeGpaController = TextEditingController();
  final GlobalKey<FormState> educationKey = GlobalKey<FormState>();
  String? selectedYear;

  final List<String> graduationYears =
      List.generate(30, (index) => (DateTime.now().year - index).toString());
  @override
  Widget build(BuildContext context) {
    final eduProvider = context.read<EducateProvider>();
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
          text: "Education",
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
                initialValue: eduProvider.degreeName,
                controller: degreeTextController,
                maxLines: 1,
                minLines: 1,
                hintText: "Degree",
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
                    return 'Please enter Degree';
                  }
                  return null;
                },
                isErrorText: false,
                isErrorTextString: "Please enter Degree",
                keyboardPopType: TextInputType.text,
                icontap: () {},
                isicon: false,
                passwordicon: Icons.visibility,
                lablename: '',
                isread: true,
                textCapitalization: TextCapitalization.sentences,
                onChangeVal: (value) {
                  eduProvider.degreeNameFun = value.toString();
                },
              ),
              SizedBox(height: 2.1.h),
              JobCommonTextFeild(
                initialValue: eduProvider.feildOfStudy,
                controller: feildOfStudyController,
                maxLines: 1,
                minLines: 1,
                hintText: "Field of study",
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
                    return 'Please enter Field of study';
                  }
                  return null;
                },
                isErrorText: false,
                isErrorTextString: "Please enter Field of study",
                keyboardPopType: TextInputType.text,
                icontap: () {},
                isicon: false,
                passwordicon: Icons.visibility,
                lablename: '',
                isread: true,
                textCapitalization: TextCapitalization.sentences,
                onChangeVal: (value) {
                  eduProvider.feildOfFun = value.toString();
                },
              ),
              SizedBox(height: 2.1.h),
              JobCommonTextFeild(
                initialValue: eduProvider.institueName,
                controller: institueNameController,
                maxLines: 1,
                minLines: 1,
                hintText: "Institute Name",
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
                    return 'Please enter Institute Name';
                  }
                  return null;
                },
                isErrorText: false,
                isErrorTextString: "Please enter Institute Name",
                keyboardPopType: TextInputType.text,
                icontap: () {},
                isicon: false,
                passwordicon: Icons.visibility,
                lablename: '',
                isread: true,
                textCapitalization: TextCapitalization.sentences,
                onChangeVal: (value) {
                  eduProvider.institueFun = value.toString();
                },
              ),
              SizedBox(
                height: 2.1.h,
              ),
              CustomDropdown<String>(
                hintText: 'Year of graduation',
                items: graduationYears,
                initialItem: eduProvider.graduateText.isEmpty
                    ? null
                    : eduProvider.graduateText,
                onChanged: (value) {
                  if (value != null) {
                    eduProvider.graduateYearFun = value.toString();
                  }
                  // setState(() {
                  //   // selectedYear = value;
                  //   eduProvider.graduateFun = value.toString();
                  // });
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
                    return 'Please select Preferred Location';
                  }
                  return null;
                },
              ),
              SizedBox(
                height: 2.1.h,
              ),
              JobCommonTextFeild(
                initialValue: eduProvider.gradeGpa,
                controller: gradeGpaController,
                maxLines: 1,
                minLines: 1,
                hintText: "Grade/CGPA",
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
                    return 'Please enter Grade/CGPA';
                  }
                  return null;
                },
                isErrorText: false,
                isErrorTextString: "Please enter Grade/CGPA",
                keyboardPopType: TextInputType.text,
                icontap: () {},
                isicon: false,
                passwordicon: Icons.visibility,
                lablename: '',
                isread: true,
                textCapitalization: TextCapitalization.sentences,
                onChangeVal: (value) {
                  eduProvider.gradeGpaFun = value.toString();
                },
              ),
              SizedBox(
                height: 2.1.h,
              ),
              Consumer<EducateProvider>(
                builder: (BuildContext context, value, Widget? child) {
                  if (value.isLoading) {
                    return SmallLoader();
                  }
                  return Center(
                    child: GlobalAnimateButton(
                      width: 80.1.w,
                      onPressed: (startloading, stoploading, btnState) async {
                        if (degreeTextController.text.trim().isEmpty ||
                            feildOfStudyController.text.trim().isEmpty ||
                            institueNameController.text.trim().isEmpty ||
                            // eduProvider.graduateText.trim().isEmpty ||
                            gradeGpaController.text.trim().isEmpty) {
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
                                text:
                                    "Please fill in all fields before saving.",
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
                          startloading();
                          await context
                              .read<EducateProvider>()
                              .SaveEducation(context);
                          stoploading();
                        }
                      },
                      text: 'Save',
                    ),
                  );
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}
