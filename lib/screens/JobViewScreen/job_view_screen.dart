import 'package:flutter/material.dart';
import 'package:flutter_starter_kit/constants/image_constants.dart';
import 'package:flutter_starter_kit/constants/theme_constants.dart';
import 'package:flutter_starter_kit/providers/home_job_listings_provider.dart';
import 'package:provider/provider.dart';
import 'package:sizer/sizer.dart';
import '../../utils/helpers/twl.dart';
import 'components/job_view_screen_body.dart';

class JobViewScreen extends StatefulWidget {
  const JobViewScreen({super.key});

  @override
  State<JobViewScreen> createState() => _JobViewScreenState();
}

class _JobViewScreenState extends State<JobViewScreen> {
  @override
  initState() {
    super.initState();
    // Any initialization logic can go here
    WidgetsBinding.instance.addPostFrameCallback((_) async {
      await context.read<HomeJobListingsProvider>().ViewJobPost();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        backgroundColor: ThemeConstants.whiteBackgroundCLR,
        appBar: AppBar(
          surfaceTintColor: ThemeConstants.whiteBackgroundCLR,
          backgroundColor: ThemeConstants.whiteBackgroundCLR,
          automaticallyImplyLeading: false,
          leading: InkWell(
            onTap: () {
              context
                  .read<HomeJobListingsProvider>()
                  .HomeJobListings(context: context);
              Twl.navigateBack();
            },
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Image.asset(
                ImageConstants.backarrow,
                color: ThemeConstants.backgroundColorDark,
                height: 1.h,
              ),
            ),
          ),
        ),
        body: const JobViewScreenBody());
  }
}
