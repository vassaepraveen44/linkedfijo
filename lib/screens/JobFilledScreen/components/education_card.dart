import 'package:flutter/material.dart';
import 'package:flutter_starter_kit/components/text/gradient_text_widget.dart';
import 'package:flutter_starter_kit/components/text/text_widget.dart';
import 'package:flutter_starter_kit/constants/image_constants.dart';
import 'package:flutter_starter_kit/constants/theme_constants.dart';
import 'package:flutter_starter_kit/providers/profile_provider.dart';
import 'package:flutter_starter_kit/screens/DomesticJobCategoriesScreen/components/domestic_shimmer.dart';
import 'package:flutter_starter_kit/screens/JobPrefrencesScreen/Provider/educate_provider.dart';
import 'package:flutter_starter_kit/screens/JobPrefrencesScreen/components/education_component.dart';
import 'package:provider/provider.dart';
import 'package:sizer/sizer.dart';

import '../../../utils/helpers/twl.dart';
import '../../JobPrefrencesScreen/components/education_edit_component.dart';

class EducationCard extends StatefulWidget {
  final VoidCallback onAddTap;

  const EducationCard({
    super.key,
    required this.onAddTap,
  });

  @override
  State<EducationCard> createState() => _EducationCardState();
}

class _EducationCardState extends State<EducationCard> {
  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) async {
      await context.read<ProfileProvider>().ViewJobseekerProfile();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Consumer<EducateProvider>(
      builder: (BuildContext context, value, Widget? child) {
        return Container(
          width: double.infinity,
          decoration: ThemeConstants.gradientBorderDecoration,
          child: Padding(
            padding: EdgeInsets.all(12.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                GestureDetector(
                  onTap: () {
                    Twl.navigateToScreenAnimated(EducationComponent(),
                        context: context);
                  },
                  child: Container(
                    padding:
                        EdgeInsets.symmetric(horizontal: 3.w, vertical: 1.h),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(12),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.grey.withOpacity(0.1),
                          spreadRadius: 1,
                          blurRadius: 4,
                          offset: const Offset(0, 2),
                        ),
                      ],
                    ),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        GlobalText(
                          text: 'Education',
                          fontSize: 11.sp,
                          fontWeight: FontWeight.w600,
                        ),
                        Row(
                          children: [
                            Icon(
                              Icons.add,
                              color: Colors.green,
                              size: 2.h, // Reduced from 2.5.h
                            ),
                            GlobalText(
                              text: "Add",
                              fontSize: 9.sp, // Reduced from 10.sp
                              color: Colors.green,
                              fontWeight: FontWeight.w500,
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                ),
                SizedBox(height: 1.5.h),
                Consumer<ProfileProvider>(
                  builder: (BuildContext context, value, Widget? child) {
                    if (value.geteduactionDataList == null ||
                        value.geteduactionDataList.isEmpty) {
                      return Center(
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            GlobalText(
                              textAlign: TextAlign.center,
                              text: "No Education Feilds ",
                              color: Colors.black,
                              fontSize: 10.sp,
                              fontWeight: FontWeight.w600,
                            )
                          ],
                        ),
                      );
                    }

                    return (value.isLoading)
                        ? ShimmerJobCard(
                            height: 2.1.h,
                          )
                        : ListView.builder(
                            shrinkWrap: true,
                            itemCount: value.geteduactionDataList.length,
                            physics: NeverScrollableScrollPhysics(),
                            itemBuilder: (_, index) {
                              final edu = value.geteduactionDataList[index];
                              return Container(
                                  margin: EdgeInsets.only(bottom: 8),
                                  padding: EdgeInsets.all(12),
                                  decoration: BoxDecoration(
                                    color: Colors.white,
                                    borderRadius: BorderRadius.circular(12),
                                    boxShadow: [
                                      BoxShadow(
                                        color: Colors.grey.withOpacity(0.1),
                                        spreadRadius: 1,
                                        blurRadius: 4,
                                        offset: const Offset(0, 2),
                                      ),
                                    ],
                                  ),
                                  child: Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      Row(
                                        mainAxisAlignment:
                                            MainAxisAlignment.spaceBetween,
                                        crossAxisAlignment:
                                            CrossAxisAlignment.start,
                                        children: [
                                          Column(
                                            crossAxisAlignment:
                                                CrossAxisAlignment.start,
                                            children: [
                                              GlobalText(
                                                text: edu['degree'] ?? "",
                                                fontSize: 9.sp,
                                                color: Colors.grey,
                                                fontWeight: FontWeight.w600,
                                              ),
                                              SizedBox(height: 0.8.h),
                                              // GlobalText(
                                              //   text: ,
                                              //   fontSize: 10.sp,
                                              //   fontWeight: FontWeight.w600,
                                              // ),
                                            ],
                                          ),
                                          SizedBox(
                                            width: 6.w,
                                          ),
                                          Column(
                                            children: [
                                              Row(
                                                mainAxisAlignment:
                                                    MainAxisAlignment.end,
                                                crossAxisAlignment:
                                                    CrossAxisAlignment.end,
                                                children: [
                                                  GestureDetector(
                                                    onTap: () {
                                                      //id set and navigation
                                                      context
                                                          .read<
                                                              EducateProvider>()
                                                          .educationIdFun = edu[
                                                              'id']
                                                          .toString();

                                                      Twl.navigateToScreenAnimated(
                                                          EducationComponentEdit(),
                                                          context: context);
                                                    },
                                                    child: Row(
                                                      children: [
                                                        Image.asset(
                                                          ImageConstants
                                                              .editIcon,
                                                          height: 1.2.h,
                                                        ),
                                                        SizedBox(width: 0.8.w),
                                                        GradientText(
                                                          text: "Edit",
                                                          fontSize: 9.sp,
                                                          fontWeight:
                                                              FontWeight.w500,
                                                        ),
                                                        SizedBox(
                                                          width: 5.w,
                                                        ),
                                                      ],
                                                    ),
                                                  ),
                                                  GestureDetector(
                                                    onTap: () {
                                                      showDialog(
                                                        context: context,
                                                        builder: (BuildContext
                                                            context) {
                                                          return AlertDialog(
                                                            title: Text(
                                                                'Confirm Deletion'),
                                                            content: Text(
                                                                'Are you sure you want to delete?'),
                                                            actions: [
                                                              TextButton(
                                                                onPressed: () {
                                                                  // Close the dialog
                                                                  //id set and navigation
                                                                  Navigator.of(
                                                                          context)
                                                                      .pop();
                                                                  context
                                                                      .read<
                                                                          EducateProvider>()
                                                                      .educationIdFun = edu[
                                                                          'id']
                                                                      .toString();

                                                                  // api call
                                                                  context
                                                                      .read<
                                                                          EducateProvider>()
                                                                      .DeleteEducationById();
                                                                  context
                                                                      .read<
                                                                          EducateProvider>()
                                                                      .GetEducationById();
                                                                  context
                                                                      .read<
                                                                          ProfileProvider>()
                                                                      .ViewJobseekerProfile();
                                                                },
                                                                child:
                                                                    Text('Yes'),
                                                              ),
                                                              TextButton(
                                                                onPressed: () {
                                                                  Navigator.of(
                                                                          context)
                                                                      .pop(); // Close the dialog
                                                                },
                                                                child:
                                                                    Text('No'),
                                                              ),
                                                            ],
                                                          );
                                                        },
                                                      );
                                                    },
                                                    child: Row(
                                                      children: [
                                                        Image.asset(
                                                          ImageConstants
                                                              .circleDelete,
                                                          height: 1.5.h,
                                                        ),
                                                        SizedBox(width: 0.8.w),
                                                        GradientText(
                                                          text: "Delete",
                                                          fontSize: 9.sp,
                                                          fontWeight:
                                                              FontWeight.w500,
                                                        ),
                                                      ],
                                                    ),
                                                  ),
                                                ],
                                              ),
                                            ],
                                          )
                                        ],
                                      ),
                                      SizedBox(height: 0.8.h),
                                      Row(
                                        children: [
                                          Expanded(
                                            child: GlobalText(
                                              text: edu['college_name'] ?? "",
                                              fontSize: 10.sp,
                                              fontWeight: FontWeight.w500,
                                            ),
                                          ),
                                          GlobalText(
                                            text: edu['grade_cgpa'] ?? "",
                                            fontSize: 9.sp,
                                            color: Colors.grey,
                                            fontWeight: FontWeight.w500,
                                          ),
                                        ],
                                      ),
                                      SizedBox(height: 0.4.h),
                                      Row(
                                        mainAxisAlignment:
                                            MainAxisAlignment.spaceBetween,
                                        crossAxisAlignment:
                                            CrossAxisAlignment.center,
                                        children: [
                                          Expanded(
                                            child: GlobalText(
                                              text: edu['field_of_study'] ?? "",
                                              fontSize: 9.sp,
                                              color: Colors.grey,
                                            ),
                                          ),
                                          SizedBox(width: 1.5.w),
                                          GlobalText(
                                            text:
                                                edu['year_of_graduation'] ?? "",
                                            fontSize: 9.sp,
                                            color: Colors.grey,
                                          ),
                                        ],
                                      ),
                                    ],
                                  ));
                            });
                  },
                )
              ],
            ),
          ),
        );
      },
    );
  }

  Widget _buildEducationSection({
    required String title,
    required String college,
    required String branch,
    required String percentage,
    required String year,
    required bool isGraduation,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                GlobalText(
                  text: isGraduation ? 'Graduation' : 'Higher Secondary School',
                  fontSize: 9.sp,
                  color: Colors.grey,
                  fontWeight: FontWeight.w600,
                ),
                SizedBox(height: 0.8.h),
                GlobalText(
                  text: title,
                  fontSize: 10.sp,
                  fontWeight: FontWeight.w600,
                ),
              ],
            ),
            GestureDetector(
              onTap: () {},
              child: Row(
                children: [
                  Image.asset(
                    ImageConstants.editIcon,
                    height: 1.2.h,
                  ),
                  SizedBox(width: 0.8.w),
                  GradientText(
                    text: "Edit",
                    fontSize: 9.sp,
                    fontWeight: FontWeight.w500,
                  ),
                ],
              ),
            ),
          ],
        ),
        SizedBox(height: 0.8.h),
        Row(
          children: [
            Expanded(
              child: GlobalText(
                text: college,
                fontSize: 10.sp,
                fontWeight: FontWeight.w500,
              ),
            ),
            GlobalText(
              text: percentage,
              fontSize: 9.sp,
              color: Colors.grey,
              fontWeight: FontWeight.w500,
            ),
          ],
        ),
        SizedBox(height: 0.4.h),
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Expanded(
              child: GlobalText(
                text: branch,
                fontSize: 9.sp,
                color: Colors.grey,
              ),
            ),
            SizedBox(width: 1.5.w),
            GlobalText(
              text: year,
              fontSize: 9.sp,
              color: Colors.grey,
            ),
          ],
        ),
      ],
    );
  }
}
