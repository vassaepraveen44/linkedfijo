import 'package:flutter/material.dart';
import 'package:flutter_starter_kit/components/text/text_widget.dart';
import 'package:flutter_starter_kit/constants/theme_constants.dart';
import 'package:flutter_starter_kit/screens/EmployerDetailsScreen/components/employer_custom_feilds.dart';
import 'package:provider/provider.dart';
import 'package:sizer/sizer.dart';

import '../Providers/employer_Provider.dart';
import 'company_Details_form.dart';
import 'job_details_Form.dart';
import 'perks_component_form.dart';

class EmployerDetailsScreenBody extends StatefulWidget {
  const EmployerDetailsScreenBody({super.key});

  @override
  State<EmployerDetailsScreenBody> createState() =>
      _EmployerDetailsScreenBodyState();
}

class _EmployerDetailsScreenBodyState extends State<EmployerDetailsScreenBody> {
  void _handleTabSelection(EmployerProvider employeeProvider, int index) {
    // Check conditions for tab selection
    if (index == 1 && !employeeProvider.isCompanyDetailsComplete) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Please complete Company Details first'),
        ),
      );
      return;
    }
    if (index == 2 && !employeeProvider.isJobDetailsComplete) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Please complete Job Details first'),
        ),
      );
      return;
    }
    employeeProvider.setSelectedIndex(index);
  }

  @override
  Widget build(BuildContext context) {
    return Consumer<EmployerProvider>(
      builder: (BuildContext context, EmployerProvider employeeProvider,
          Widget? child) {
        return SingleChildScrollView(
          child: Padding(
            padding: EdgeInsets.symmetric(horizontal: 2.7.h, vertical: 2.0.h),
            child: Column(
              children: [
                Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // Company Details Tab
                    Expanded(
                      child: GestureDetector(
                        onTap: () => _handleTabSelection(employeeProvider, 0),
                        child: Container(
                          decoration: BoxDecoration(
                            color: Colors.white,
                            borderRadius: BorderRadius.circular(20),
                            gradient: employeeProvider.selectedIndex == 0
                                ? ThemeConstants.kAppGradient
                                : employeeProvider.isCompanyDetailsComplete
                                    ? ThemeConstants.greenGradient
                                    : ThemeConstants.greyAppGradient,
                            border: Border.all(
                                color: ThemeConstants.bordercolor,
                                width: 0.2.w),
                          ),
                          child: Padding(
                            padding: const EdgeInsets.all(8.0),
                            child: Center(
                              child: GlobalText(
                                text: "Company Details",
                                fontSize: 8.sp,
                                color: employeeProvider.selectedIndex == 0
                                    ? ThemeConstants.whiteBackgroundCLR
                                    : ThemeConstants.blackColor,
                                fontWeight: FontWeight.w500,
                              ),
                            ),
                          ),
                        ),
                      ),
                    ),
                    SizedBox(width: 2.h),
                    // Job Details Tab
                    Expanded(
                      child: GestureDetector(
                        onTap: () => _handleTabSelection(employeeProvider, 1),
                        child: Container(
                          decoration: BoxDecoration(
                            color: Colors.white,
                            borderRadius: BorderRadius.circular(20),
                            gradient: employeeProvider.selectedIndex == 1
                                ? ThemeConstants.kAppGradient
                                : employeeProvider.isJobDetailsComplete
                                    ? ThemeConstants.greenGradient
                                    : ThemeConstants.greyAppGradient,
                            border: Border.all(
                                color: ThemeConstants.bordercolor,
                                width: 0.2.w),
                          ),
                          child: Padding(
                            padding: const EdgeInsets.all(8.0),
                            child: Center(
                              child: GlobalText(
                                text: "Job Details",
                                fontSize: 8.sp,
                                color: employeeProvider.selectedIndex == 1
                                    ? ThemeConstants.whiteBackgroundCLR
                                    : ThemeConstants.blackColor,
                                fontWeight: FontWeight.w500,
                              ),
                            ),
                          ),
                        ),
                      ),
                    ),

                    //perks
                    SizedBox(width: 2.h),
                    Expanded(
                      child: GestureDetector(
                        onTap: () => _handleTabSelection(employeeProvider, 2),
                        // onTap: () {
                        //   employeeProvider.setSelectedIndex(2);
                        //   //  employeeProvider.notifyListeners();
                        // },
                        child: Container(
                          decoration: BoxDecoration(
                            color: Colors.white,
                            borderRadius: BorderRadius.circular(20),
                            gradient: employeeProvider.selectedIndex == 2
                                ? ThemeConstants.kAppGradient
                                : ThemeConstants.greyAppGradient,
                            // gradient: employeeProvider.selectedIndex == 2
                            //     ? ThemeConstants.kAppGradient
                            //     : employeeProvider.isCompanyDetailsComplete
                            //         ? ThemeConstants.greenGradient
                            //         : ThemeConstants.greyAppGradient,
                            border: Border.all(
                                color: ThemeConstants.bordercolor,
                                width: 0.2.w),
                          ),
                          child: Padding(
                            padding: const EdgeInsets.all(8.0),
                            child: Center(
                              child: GlobalText(
                                text: "Perks",
                                fontSize: 8.sp,
                                color: employeeProvider.selectedIndex == 2
                                    ? ThemeConstants.whiteBackgroundCLR
                                    : ThemeConstants.blackColor,
                                fontWeight: FontWeight.w500,
                              ),
                            ),
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
                SizedBox(height: 3.h),
                //company details
                employeeProvider.selectedIndex == 0
                    ? const CompanyDetailsForm()
                    : employeeProvider.selectedIndex == 1
                        ? const JobDetailsForm()
                        : const PerksComponentForm(),
              ],
            ),
          ),
        );
      },
    );
  }

 
}
