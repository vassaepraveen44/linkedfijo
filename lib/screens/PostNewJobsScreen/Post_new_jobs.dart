import 'package:flutter/material.dart';
import 'package:flutter_starter_kit/components/text/text_widget.dart';
import 'package:flutter_starter_kit/constants/theme_constants.dart';
import 'components/post_new_jobs_body.dart';

class PostnewJobs extends StatelessWidget {
  const PostnewJobs({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: ThemeConstants.whiteBackgroundCLR,
        automaticallyImplyLeading: false,
        title: const GlobalText(text: 'Post Jobs', fontWeight: FontWeight.bold),
      ),
      body: const PostnewJobsBody(),
    );
  }
}
