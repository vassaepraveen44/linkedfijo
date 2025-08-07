import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_starter_kit/components/loaders/shimmer_loading.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'package:sizer/sizer.dart';

import '../../../components/buttons/global_button2.dart';
import '../../../components/text/text_widget.dart';
import '../../../constants/image_constants.dart';
import '../../../constants/theme_constants.dart';
import '../../../utils/helpers/twl.dart';
import '../../JobPrefrencesScreen/Provider/work_experinece_provider.dart';
import 'choice_cards.dart';
import 'common_textform_feild.dart';
import 'work_experience_screen_body.dart';

class WorkExperienceEditScreen extends StatefulWidget {
  const WorkExperienceEditScreen({super.key});

  @override
  State<WorkExperienceEditScreen> createState() =>
      _WorkExperienceEditScreenState();
}

class _WorkExperienceEditScreenState extends State<WorkExperienceEditScreen> {
  @override
  void initState() {
    final workProvider = context.read<WorkExperineceProvider>();
    if (workProvider.workingYes == true) {
      currentIndex = 0;
    } else if (workProvider.workingYes == false) {
      currentIndex = 1;
    } else {
      currentIndex = -1;
    }

    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) async {
      await context.read<WorkExperineceProvider>().GetWorkExperienceById();

      setState(() {
        jobTitleTextController.text =
            context.read<WorkExperineceProvider>().getWorkListData['job_title'];
        jobroleController.text =
            context.read<WorkExperineceProvider>().getWorkListData['role_type'];

        descriptionController.text = context
            .read<WorkExperineceProvider>()
            .getWorkListData['description'];
        companyNameController.text = context
            .read<WorkExperineceProvider>()
            .getWorkListData['company_name'];
        industrytypeController.text =
            context.read<WorkExperineceProvider>().getWorkListData['industry'];
        // experienceCOntroller.text = context
        //     .read<WorkExperineceProvider>()
        //     .getWorkListData['experience']
        //     .toString();
        experienceCOntroller.text = context
                .read<WorkExperineceProvider>()
                .getWorkListData['experience']
                ?.toString() ??
            '';
        noticeperiodController.text = context
                .read<WorkExperineceProvider>()
                .getWorkListData['notice_period']
                ?.toString() ??
            '';
        currentSalaryController.text = context
                .read<WorkExperineceProvider>()
                .getWorkListData['current_salary']
                ?.toString() ??
            '';
        // final workProvider = context.read<WorkExperineceProvider>();
        // final startDateStr = workProvider.getWorkListData['start_date'];

        // if (startDateStr != null && startDateStr.isNotEmpty) {
        //   DateTime parsedDate = DateTime.parse(startDateStr);
        //   workProvider.startsMonthData =
        //       DateFormat.MMMM().format(parsedDate); // e.g., "June"
        // }

        // final enddateStr =
        //     context.read<WorkExperineceProvider>().getWorkListData['end_date'];
        // if (enddateStr != null && enddateStr.isNotEmpty) {
        //   DateTime parsedDate = DateTime.parse(enddateStr);
        //   workProvider.endMonthData =
        //       DateFormat.MMMM().format(parsedDate); // e.g., "June"
        // }

        // Update provider state
      });
    });
  }

  TextEditingController descriptionController = TextEditingController();
  TextEditingController jobTitleTextController = TextEditingController();
  TextEditingController jobroleController = TextEditingController();
  TextEditingController companyNameController = TextEditingController();
  TextEditingController industrytypeController = TextEditingController();
  TextEditingController noticeperiodController = TextEditingController();
  TextEditingController experienceCOntroller = TextEditingController();
  TextEditingController currentSalaryController = TextEditingController();

  // String? selectedMonth;
  // String? selectedYear;

  final List<String> months = [
    'January',
    'February',
    'March',
    'April',
    'May',
    'June',
    'July',
    'August',
    'September',
    'October',
    'November',
    'December'
  ];

  final List<String> years =
      List.generate(15, (index) => (2025 - index).toString());

  String? _selectedRole;
  String? _industryRole;
  int currentIndex = -1;
  int? employeeIndex; // 🔥 Initially null (no selection)

  final List<String> industriesList = [
    'Amazaon',
    'FLipKart',
    'Swiggy',
    'Zomato'
  ];

  List<Job> _list = [
    Job('Developer', Icons.developer_mode),
    Job('Designer', Icons.design_services),
    Job('Consultant', Icons.account_balance),
    Job('Student', Icons.school),
  ];

//====
  String? jobRoleString;

  final List<String> jobRolesList = [
    'Developer',
    'Designer',
    'Manager',
    'Tester'
  ];
  @override
  Widget build(BuildContext context) {
    final workProvider = context.read<WorkExperineceProvider>();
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
          text: "Work Experience",
          style: GoogleFonts.inter(
            fontSize: 12.sp,
            fontWeight: FontWeight.w600,
            color: ThemeConstants.blackColor,
          ),
        ),
      ),
      body: SingleChildScrollView(
        child: Consumer<WorkExperineceProvider>(
          builder: (BuildContext context, workProvider, Widget? child) {
            if (workProvider.isloading) {
              return Center(child: SmallLoader());
            }

            return Padding(
              padding: EdgeInsets.symmetric(horizontal: 2.1.w, vertical: 3.1.h),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Center(
                    child: GlobalText(
                      text: "Job details",
                      fontSize: 11.sp,
                      fontWeight: FontWeight.w600,
                      color: ThemeConstants.blackColor,
                    ),
                  ),
                  SizedBox(
                    height: 1.5.h,
                  ),
                  GlobalText(
                    text: "Job title",
                    fontSize: 9.sp,
                    color: ThemeConstants.blackColor,
                    fontWeight: FontWeight.w500,
                  ),
                  SizedBox(
                    height: 1.1.h,
                  ),
                  JobCommonTextFeild(
                    initialValue: workProvider.jobtitle,
                    controller: jobTitleTextController,
                    maxLines: 1,
                    minLines: 1,
                    hintText: "e.g. ui/ux designer",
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
                        return 'Please enter job title';
                      }
                      return null;
                    },
                    isErrorText: false,
                    isErrorTextString: "Please enter job title",
                    keyboardPopType: TextInputType.text,
                    icontap: () {},
                    isicon: false,
                    passwordicon: Icons.visibility,
                    lablename: '',
                    isread: true,
                    textCapitalization: TextCapitalization.sentences,
                    onChangeVal: (value) async {
                      workProvider.jobTitle = value.toString();
                    },
                  ),
                  SizedBox(
                    height: 1.5.h,
                  ),
                  GlobalText(
                    text: "Job role",
                    fontSize: 9.sp,
                    color: ThemeConstants.blackColor,
                    fontWeight: FontWeight.w500,
                  ),
                  SizedBox(
                    height: 1.1.h,
                  ),
                  JobCommonTextFeild(
                    initialValue: workProvider.jobRoless,
                    controller: jobroleController,
                    maxLines: 1,
                    minLines: 1,
                    hintText: "job role",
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
                        return 'Please enter job role';
                      }
                      return null;
                    },
                    isErrorText: false,
                    isErrorTextString: "Please enter job role",
                    keyboardPopType: TextInputType.text,
                    icontap: () {},
                    isicon: false,
                    passwordicon: Icons.visibility,
                    lablename: '',
                    isread: true,
                    textCapitalization: TextCapitalization.sentences,
                    onChangeVal: (value) async {
                      workProvider.jobRolesFun = value.toString();
                    },
                  ),
                  SizedBox(
                    height: 1.5.h,
                  ),
                  GlobalText(
                    text: "Description",
                    fontSize: 9.sp,
                    color: ThemeConstants.blackColor,
                    fontWeight: FontWeight.w500,
                  ),
                  SizedBox(
                    height: 1.1.h,
                  ),
                  JobCommonTextFeild(
                    initialValue: workProvider.jobDescrptionText,
                    controller: descriptionController,
                    maxlength: 2000,
                    maxLines: 7,
                    minLines: 5,
                    hintText: "e.g. improve retention by 15%",
                    isPassword: false,
                    isSuffixPressed: () {},
                    isObscureText: false,
                    typeOfRed: <TextInputFormatter>[
                      // FilteringTextInputFormatter.deny(RegExp("[ ]")),
                      SingleSpaceFormatter(),
                      FilteringTextInputFormatter.allow(
                          RegExp("[a-z A-Z 0-9,!,@,,,#,\$,%,&,.,+,-,/]")),
                      LengthLimitingTextInputFormatter(100),
                    ],
                    validator: (value) {
                      if (value!.isEmpty) {
                        return 'Please enter Description';
                      } else if (value.length < 3) {
                        return 'Please enter valid description';
                      }
                      return null;
                    },
                    isErrorText: false,
                    isErrorTextString: "Please enter description",
                    keyboardPopType: TextInputType.text,
                    icontap: () {},
                    isicon: false,
                    passwordicon: Icons.visibility,
                    lablename: 'Enter Your Business Description',
                    isread: true,
                    textCapitalization: TextCapitalization.sentences,
                    onChangeVal: (value) {
                      workProvider.jobDescrptionTitle = value.toString();
                    },
                  ),
                  SizedBox(
                    height: 1.5.h,
                  ),
                  GlobalText(
                    text: "Company details",
                    fontSize: 9.sp,
                    color: ThemeConstants.blackColor,
                    fontWeight: FontWeight.w500,
                  ),
                  SizedBox(
                    height: 1.1.h,
                  ),
                  GlobalText(
                    text: "Company name",
                    fontSize: 9.sp,
                    color: ThemeConstants.blackColor,
                    fontWeight: FontWeight.w500,
                  ),
                  SizedBox(
                    height: 1.1.h,
                  ),
                  JobCommonTextFeild(
                    initialValue: workProvider.companyName,
                    controller: companyNameController,
                    maxLines: 1,
                    minLines: 1,
                    hintText: "e.g Amazon",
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
                        return 'Please enter company name';
                      }
                      return null;
                    },
                    isErrorText: false,
                    isErrorTextString: "Please enter company name",
                    keyboardPopType: TextInputType.text,
                    icontap: () {},
                    isicon: false,
                    passwordicon: Icons.visibility,
                    lablename: '',
                    isread: true,
                    textCapitalization: TextCapitalization.sentences,
                    onChangeVal: (value) {
                      workProvider.compnayNameData = value.toString();
                    },
                  ),
                  SizedBox(
                    height: 1.5.h,
                  ),
                  GlobalText(
                    text: "Industry",
                    fontSize: 9.sp,
                    color: ThemeConstants.blackColor,
                    fontWeight: FontWeight.w500,
                  ),
                  SizedBox(
                    height: 1.1.h,
                  ),
                  JobCommonTextFeild(
                    initialValue: workProvider.industryName,
                    controller: industrytypeController,
                    maxLines: 1,
                    minLines: 1,
                    hintText: "IT",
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
                        return 'Please enter industry type';
                      }
                      return null;
                    },
                    isErrorText: false,
                    isErrorTextString: "Please enter industry type",
                    keyboardPopType: TextInputType.text,
                    icontap: () {},
                    isicon: false,
                    passwordicon: Icons.visibility,
                    lablename: '',
                    isread: true,
                    textCapitalization: TextCapitalization.sentences,
                    onChangeVal: (value) {
                      workProvider.industryNameData = value.toString();
                    },
                  ),

                  SizedBox(
                    height: 1.5.h,
                  ),

                  GlobalText(
                    text: "Employement details",
                    fontSize: 9.sp,
                    color: ThemeConstants.blackColor,
                    fontWeight: FontWeight.w500,
                  ),

                  SizedBox(
                    height: 2.1.h,
                  ),
                  GlobalText(
                    text: "Experience",
                    fontSize: 9.sp,
                    color: ThemeConstants.blackColor,
                    fontWeight: FontWeight.w500,
                  ),
                  SizedBox(
                    height: 1.h,
                  ),
                  JobCommonTextFeild(
                    initialValue: workProvider.getExperience,
                    controller: experienceCOntroller,
                    maxLines: 1,
                    minLines: 1,
                    hintText: "Experience",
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
                        return 'Please enter experience in years';
                      }
                      return null;
                    },
                    isErrorText: false,
                    isErrorTextString: "Please enter experience in years",
                    keyboardPopType: TextInputType.text,
                    icontap: () {},
                    isicon: false,
                    passwordicon: Icons.visibility,
                    lablename: '',
                    isread: true,
                    textCapitalization: TextCapitalization.sentences,
                    onChangeVal: (value) {
                      workProvider.ExperienceFun = value.toString();
                    },
                  ),
                  SizedBox(
                    height: 1.h,
                  ),
                  GlobalText(
                    text: "Are you currently working in this company?",
                    fontSize: 9.sp,
                    color: ThemeConstants.blackColor,
                    fontWeight: FontWeight.w500,
                  ),
                  SizedBox(
                    height: 1.2.h,
                  ),
                  Consumer<WorkExperineceProvider>(
                    builder: (context, workProvider, _) {
                      return Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            children: [
                              JobChoiceCard(
                                selectText: 'Yes',
                                bgGradient: currentIndex == 0
                                    ? ThemeConstants.kAppGradient
                                    : null,
                                bgColor: currentIndex == 0
                                    ? null
                                    : ThemeConstants.whiteBackgroundCLR,
                                textColor: currentIndex == 0
                                    ? ThemeConstants.whiteBackgroundCLR
                                    : ThemeConstants.blackColor,
                                onTap: () => setState(() {
                                  currentIndex = 0;
                                  workProvider.currentlyWorking =
                                      1; // ✅ YES = 1
                                }),
                                bordercolor: currentIndex == 0
                                    ? ThemeConstants.whiteBackgroundCLR
                                    : ThemeConstants.blackColor,
                              ),
                              const SizedBox(width: 10),
                              JobChoiceCard(
                                selectText: 'No',
                                bgGradient: currentIndex == 1
                                    ? ThemeConstants.kAppGradient
                                    : null,
                                bgColor: currentIndex == 1
                                    ? null
                                    : ThemeConstants.whiteBackgroundCLR,
                                textColor: currentIndex == 1
                                    ? ThemeConstants.whiteBackgroundCLR
                                    : ThemeConstants.blackColor,
                                onTap: () => setState(() {
                                  currentIndex = 1;
                                  workProvider.currentlyWorking = 0; // ✅ NO = 0
                                }),
                                bordercolor: currentIndex == 1
                                    ? ThemeConstants.whiteBackgroundCLR
                                    : ThemeConstants.blackColor,
                              ),
                            ],
                          ),
                          const SizedBox(height: 20),
                        ],
                      );
                    },
                  ),

                  // Row(
                  //   children: [
                  //     JobChoiceCard(
                  //       selectText: 'Yes',
                  //       // when selected (index 1), show gradient; otherwise plain white
                  //       bgGradient:
                  //           currentIndex == 0 ? ThemeConstants.kAppGradient : null,
                  //       bgColor: currentIndex == 0
                  //           ? null
                  //           : ThemeConstants.whiteBackgroundCLR,
                  //       textColor: currentIndex == 0
                  //           ? ThemeConstants.whiteBackgroundCLR
                  //           : ThemeConstants.blackColor,
                  //       onTap: () => setState(() {
                  //         currentIndex = 0;
                  //         workProvider.workingYesStatus = true;
                  //       }),
                  //       bordercolor: currentIndex == 0
                  //           ? ThemeConstants.whiteBackgroundCLR
                  //           : ThemeConstants.blackColor,
                  //     ),

                  //     // InkWell(
                  //     //   onTap: () {
                  //     //     setState(() {
                  //     //       currentIndex = 0;
                  //     //     });
                  //     //   },
                  //     //   child: JobChoiceCard(
                  //     //     selectText: 'Yes',
                  //     //     bgColorName: currentIndex == 0
                  //     //         ? ThemeConstants.primary
                  //     //         : ThemeConstants.whiteBackgroundCLR,
                  //     //     textColor: currentIndex == 0
                  //     //         ? ThemeConstants.whiteBackgroundCLR
                  //     //         : ThemeConstants.blackColor,
                  //     //   ),
                  //     // ),
                  //     SizedBox(
                  //       width: 3.1.w,
                  //     ),
                  //     JobChoiceCard(
                  //       selectText: 'No',
                  //       // when selected (index 1), show gradient; otherwise plain white
                  //       bgGradient:
                  //           currentIndex == 1 ? ThemeConstants.kAppGradient : null,
                  //       bgColor: currentIndex == 1
                  //           ? null
                  //           : ThemeConstants.whiteBackgroundCLR,
                  //       textColor: currentIndex == 1
                  //           ? ThemeConstants.whiteBackgroundCLR
                  //           : ThemeConstants.blackColor,
                  //       onTap: () => setState(() {
                  //         currentIndex = 1;
                  //         workProvider.workingYesStatus = false;
                  //       }),

                  //       bordercolor: currentIndex == 1
                  //           ? ThemeConstants.whiteBackgroundCLR
                  //           : ThemeConstants.blackColor,
                  //     ),
                  //     // InkWell(
                  //     //   onTap: () {
                  //     //     setState(() {
                  //     //       currentIndex = 1;
                  //     //     });
                  //     //   },
                  //     //   child: JobChoiceCard(
                  //     //     selectText: 'No',
                  //     //     bgColorName: currentIndex == 1
                  //     //         ? ThemeConstants.primary
                  //     //         : ThemeConstants.whiteBackgroundCLR,
                  //     //     textColor: currentIndex == 1
                  //     //         ? ThemeConstants.whiteBackgroundCLR
                  //     //         : ThemeConstants.blackColor,
                  //     //   ),
                  //     // )
                  //   ],
                  // ),

                  // emplyment type
                  SizedBox(
                    height: 1.6.h,
                  ),
                  GlobalText(
                    text: "Employment type",
                    fontSize: 9.sp,
                    color: ThemeConstants.blackColor,
                    fontWeight: FontWeight.w500,
                  ),
                  SizedBox(
                    height: 1.2.h,
                  ),

                  Consumer(
                    builder: (BuildContext context, value, Widget? child) {
                      return SizedBox(
                        height: 4.8.h,
                        child: ListView.separated(
                          shrinkWrap: true,
                          scrollDirection: Axis.horizontal,
                          itemCount: workProvider.employeeTypeList.length,
                          itemBuilder: (_, i) {
                            return JobChoiceCard(
                              onTap: () {
                                setState(() {
                                  workProvider.setSelectedType(
                                      workProvider.employeeTypeList[i]);
                                });
                              },
                              bgGradient: workProvider.selectedIndex == i
                                  ? ThemeConstants.kAppGradient
                                  : null,
                              selectText: workProvider.employeeTypeList[i],
                              bgColor: workProvider.selectedIndex == i
                                  ? ThemeConstants.primary
                                  : ThemeConstants.whiteBackgroundCLR,
                              textColor: workProvider.selectedIndex == i
                                  ? ThemeConstants.whiteBackgroundCLR
                                  : ThemeConstants.blackColor,
                              bordercolor: workProvider.selectedIndex == i
                                  ? ThemeConstants.whiteBackgroundCLR
                                  : ThemeConstants.blackColor,
                            );
                          },
                          separatorBuilder: (context, index) {
                            return SizedBox(width: 2.5.w);
                          },
                        ),
                      );
                    },
                  ),

                  SizedBox(
                    height: 1.6.h,
                  ),

                  if (workProvider.currentlyWorking == 1)
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        GlobalText(
                          text: "Notice Period",
                          fontSize: 9.sp,
                          color: ThemeConstants.blackColor,
                          fontWeight: FontWeight.w500,
                        ),
                        SizedBox(
                          height: 1.1.h,
                        ),
                        JobCommonTextFeild(
                          initialValue: workProvider.noticeperiod,
                          controller: noticeperiodController,
                          maxLines: 1,
                          minLines: 1,
                          hintText: "notice period",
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
                              return 'Please enter notice period';
                            }
                            return null;
                          },
                          isErrorText: false,
                          isErrorTextString: "Please enter notice period",
                          keyboardPopType: TextInputType.text,
                          icontap: () {},
                          isicon: false,
                          passwordicon: Icons.visibility,
                          lablename: '',
                          isread: true,
                          textCapitalization: TextCapitalization.sentences,
                          onChangeVal: (value) {
                            workProvider.NoticeperiodFun = value.toString();
                          },
                        ),
                        SizedBox(
                          height: 2.h,
                        ),
                        GlobalText(
                          text: "Current Salary",
                          fontSize: 9.sp,
                          color: ThemeConstants.blackColor,
                          fontWeight: FontWeight.w500,
                        ),
                        SizedBox(
                          height: 1.2.h,
                        ),
                        Row(
                          children: [
                            Expanded(
                              child: JobCommonTextFeild(
                                initialValue: workProvider.getcurrentSal,
                                controller: currentSalaryController,
                                maxLines: 1,
                                minLines: 1,
                                hintText: "Current Salary",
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
                                    return 'Please enter current salary';
                                  }
                                  return null;
                                },
                                isErrorText: false,
                                isErrorTextString:
                                    "Please enter current salary",
                                keyboardPopType: TextInputType.number,
                                icontap: () {},
                                isicon: false,
                                passwordicon: Icons.visibility,
                                lablename: '',
                                isread: true,
                                textCapitalization:
                                    TextCapitalization.sentences,
                                onChangeVal: (value) {
                                  workProvider.CurrentSalFun = value.toString();
                                },
                              ),
                            ),
                            GlobalText(
                              text: " /Month",
                              color: Colors.black,
                              fontSize: 9.sp,
                              fontWeight: FontWeight.w500,
                            )
                          ],
                        ),
                        SizedBox(
                          height: 2.h,
                        ),
                        GlobalText(
                          text: "Start Month and Year",
                          fontSize: 9.sp,
                          color: ThemeConstants.blackColor,
                          fontWeight: FontWeight.w500,
                        ),
                        SizedBox(
                          height: 1.2.h,
                        ),
                        Row(
                          children: [
                            Expanded(
                              child: DropdownButtonFormField<String>(
                                value: workProvider.startsMonth.isNotEmpty
                                    ? workProvider.startsMonth
                                    : null, // important: if empty, pass null
                                hint: GlobalText(
                                  text: "Month",
                                  fontSize: 9.sp,
                                  color: ThemeConstants.blackColor,
                                  fontWeight: FontWeight.w500,
                                ),
                                items: months.map((String month) {
                                  return DropdownMenuItem<String>(
                                    value: month,
                                    child: GlobalText(
                                      text: month,
                                      fontSize: 9.sp,
                                      color: ThemeConstants.blackColor,
                                      fontWeight: FontWeight.w500,
                                    ),
                                  );
                                }).toList(),
                                onChanged: (value) {
                                  setState(() {
                                    // selectedMonth = value;
                                  });
                                  if (value != null) {
                                    workProvider.startsMonthData = value;
                                  }
                                },
                                decoration: InputDecoration(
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
                                  border: OutlineInputBorder(
                                      borderSide: BorderSide(
                                          color: ThemeConstants.textFeildBorder,
                                          width: 0.2.w)),
                                  fillColor: ThemeConstants.textFeildFillColor,
                                  contentPadding: EdgeInsets.symmetric(
                                    horizontal: 2.2.w,
                                    vertical: 1.8.h,
                                  ),
                                  enabledBorder: OutlineInputBorder(
                                    borderRadius: BorderRadius.circular(6),
                                    borderSide: BorderSide(
                                        color: ThemeConstants.textFeildBorder,
                                        width: 0.2.w),
                                  ),
                                  focusedBorder: OutlineInputBorder(
                                    borderRadius: BorderRadius.circular(6),
                                    borderSide: BorderSide(
                                        color: ThemeConstants.textFeildBorder,
                                        width: 0.2.w),
                                  ),
                                ),
                              ),
                            ),
                            const SizedBox(width: 12),
                            Expanded(
                              child: DropdownButtonFormField<String>(
                                value: workProvider.startsYear.isNotEmpty
                                    ? workProvider.startsYear
                                    : null, // important: if empty, pass null
                                hint: GlobalText(
                                  text: "year",
                                  fontSize: 9.sp,
                                  color: ThemeConstants.blackColor,
                                  fontWeight: FontWeight.w500,
                                ),

                                items: years.map((String year) {
                                  return DropdownMenuItem<String>(
                                    value: year,
                                    child: GlobalText(
                                      text: year,
                                      fontSize: 9.sp,
                                      color: ThemeConstants.blackColor,
                                      fontWeight: FontWeight.w500,
                                    ),
                                  );
                                }).toList(),
                                onChanged: (value) {
                                  setState(() {
                                    // selectedYear = value;
                                  });
                                  if (value != null) {
                                    workProvider.startsYearData = value;
                                  }
                                },
                                decoration: InputDecoration(
                                  filled: true,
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
                                  border: OutlineInputBorder(
                                      borderSide: BorderSide(
                                          color: ThemeConstants.textFeildBorder,
                                          width: 0.2.w)),
                                  fillColor: ThemeConstants.textFeildFillColor,
                                  contentPadding: EdgeInsets.symmetric(
                                    horizontal: 2.2.w,
                                    vertical: 1.8.h,
                                  ),
                                  enabledBorder: OutlineInputBorder(
                                    borderRadius: BorderRadius.circular(6),
                                    borderSide: BorderSide(
                                        color: ThemeConstants.textFeildBorder,
                                        width: 0.2.w),
                                  ),
                                  focusedBorder: OutlineInputBorder(
                                    borderRadius: BorderRadius.circular(6),
                                    borderSide: BorderSide(
                                        color: ThemeConstants.textFeildBorder,
                                        width: 0.2.w),
                                  ),
                                ),
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  // ✅ Show calendar if currently working = 1
                  if (workProvider.currentlyWorking == 0)
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        GlobalText(
                          text: "Start Month and Year",
                          fontSize: 9.sp,
                          color: ThemeConstants.blackColor,
                          fontWeight: FontWeight.w500,
                        ),
                        SizedBox(
                          height: 1.2.h,
                        ),
                        Row(
                          children: [
                            Expanded(
                              child: DropdownButtonFormField<String>(
                                value: workProvider.startsMonth.isNotEmpty
                                    ? workProvider.startsMonth
                                    : null, // important: if empty, pass null
                                hint: GlobalText(
                                  text: "Month",
                                  fontSize: 9.sp,
                                  color: ThemeConstants.blackColor,
                                  fontWeight: FontWeight.w500,
                                ),
                                items: months.map((String month) {
                                  return DropdownMenuItem<String>(
                                    value: month,
                                    child: GlobalText(
                                      text: month,
                                      fontSize: 9.sp,
                                      color: ThemeConstants.blackColor,
                                      fontWeight: FontWeight.w500,
                                    ),
                                  );
                                }).toList(),
                                onChanged: (value) {
                                  setState(() {
                                    // selectedMonth = value;
                                  });
                                  if (value != null) {
                                    workProvider.startsMonthData = value;
                                  }
                                },
                                decoration: InputDecoration(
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
                                  border: OutlineInputBorder(
                                      borderSide: BorderSide(
                                          color: ThemeConstants.textFeildBorder,
                                          width: 0.2.w)),
                                  fillColor: ThemeConstants.textFeildFillColor,
                                  contentPadding: EdgeInsets.symmetric(
                                    horizontal: 2.2.w,
                                    vertical: 1.8.h,
                                  ),
                                  enabledBorder: OutlineInputBorder(
                                    borderRadius: BorderRadius.circular(6),
                                    borderSide: BorderSide(
                                        color: ThemeConstants.textFeildBorder,
                                        width: 0.2.w),
                                  ),
                                  focusedBorder: OutlineInputBorder(
                                    borderRadius: BorderRadius.circular(6),
                                    borderSide: BorderSide(
                                        color: ThemeConstants.textFeildBorder,
                                        width: 0.2.w),
                                  ),
                                ),
                              ),
                            ),
                            const SizedBox(width: 12),
                            Expanded(
                              child: DropdownButtonFormField<String>(
                                value: workProvider.startsYear.isNotEmpty
                                    ? workProvider.startsYear
                                    : null, // important: if empty, pass null
                                hint: GlobalText(
                                  text: "year",
                                  fontSize: 9.sp,
                                  color: ThemeConstants.blackColor,
                                  fontWeight: FontWeight.w500,
                                ),

                                items: years.map((String year) {
                                  return DropdownMenuItem<String>(
                                    value: year,
                                    child: GlobalText(
                                      text: year,
                                      fontSize: 9.sp,
                                      color: ThemeConstants.blackColor,
                                      fontWeight: FontWeight.w500,
                                    ),
                                  );
                                }).toList(),
                                onChanged: (value) {
                                  setState(() {
                                    // selectedYear = value;
                                  });
                                  if (value != null) {
                                    workProvider.startsYearData = value;
                                  }
                                },
                                decoration: InputDecoration(
                                  filled: true,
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
                                  border: OutlineInputBorder(
                                      borderSide: BorderSide(
                                          color: ThemeConstants.textFeildBorder,
                                          width: 0.2.w)),
                                  fillColor: ThemeConstants.textFeildFillColor,
                                  contentPadding: EdgeInsets.symmetric(
                                    horizontal: 2.2.w,
                                    vertical: 1.8.h,
                                  ),
                                  enabledBorder: OutlineInputBorder(
                                    borderRadius: BorderRadius.circular(6),
                                    borderSide: BorderSide(
                                        color: ThemeConstants.textFeildBorder,
                                        width: 0.2.w),
                                  ),
                                  focusedBorder: OutlineInputBorder(
                                    borderRadius: BorderRadius.circular(6),
                                    borderSide: BorderSide(
                                        color: ThemeConstants.textFeildBorder,
                                        width: 0.2.w),
                                  ),
                                ),
                              ),
                            ),
                          ],
                        ),
                        SizedBox(
                          height: 1.5.h,
                        ),
                        GlobalText(
                          text: "End Month and Year",
                          fontSize: 9.sp,
                          color: ThemeConstants.blackColor,
                          fontWeight: FontWeight.w500,
                        ),
                        SizedBox(
                          height: 1.2.h,
                        ),
                        Row(
                          children: [
                            Expanded(
                              child: DropdownButtonFormField<String>(
                                value: workProvider.endsMonth.isNotEmpty
                                    ? workProvider.endsMonth
                                    : null, // important: if empty, pass null
                                hint: GlobalText(
                                  text: "Month",
                                  fontSize: 9.sp,
                                  color: ThemeConstants.blackColor,
                                  fontWeight: FontWeight.w500,
                                ),
                                items: months.map((String month) {
                                  return DropdownMenuItem<String>(
                                    value: month,
                                    child: GlobalText(
                                      text: month,
                                      fontSize: 9.sp,
                                      color: ThemeConstants.blackColor,
                                      fontWeight: FontWeight.w500,
                                    ),
                                  );
                                }).toList(),
                                onChanged: (value) {
                                  setState(() {
                                    // selectedMonth = value;
                                  });
                                  if (value != null) {
                                    workProvider.endMonthData = value;
                                  }
                                },
                                decoration: InputDecoration(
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
                                  border: OutlineInputBorder(
                                      borderSide: BorderSide(
                                          color: ThemeConstants.textFeildBorder,
                                          width: 0.2.w)),
                                  fillColor: ThemeConstants.textFeildFillColor,
                                  contentPadding: EdgeInsets.symmetric(
                                    horizontal: 2.2.w,
                                    vertical: 1.8.h,
                                  ),
                                  enabledBorder: OutlineInputBorder(
                                    borderRadius: BorderRadius.circular(6),
                                    borderSide: BorderSide(
                                        color: ThemeConstants.textFeildBorder,
                                        width: 0.2.w),
                                  ),
                                  focusedBorder: OutlineInputBorder(
                                    borderRadius: BorderRadius.circular(6),
                                    borderSide: BorderSide(
                                        color: ThemeConstants.textFeildBorder,
                                        width: 0.2.w),
                                  ),
                                ),
                              ),
                            ),
                            const SizedBox(width: 12),
                            Expanded(
                              child: DropdownButtonFormField<String>(
                                value: workProvider.endsYear.isNotEmpty
                                    ? workProvider.endsYear
                                    : null, // important: if empty, pass null
                                hint: GlobalText(
                                  text: "year",
                                  fontSize: 9.sp,
                                  color: ThemeConstants.blackColor,
                                  fontWeight: FontWeight.w500,
                                ),

                                items: years.map((String year) {
                                  return DropdownMenuItem<String>(
                                    value: year,
                                    child: GlobalText(
                                      text: year,
                                      fontSize: 9.sp,
                                      color: ThemeConstants.blackColor,
                                      fontWeight: FontWeight.w500,
                                    ),
                                  );
                                }).toList(),
                                onChanged: (value) {
                                  setState(() {
                                    // selectedYear = value;
                                  });
                                  if (value != null) {
                                    workProvider.endsYearDataFUn = value;
                                  }
                                },
                                decoration: InputDecoration(
                                  filled: true,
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
                                  border: OutlineInputBorder(
                                      borderSide: BorderSide(
                                          color: ThemeConstants.textFeildBorder,
                                          width: 0.2.w)),
                                  fillColor: ThemeConstants.textFeildFillColor,
                                  contentPadding: EdgeInsets.symmetric(
                                    horizontal: 2.2.w,
                                    vertical: 1.8.h,
                                  ),
                                  enabledBorder: OutlineInputBorder(
                                    borderRadius: BorderRadius.circular(6),
                                    borderSide: BorderSide(
                                        color: ThemeConstants.textFeildBorder,
                                        width: 0.2.w),
                                  ),
                                  focusedBorder: OutlineInputBorder(
                                    borderRadius: BorderRadius.circular(6),
                                    borderSide: BorderSide(
                                        color: ThemeConstants.textFeildBorder,
                                        width: 0.2.w),
                                  ),
                                ),
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),

                  SizedBox(
                    height: 2.1.h,
                  ),
                  // workProvider.isloading
                  //     ? Center(child: SmallLoader())
                  //     :

                  GlobalNormalButton(
                      width: Get.width,
                      text: "Save",
                      onPressed: () {
                        context.read<WorkExperineceProvider>().jobTitle =
                            jobTitleTextController.text.toString();
                        context.read<WorkExperineceProvider>().jobRolesFun =
                            jobroleController.text.toString();

                        context
                                .read<WorkExperineceProvider>()
                                .jobDescrptionTitle =
                            jobTitleTextController.text.toString();
                        context.read<WorkExperineceProvider>().compnayNameData =
                            companyNameController.text.toString();
                        context
                                .read<WorkExperineceProvider>()
                                .industryNameData =
                            industrytypeController.text.toString();
                        context.read<WorkExperineceProvider>().ExperienceFun =
                            experienceCOntroller.text.toString();

                        context
                                .read<WorkExperineceProvider>()
                                .currentlyWorking =
                            workProvider.currentlyWorking.toInt();
                        context
                                .read<WorkExperineceProvider>()
                                .employeeTypeList =
                            workProvider.employeeTypeList.toList();
                        context.read<WorkExperineceProvider>().NoticeperiodFun =
                            noticeperiodController.text.toString();
                        context.read<WorkExperineceProvider>().CurrentSalFun =
                            currentSalaryController.text.toString();

                        // api call
                        workProvider.SaveWorkExperienceEdit(context);
                      })
                ],
              ),
            );
          },
        ),
      ),
    );
  }
}
