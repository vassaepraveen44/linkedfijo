import 'package:flutter/material.dart';
import 'package:flutter_starter_kit/components/text/text_widget.dart';
import 'package:flutter_starter_kit/constants/theme_constants.dart';
import 'package:sizer/sizer.dart';

class FinancialCard extends StatelessWidget {
  final String financialType, financialValue;
  const FinancialCard(
      {super.key, required this.financialType, required this.financialValue});

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        GlobalText(
          text: financialType,
          color: ThemeConstants.greytext,
          fontSize: 9.sp,
          fontWeight: FontWeight.w500,
        ),
        GlobalText(
          text: financialValue,
          color: ThemeConstants.blackColor,
          fontSize: 9.sp,
          fontWeight: FontWeight.w500,
        )
      ],
    );
  }
}

//licencese card
class LegalandLicenseCard extends StatelessWidget {
  final String legalText;
  final IconData checkIcons;

  const LegalandLicenseCard(
      {super.key, required this.legalText, required this.checkIcons});

  @override
  Widget build(BuildContext context) {
    return Row(
      // mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Icon(
          checkIcons,
          size: 2.3.h,
          color: ThemeConstants.callcolor,
        ),
        SizedBox(
          width: 1.2.w,
        ),
        GlobalText(
          text: legalText,
          color: ThemeConstants.blackColor,
          fontSize: 9.sp,
          fontWeight: FontWeight.w500,
        )
      ],
    );
  }
}
