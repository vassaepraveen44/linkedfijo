import 'package:flutter/material.dart';
import 'package:flutter_starter_kit/constants/theme_constants.dart';
import 'components/job_filled_screen_body.dart';

class JobFilledScreen extends StatelessWidget {
  const JobFilledScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: ThemeConstants.whiteBackgroundCLR,
      appBar: ThemeConstants.transparentAppBar,
      body: const JobFilledScreenBody(),
    );
  }
}
