import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_starter_kit/components/no_internet_widget.dart';
import 'package:flutter_starter_kit/components/text/text_widget.dart';
import 'package:flutter_starter_kit/constants/image_constants.dart';
import 'package:flutter_starter_kit/constants/theme_constants.dart';
import 'package:get/get.dart';
import 'package:sizer/sizer.dart';

import '../../../utils/helpers/twl.dart';
import '../../RestaurantFormScreen/components/common_textfeild_restuarnt.dart';
import '../../WorkExperienceScreen/components/common_textform_feild.dart';
import 'edit_staff_profile_screen.dart';
import 'hire_profile_form_screen.dart';
import 'recruiter_profile_card.dart';

class HireStaffProfileScreenBody extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return InternetConnectionWrapper(
      child: SingleChildScrollView(
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: 2.5.w, vertical: 2.1.h),
          child: Column(
            children: [
              Align(
                alignment: Alignment.center,
                child: GlobalText(
                  textAlign: TextAlign.center,
                  text: "Company Info".tr,
                  fontSize: 9.sp,
                  fontWeight: FontWeight.w500,
                  color: ThemeConstants.blackColor,
                ),
              ),
              SizedBox(
                height: 2.1.h,
              ),
              RecruiterProfileCard(
                imageUrl: ImageConstants.companyLogo,
                companyTitle: 'InnovaTech Solutions',
                subTitle: 'Innovating the Future of Technology',
                editTap: () {
                  Twl.navigateToScreenAnimated(const HireProfileFormScreen(),
                      context: context);
                },
                typeOne: 'Industry:',
                typeTwo: 'Location:',
                typeThree: 'Year Established: ',
                typeFour: 'Company Size: ',
                description:
                    'XYZ Technologies is a leading provider of cutting-edge software solutions, helping businesses across the globe optimize operations through innovative technology. We specialize in cloud computing, artificial intelligence, and cybersecurity services. Our mission is to drive digital transformation and deliver scalable, efficient solutions that meet the evolving needs of the modern business world.',
                valueOne: 'Information Technology',
                valueTwo: 'Madhapur, hyderabad',
                valueThree: '2010',
                valueFour: '500+ Employees',
                isHeadings: true,
                recuritTitle: '',
              ),
              SizedBox(height: 3.1.h),
              RecruiterProfileCard(
                imageUrl: ImageConstants.companyLogo,
                companyTitle: 'InnovaTech Solutions',
                subTitle: 'Innovating the Future of Technology',
                editTap: () {
                  Twl.navigateToScreenAnimated(const EditStaffProfileScreen(),
                      context: context);
                },
                typeOne: 'Full Name: ',
                typeTwo: 'Email: ',
                typeThree: 'Phone Number: ',
                typeFour: 'Hiring for: ',
                description:
                    'John is a seasoned recruitment professional with over 7 years of experience in sourcing and hiring top talent for the IT and technology sectors. He is passionate about finding the right candidates who align with company culture and values.',
                valueOne: ' John Doe:',
                valueTwo: 'john.doe@globaltech.com',
                valueThree: '9754786467',
                valueFour: 'consultancy',
                isHeadings: false,
                recuritTitle: 'Recruiter Details',
              ),
            ],
          ),
        ),
      ),
    );
  }
}
