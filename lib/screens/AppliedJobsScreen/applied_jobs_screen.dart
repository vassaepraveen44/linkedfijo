import 'package:flutter/material.dart';
import 'package:flutter_starter_kit/components/text/custom_app_bar.dart';
import 'package:flutter_starter_kit/components/text/text_widget.dart';
import 'package:flutter_starter_kit/constants/image_constants.dart';
import 'package:flutter_starter_kit/constants/theme_constants.dart';
import 'package:flutter_starter_kit/providers/home_job_listings_provider.dart';
import 'package:flutter_starter_kit/utils/helpers/twl.dart';
import 'package:provider/provider.dart';
import 'package:sizer/sizer.dart';
import 'components/applied_jobs_screen_body.dart';

class AppliedJobsScreen extends StatefulWidget {
  const AppliedJobsScreen({super.key});

  @override
  State<AppliedJobsScreen> createState() => _AppliedJobsScreenState();
}

class _AppliedJobsScreenState extends State<AppliedJobsScreen> {


  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: ThemeConstants.whiteBackgroundCLR,
      appBar: AppBar(
        automaticallyImplyLeading: false,
        leading: GestureDetector(
          onTap: () {
            Twl.navigateBack();
          },
          child: Padding(
            padding: EdgeInsets.symmetric(horizontal: 2.w),
            child: Image.asset(
              ImageConstants.blackarrow,
              scale: 2.5,
            ),
          ),
        ),
        backgroundColor: ThemeConstants.whiteBackgroundCLR,
        title: GlobalText(
          text: 'Applies',
          fontSize: 14.sp,
          fontWeight: FontWeight.bold,
        ),
      ),
      body: const AppliedJobsScreenBody(),
    );
  }
}
