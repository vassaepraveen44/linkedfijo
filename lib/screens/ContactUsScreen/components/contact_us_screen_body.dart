import 'package:flutter/material.dart';
import 'package:flutter_starter_kit/providers/cms_pages_provider.dart';
import 'package:provider/provider.dart';
import 'package:sizer/sizer.dart';

import '../../../components/text/text_widget.dart';
import '../../../constants/theme_constants.dart';
import '../../PrivacyPolicyScreen/components/cms_pages_shimmer.dart';

class ContactUsScreenBody extends StatelessWidget {
  const ContactUsScreenBody({super.key});

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (context) => CmsPagesProvider.contactUS(),
      child: Consumer<CmsPagesProvider>(
        builder: (BuildContext context, value, Widget? child) {
          if (value.isLoading) {
            return const CmsPagesShimmer();
          }
          return SingleChildScrollView(
            child: Padding(
              padding: EdgeInsets.symmetric(horizontal: 2.5.w, vertical: 2.1.h),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // name
                  GlobalText(
                    text: value.user,
                    fontSize: 8.sp,
                    fontWeight: FontWeight.w500,
                    color: ThemeConstants.blackColor,
                  ),
                  SizedBox(height: 1.h),
                  // email
                  GlobalText(
                    text: value.email,
                    fontSize: 8.sp,
                    fontWeight: FontWeight.w500,
                    color: ThemeConstants.blackColor,
                  ),
                  SizedBox(height: 1.h),
                  // phone
                  GlobalText(
                    text: value.contactNumber.toString(),
                    fontSize: 8.sp,
                    fontWeight: FontWeight.w500,
                    color: ThemeConstants.blackColor,
                  ),
                  SizedBox(height: 1.h),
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
