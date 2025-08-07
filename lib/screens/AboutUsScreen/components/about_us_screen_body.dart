import 'package:flutter/material.dart';
import 'package:flutter_starter_kit/providers/cms_pages_provider.dart';
import 'package:provider/provider.dart';
import 'package:sizer/sizer.dart';

import '../../../components/text/text_widget.dart';
import '../../../constants/theme_constants.dart';
import '../../PrivacyPolicyScreen/components/cms_pages_shimmer.dart';

class AboutUsScreenBody extends StatelessWidget {
  const AboutUsScreenBody({super.key});

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (context) => CmsPagesProvider.aboutUs(),
      child: Consumer<CmsPagesProvider>(
        builder: (BuildContext context, value, Widget? child) {
          if (value.isLoading) {
            return const CmsPagesShimmer();
          }
          return SingleChildScrollView(
            child: Padding(
              padding: EdgeInsets.symmetric(horizontal: 2.5.w, vertical: 2.1.h),
              child: Column(
                children: [
                  GlobalText(
                    text: value.content,
                    fontSize: 8.sp,
                    fontWeight: FontWeight.w500,
                    color: ThemeConstants.blackColor,
                  )
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}
