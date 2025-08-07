import 'package:flutter/material.dart';
import 'package:flutter_starter_kit/constants/image_constants.dart';
import 'package:flutter_starter_kit/screens/IntrestedProfilesScreen/components/intrested_profiles_list_card.dart';
import 'package:sizer/sizer.dart';

class IntrestedProfileScreenBody extends StatelessWidget {
  const IntrestedProfileScreenBody({super.key});

  @override
  Widget build(BuildContext context) {
    return ListView.builder(
        shrinkWrap: true,
        scrollDirection: Axis.vertical,
        itemCount: 3,
        padding: EdgeInsets.zero, // Remove any default padding of the ListView
        physics: const ClampingScrollPhysics(),
        itemBuilder: (_, index) {
          return IntrestedProfilesListsCard(
            skills: "figma, adobe, illustrator",
            experience: 1,
            amount: "5",
            avatarHeight: 5.5.h,
            avatarLeft: 3.w,
            avatarTop: 1.h,
            avatarWidth: 12.w,
            imageUrl: ImageConstants.profile,
            title: 'UI/UX Designer',
            subtitle: 'Lavanya Reddy',
            location: 'Madhapur, Hyderabad',
            bookmarkTap: () {},
            viewStatus: 'Viewed',
            postedOn: 'April 10, 2025',
            postDetailsView: '2 days ago',
          );
        });
  }
}
