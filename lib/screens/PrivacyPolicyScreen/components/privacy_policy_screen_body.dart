import 'package:flutter/material.dart';
import 'package:flutter_starter_kit/components/text/text_widget.dart';
import 'package:flutter_starter_kit/constants/theme_constants.dart';
import 'package:flutter_starter_kit/providers/cms_pages_provider.dart';
import 'package:provider/provider.dart';
import 'package:sizer/sizer.dart';
import 'package:shimmer/shimmer.dart';

import 'cms_pages_shimmer.dart';

class PrivacyPolicyScreenBody extends StatelessWidget {
  const PrivacyPolicyScreenBody({super.key});

  // Widget _buildShimmerEffect() {
  //   return
  // }

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (_) => CmsPagesProvider.privacyPolicy(),
      child: Consumer<CmsPagesProvider>(
        builder: (BuildContext context, value, Widget? child) {
          if (value.isLoading) {
            return CmsPagesShimmer();
          }

          return SingleChildScrollView(
            child: Padding(
              padding: EdgeInsets.symmetric(horizontal: 2.5.w, vertical: 2.1.h),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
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
