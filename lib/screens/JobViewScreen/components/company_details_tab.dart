import 'package:flutter/material.dart';
import 'package:flutter_starter_kit/constants/image_constants.dart';

import 'company_details_card.dart';

class CompanyDetailsTab extends StatelessWidget {
  const CompanyDetailsTab({super.key});

  @override
  Widget build(BuildContext context) {
    return const Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        CompanyDetailsCard(
          imageUrl: ImageConstants.profileimage,
          companyName: 'TechWebLabs',
          industryType: 'Information Technology (IT) and Services',
          orgSize: '10-20',
          address: 'Madhapur,Ayyappa Society',
        )
      ],
    );
  }
}
