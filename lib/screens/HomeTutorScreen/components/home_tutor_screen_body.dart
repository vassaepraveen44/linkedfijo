import 'package:flutter/material.dart';
import 'package:sizer/sizer.dart';

import '../../../components/text/text_widget.dart';
import '../../../constants/image_constants.dart';
import '../../../constants/theme_constants.dart';
import '../../../utils/helpers/twl.dart';
import '../../HomeTutorProfileScreen/home_tutor_profile_screen.dart';
import '../../HomeTutorialFormScreen/home_form_tutorial_screen.dart';
import 'home_tutor_card.dart';
import 'tutor_top_card.dart';

class HomeTutorScreenBody extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          TutorTopCard(
            profileName: 'Hello John!',
            loactionDetails: 'Current Location',
            searchTap: () {},
            posttutorTap: () {
              Twl.navigateToScreenAnimated(HomeTutoralScreen(),
                  context: context);
            },
          ),
          SizedBox(
            height: 2.1.h,
          ),
          // Recent Listings
          Padding(
            padding: EdgeInsets.symmetric(horizontal: 3.1.w, vertical: 0),
            child: GlobalText(
              text: "Home Tutors",
              fontSize: 10.sp,
              fontWeight: FontWeight.w600,
              color: ThemeConstants.blackColor,
            ),
          ),
          SizedBox(
            height: 2.1.h,
          ),

          ListView.builder(
              shrinkWrap: true,
              scrollDirection: Axis.vertical,
              itemCount: 3,
              padding:
                  EdgeInsets.zero, // Remove any default padding of the ListView
              physics: const ClampingScrollPhysics(),
              itemBuilder: (_, index) {
                return GestureDetector(
                  onTap: () {
                    Twl.navigateToScreenAnimated(HomeTutorProfileScreen(),
                        context: context);
                  },
                  child: HomeTutorCard(
                    mode: "Home visits / Online tutoring (based on preference",
                    time: "Flexible (Morning/Evening slots available)",
                    gradelevel: "1st to 10th Grade",
                    avatarHeight: 5.5.h,
                    avatarLeft: 3.w,
                    avatarTop: 1.h,
                    avatarWidth: 12.w,
                    imageUrl: ImageConstants.pavan,
                    title: ' Math, Science, English',
                    subtitle: 'Pavan Reddy',
                    location: 'Madhapur, Hyderabad',
                    bookmarkTap: () {},
                    viewStatus: 'Viewed',
                    postedOn: 'April 10, 2025',
                    postDetailsView: '2 days ago',
                  ),
                );
              }),
        ],
      ),
    );
  }
}
