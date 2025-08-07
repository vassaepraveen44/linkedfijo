import 'package:flutter/material.dart';
import 'package:flutter_starter_kit/constants/image_constants.dart';
import 'package:flutter_starter_kit/utils/helpers/twl.dart';
import 'package:sizer/sizer.dart';
import '../../../components/buttons/global_button2.dart';
import '../../EmployerDetailsScreen/employer_details_screen.dart';
import '../../JobSeekerDetailsScreen/job_seeker_details_screen.dart';
import '../../RegisterQucikServiceScreen/register_quick_service_screen.dart';
import 'job_option_card.dart';

class PostnewJobsBody extends StatelessWidget {
  const PostnewJobsBody({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: Column(
        children: [
          SizedBox(height: 3.h),
          JobOptionCard(
            title: 'Employer',
            subtitle: 'Post Your Job,\nFind the right fit.',
            imagePath: ImageConstants.employer,
            onTap: () {
              // Handle employer tap
              Twl.navigateToScreenAnimated(
                EmployerDetailsScreen(),
                context: context,
              );
            },
          ),
          JobOptionCard(
            title: 'Job Seeker',
            subtitle: 'Let Your Experience\nSpeak for your Next Job',
            imagePath: ImageConstants.jobseeker,
            onTap: () {
              // Handle job seeker tap
              // Twl.navigateToScreenAnimated(
              //   JobSeekerDetailsScreen(),
              //   context: context,
              // );
            },
          ),
          JobOptionCard(
            title: 'Register\nQuick Service',
            subtitle: 'Turn your talent\ninto daily income',
            imagePath: ImageConstants.registerqucikservice,
            onTap: () {
              Twl.navigateToScreenAnimated(const RegisterQuickServiceScren(),
                  context: context);
              // Handle quick service tap
            },
          ),
          const Spacer(),
          Padding(
            padding: EdgeInsets.only(bottom: 2.h),
            child: GlobalNormalButton(
              text: 'Back',
              width: 90.w,
              height: 6.h,
              onPressed: () {
                Navigator.pop(context);
              },
            ),
          ),
        ],
      ),
    );
  }
}
