import 'package:flutter/material.dart';
import 'package:flutter_starter_kit/components/text/custom_app_bar.dart';
import 'package:flutter_starter_kit/screens/JobPrefrencesScreen/skill_provider/skill_provider.dart';
import 'package:provider/provider.dart';
import 'package:sizer/sizer.dart';

import '../../../components/text/text_widget.dart';
import '../../../constants/theme_constants.dart';
import '../../JobPrefrencesScreen/components/skills_component.dart';

class SkillsAddScreen extends StatefulWidget {
  const SkillsAddScreen({super.key});

  @override
  State<SkillsAddScreen> createState() => _SkillsAddScreenState();
}

class _SkillsAddScreenState extends State<SkillsAddScreen> {
  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      context.read<SkillProvider>().GetSkillsByFindJobCategory();
      setState(() {});
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: ThemeConstants.whiteBackgroundCLR,
      appBar: AppBar(
        backgroundColor: ThemeConstants.whiteBackgroundCLR,
        surfaceTintColor: ThemeConstants.whiteBackgroundCLR,
        automaticallyImplyLeading: true,
        title: GlobalText(
          text: 'Add Skills',
          fontSize: 14.sp,
          fontWeight: FontWeight.bold,
        ),
      ),
      body: Column(
        children: [
          SizedBox(
            height: 2.1.h,
          ),
          JobMultiDropdown(),
          SizedBox(
            height: 2.1.h,
          ),
        ],
      ),
    );
  }
}
