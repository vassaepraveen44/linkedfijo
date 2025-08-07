import 'package:flutter/material.dart';
import 'package:flutter_starter_kit/components/text/gradient_text_widget.dart';
import 'package:flutter_starter_kit/components/text/text_widget.dart';
import 'package:flutter_starter_kit/constants/image_constants.dart';
import 'package:flutter_starter_kit/constants/theme_constants.dart';
import 'package:flutter_starter_kit/screens/DomesticJobCategoriesScreen/components/domestic_shimmer.dart';
import 'package:flutter_starter_kit/screens/JobSeekerDetailsScreen/components/work_experience_component.dart';
import 'package:provider/provider.dart';
import 'package:sizer/sizer.dart';

import '../../../providers/profile_provider.dart';
import '../../../utils/helpers/twl.dart';
import '../../JobPrefrencesScreen/Provider/educate_provider.dart';
import '../../JobPrefrencesScreen/Provider/work_experinece_provider.dart';
import '../../WorkExperienceScreen/components/work_experience_edit_screen.dart';
import '../../WorkExperienceScreen/work_experience_screen.dart';

class WorkExperienceCard extends StatefulWidget {
  final VoidCallback onAddTap;

  const WorkExperienceCard({
    super.key,
    required this.onAddTap,
  });

  @override
  State<WorkExperienceCard> createState() => _WorkExperienceCardState();
}

class _WorkExperienceCardState extends State<WorkExperienceCard> {
  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) async {
      await context.read<ProfileProvider>().ViewJobseekerProfile();
    });
  }

  String formatCreatedOn(String dateTimeStr) {
    try {
      final DateTime date = DateTime.parse(dateTimeStr);
      final String formattedMonth = _monthAbbreviation(date.month);
      final String year = date.year.toString();
      return "$formattedMonth $year - present";
    } catch (e) {
      return ""; // fallback for invalid date
    }
  }

  String _monthAbbreviation(int month) {
    const List<String> months = [
      'Jan',
      'Feb',
      'Mar',
      'Apr',
      'May',
      'Jun',
      'Jul',
      'Aug',
      'Sep',
      'Oct',
      'Nov',
      'Dec'
    ];
    return months[month - 1];
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        _buildHeader(),
        SizedBox(
          height: 3.h,
        ),
        Consumer<ProfileProvider>(
          builder: (BuildContext context, value, Widget? child) {
            if (value.getworkexperienceList == null ||
                value.getworkexperienceList.isEmpty) {
              return Column(
                children: [
                  GlobalText(
                    text: "No Work Experience ",
                    color: Colors.black,
                    fontSize: 10.sp,
                    fontWeight: FontWeight.w600,
                  )
                ],
              );
            }

            return (value.isLoading)
                ? ShimmerJobCard(
                    height: 25,
                  )
                : Container(
                    width: double.infinity,
                    decoration: ThemeConstants.gradientBorderDecoration,
                    child: Padding(
                      padding: const EdgeInsets.all(12.0), // Reduced from 12.0
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          SizedBox(height: 1.h), // Reduced from 1.5.h
                          ListView.builder(
                              shrinkWrap: true,
                              itemCount: value.getworkexperienceList.length,
                              physics: NeverScrollableScrollPhysics(),
                              padding: EdgeInsets.symmetric(vertical: 2.h),
                              itemBuilder: (_, index1) {
                                final work =
                                    value.getworkexperienceList[index1];
                                return Column(
                                  children: [
                                    // _buildExperienceTimeline(),
                                    IntrinsicHeight(
                                      child: Row(
                                        crossAxisAlignment:
                                            CrossAxisAlignment.start,
                                        children: [
                                          Column(
                                            children: [
                                              const Icon(Icons.business,
                                                  size: 18), // Reduced from 20
                                              Expanded(
                                                child: CustomPaint(
                                                  size: const Size(
                                                      1, double.infinity),
                                                  painter: DottedLinePainter(),
                                                ),
                                              ),
                                              Container(
                                                padding:
                                                    const EdgeInsets.all(4),
                                                decoration: BoxDecoration(
                                                  color: Colors.grey[300],
                                                  shape: BoxShape.circle,
                                                ),
                                                height: 10,
                                                width: 10,
                                              ),
                                            ],
                                          ),
                                          SizedBox(width: 2.w),
                                          Expanded(
                                            child: Column(
                                              crossAxisAlignment:
                                                  CrossAxisAlignment.start,
                                              children: [
                                                Row(
                                                  mainAxisAlignment:
                                                      MainAxisAlignment
                                                          .spaceBetween,
                                                  children: [
                                                    GlobalText(
                                                      text: work['job_title'] ??
                                                          "",
                                                      fontSize: 11.sp,
                                                    ),
                                                    Row(
                                                      children: [
                                                        GestureDetector(
                                                          onTap: () async {
                                                            context
                                                                .read<
                                                                    WorkExperineceProvider>()
                                                                .experienceIdFun = work[
                                                                    'id']
                                                                .toString();
                                                            print(
                                                                "particular id >> ${work['id'].toString()}");

                                                            Navigator.push(
                                                                context,
                                                                MaterialPageRoute(
                                                                    builder:
                                                                        (context) =>
                                                                            const WorkExperienceEditScreen()));
                                                          },
                                                          child: Row(
                                                            children: [
                                                              Image.asset(
                                                                ImageConstants
                                                                    .editIcon,
                                                                height: 2.2.h,
                                                                width: 2.2.w,
                                                              ),
                                                              SizedBox(
                                                                width: 1.w,
                                                              ),
                                                              GradientText(
                                                                text: "Edit",
                                                                fontSize: 10.sp,
                                                                fontWeight:
                                                                    FontWeight
                                                                        .w600,
                                                              ),
                                                            ],
                                                          ),
                                                        ),
                                                        SizedBox(
                                                          width: 4.w,
                                                        ),
                                                        GestureDetector(
                                                          onTap: () {
                                                            showDialog(
                                                              context: context,
                                                              builder:
                                                                  (BuildContext
                                                                      context) {
                                                                return AlertDialog(
                                                                  title: Text(
                                                                      'Confirm Deletion'),
                                                                  content: Text(
                                                                      'Are you sure you want to delete?'),
                                                                  actions: [
                                                                    TextButton(
                                                                      onPressed:
                                                                          () {
                                                                        // Close the dialog
                                                                        //id set and navigation
                                                                        Navigator.of(context)
                                                                            .pop();

                                                                        // api call
                                                                        context
                                                                            .read<
                                                                                WorkExperineceProvider>()
                                                                            .experienceIdFun = work[
                                                                                'id']
                                                                            .toString();
                                                                        print(
                                                                            "particular id >> ${work['id'].toString()}");

                                                                        context
                                                                            .read<WorkExperineceProvider>()
                                                                            .DeleteWorkExperienceById();
                                                                        context
                                                                            .read<WorkExperineceProvider>()
                                                                            .GetWorkExperienceById();
                                                                        context
                                                                            .read<ProfileProvider>()
                                                                            .ViewJobseekerProfile();
                                                                      },
                                                                      child: Text(
                                                                          'Yes'),
                                                                    ),
                                                                    TextButton(
                                                                      onPressed:
                                                                          () {
                                                                        Navigator.of(context)
                                                                            .pop(); // Close the dialog
                                                                      },
                                                                      child: Text(
                                                                          'No'),
                                                                    ),
                                                                  ],
                                                                );
                                                              },
                                                            );
                                                          },
                                                          child: Image.asset(
                                                            ImageConstants
                                                                .circleDelete,
                                                            height: 5.5.h,
                                                            width: 6.2.w,
                                                          ),
                                                        ),
                                                      ],
                                                    ),

                                                    //delete icon
                                                  ],
                                                ),
                                                SizedBox(
                                                    height: 1.5
                                                        .h), // Reduced from 2.h
                                                _buildSection('Job roles',
                                                    work['role_type'] ?? ""),
                                                SizedBox(
                                                    height: 1.5
                                                        .h), // Reduced from 2.h
                                                _buildSection('Industry',
                                                    work['industry'] ?? ""),
                                                SizedBox(
                                                    height: 1.5
                                                        .h), // Reduced from 2.h
                                                _buildSection('Description',
                                                    work['description'] ?? ""),
                                                SizedBox(
                                                    height: 1.5
                                                        .h), // Reduced from 2.h
                                                Row(
                                                  mainAxisAlignment:
                                                      MainAxisAlignment
                                                          .spaceBetween,
                                                  children: [
                                                    Container(
                                                      padding:
                                                          EdgeInsets.symmetric(
                                                        horizontal: 3.w,
                                                        vertical: 0.5.h,
                                                      ),
                                                      decoration: BoxDecoration(
                                                        color: Colors.white,
                                                        borderRadius:
                                                            BorderRadius
                                                                .circular(20),
                                                      ),
                                                      child: GlobalText(
                                                        text: formatCreatedOn(
                                                            work['created_on'] ??
                                                                ""),
                                                        fontSize: 9.sp,
                                                        color: ThemeConstants
                                                            .blackColor,
                                                      ),
                                                    ),
                                                  ],
                                                ),
                                              ],
                                            ),
                                          ),
                                        ],
                                      ),
                                    ),
                                    SizedBox(height: 1.5.h), // Reduced from 2.h
                                  ],
                                );
                              }),
                          _buildBottomInfoContainer(
                            'Total Years of Experience',
                            value.jobseekerProfileList.isNotEmpty
                                ? value.jobseekerProfileList[
                                        'total_experience_formatted']
                                    .toString()
                                : '',
                          ),
                          SizedBox(height: 0.8.h),
                          _buildBottomInfoContainer(
                            'Current salary',
                            value.jobseekerProfileList.isNotEmpty
                                ? value.jobseekerProfileList['current_salary']
                                    .toString()
                                : '',
                          ),
                          SizedBox(height: 0.8.h),
                          _buildBottomInfoContainer(
                            'Notice period',
                            value.jobseekerProfileList.isNotEmpty
                                ? value.jobseekerProfileList['notice_period'] ??
                                    ''
                                : '',
                          ),
                          // _buildBottomInfoContainer(
                          //   'Total Years of Experience',
                          //   value.getworkexperienceList,
                          // ),
                          // SizedBox(height: 0.8.h), // Reduced from 1.h
                          // _buildBottomInfoContainer(
                          //   'Current salary',
                          //   value.getworkexperienceList['current_salary '].toString(),
                          // ),
                          // SizedBox(height: 0.8.h), // Reduced from 1.h
                          // _buildBottomInfoContainer(
                          //   'Notice period',
                          //   value.getworkexperienceList['notice_period '] ?? "",
                          // ),
                          SizedBox(
                            height: 2.1.h,
                          ),
                        ],
                      ),
                    ),
                  );
          },
        ),
      ],
    );
  }

  Widget _buildHeader() {
    return GestureDetector(
      onTap: widget.onAddTap,
      child: Container(
        padding: EdgeInsets.symmetric(
          horizontal: 3.w, // Reduced from 4.w
          vertical: 0.8.h, // Reduced from 1.h
        ),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(8),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            GlobalText(
              text: 'Work Experience',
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
    );
  }

  Widget _buildExperienceTimeline() {
    return IntrinsicHeight(
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Column(
            children: [
              const Icon(Icons.business, size: 18), // Reduced from 20
              Expanded(
                child: CustomPaint(
                  size: const Size(1, double.infinity),
                  painter: DottedLinePainter(),
                ),
              ),
              Container(
                padding: const EdgeInsets.all(4),
                decoration: BoxDecoration(
                  color: Colors.grey[300],
                  shape: BoxShape.circle,
                ),
                height: 10,
                width: 10,
              ),
            ],
          ),
          SizedBox(width: 2.w),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // _buildTitleRow(),
                // SizedBox(height: 1.5.h), // Reduced from 2.h
                // _buildSection('Job roles', widget.jobRoles),
                // SizedBox(height: 1.5.h), // Reduced from 2.h
                // _buildSection('Industry', widget.industry),
                // SizedBox(height: 1.5.h), // Reduced from 2.h
                // _buildSection('Skills', widget.description),
                // SizedBox(height: 1.5.h), // Reduced from 2.h
                // _buildDurationChip(),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildBottomInfoContainer(String label, String value) {
    return Container(
      padding: EdgeInsets.symmetric(
        horizontal: 3.w,
        vertical: 1.2.h, // Reduced from 1.5.h
      ),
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
            text: label,
            fontSize: 10.sp,
            color: Colors.grey,
          ),
          Row(
            children: [
              GlobalText(
                text: value,
                fontSize: 10.sp,
                fontWeight: FontWeight.w500,
              ),
              SizedBox(width: 2.w),
              ShaderMask(
                shaderCallback: (Rect bounds) {
                  return ThemeConstants.kAppGradient.createShader(bounds);
                },
                child: Icon(
                  Icons.arrow_forward_ios,
                  size: 1.5.h,
                  color: Colors.white,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  // Widget _buildTitleRow() {
  //   return Row(
  //     mainAxisAlignment: MainAxisAlignment.spaceBetween,
  //     children: [
  //       GlobalText(
  //         text: widget.title,
  //         fontSize: 11.sp,
  //       ),
  //       GestureDetector(
  //         onTap: widget.onEditTap,
  //         child: Row(
  //           children: [
  //             Image.asset(
  //               ImageConstants.editIcon,
  //               height: 2.2.h,
  //               width: 2.2.w,
  //             ),
  //             SizedBox(
  //               width: 1.w,
  //             ),
  //             GradientText(
  //               text: "Edit",
  //               fontSize: 10.sp,
  //               fontWeight: FontWeight.w600,
  //             ),
  //           ],
  //         ),
  //       ),
  //     ],
  //   );
  // }

  Widget _buildSection(String title, String items) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        GlobalText(
          text: title,
          fontSize: 10.sp,
          color: Colors.grey,
        ),
        SizedBox(height: 0.5.h),
        GlobalText(
          text: '• $items',
          fontSize: 10.sp,
        ),
        // ...items.map((item) => Padding(
        //       padding: EdgeInsets.only(left: 2.w, bottom: 0.5.h),
        //       child: GlobalText(
        //         text: '• $item',
        //         fontSize: 10.sp,
        //       ),
        //     )
      ],
    );
  }
}

class DottedLinePainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final Paint paint = Paint()
      ..color = Colors.grey
      ..strokeWidth = 1
      ..style = PaintingStyle.stroke;

    const double dashHeight = 5;
    const double dashSpace = 3;
    double startY = 0;

    while (startY < size.height) {
      canvas.drawLine(
        Offset(size.width / 2, startY),
        Offset(size.width / 2, startY + dashHeight),
        paint,
      );
      startY += dashHeight + dashSpace;
    }
  }

  @override
  bool shouldRepaint(CustomPainter oldDelegate) => false;
}
