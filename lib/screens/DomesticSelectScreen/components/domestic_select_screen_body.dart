import 'package:flutter/material.dart';
import 'package:sizer/sizer.dart';

import '../../../constants/image_constants.dart';
import '../../../utils/helpers/twl.dart';
import '../../DomesticHireCategoryScreen/domestic_hire_categories_screen.dart';
import '../../DomesticJobCategoriesScreen/domestic_job_categories_screen.dart';
import '../../PostNewJobsScreen/components/job_option_card.dart';

class DomesticOptionsScreenBody extends StatelessWidget {
  const DomesticOptionsScreenBody({super.key});

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      child: Padding(
        padding: EdgeInsets.symmetric(horizontal: 3.2.w, vertical: 4.1.h),
        child: Column(
          children: [
            JobOptionCard(
              title: 'I want a Job',
              subtitle: 'Your skills make every\nhome better.',
              imagePath: ImageConstants.wantJobImage,
              onTap: () {
                // Handle employer tap
                Twl.navigateToScreenAnimated(const DomesticJobCategoryScreen(),
                    context: context);
              },
            ),
            SizedBox(
              height: 3.1.h,
            ),
            JobOptionCard(
              title: 'I want to hire',
              subtitle: 'Find trusted help for your home.',
              imagePath: ImageConstants.hireJobImage,
              onTap: () {
                // Handle employer tap
                Twl.navigateToScreenAnimated(DomesticJobHireScreen(),
                    context: context);
              },
            ),
          ],
        ),
      ),
    );
  }
}
