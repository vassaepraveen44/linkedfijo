import 'package:flutter/material.dart';
import 'components/job_categories_screen_body.dart';

class JobCatergoriesScreen extends StatelessWidget {
  const JobCatergoriesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return const Scaffold(
      body: SafeArea(child: JobCatergoriesScreenBody()),
    );
  }
}
