import 'package:flutter/material.dart';
import '../../constants/theme_constants.dart';
import 'components/apply_history_screen_body.dart';

class ApplyHistoryScreen extends StatelessWidget {
  const ApplyHistoryScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: ThemeConstants.whiteBackgroundCLR,
      body: ApplyHistoryScreenBody(),
    );
  }
}
