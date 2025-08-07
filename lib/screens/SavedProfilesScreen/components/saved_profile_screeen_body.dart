import 'package:flutter/material.dart';
import 'package:flutter_starter_kit/constants/image_constants.dart';
import 'package:flutter_starter_kit/screens/SavedProfilesScreen/components/saved_profile_list_card.dart';
import 'package:sizer/sizer.dart';

class SavedProfilesScreenBody extends StatefulWidget {
  const SavedProfilesScreenBody({super.key});

  @override
  State<SavedProfilesScreenBody> createState() =>
      _SavedProfilesScreenBodyState();
}

bool yourWishlistState = true;

class _SavedProfilesScreenBodyState extends State<SavedProfilesScreenBody> {
  @override
  Widget build(BuildContext context) {
    return ListView.builder(
        shrinkWrap: true,
        scrollDirection: Axis.vertical,
        itemCount: 5,
        padding: EdgeInsets.zero, // Remove any default padding of the ListView
        physics: const ClampingScrollPhysics(),
        itemBuilder: (_, index) {
          return GestureDetector(
              onTap: () {
                // Twl.navigateToScreenAnimated(const JobViewScreen(),
                //     context: context);
              },
              child: SavedProfilesListsCard(
                isWishlisted: yourWishlistState, // Control the
                onWishlistChanged: (newValue) {
                  // Handle the wishlist state change
                  setState(() {
                    // Update your state here
                    yourWishlistState = newValue;
                  });
                },
                skills: "figma, adobe, illustrator",
                amount: "5",
                experience: 1,
                avatarHeight: 5.1.h,
                avatarLeft: 3.w,
                avatarTop: 1.2.h,
                avatarWidth: 12.w,
                imageUrl: ImageConstants.profile,
                title: 'UI/UX Designer',
                subtitle: 'techWeblabs',
                location: 'Madhapur, Hyderabad',
                bookmarkTap: () {},
                viewStatus: 'Viewed',
                postedOn: 'April 10, 2025',
                postDetailsView: '2 days ago',
              ));
        });
  }
}
