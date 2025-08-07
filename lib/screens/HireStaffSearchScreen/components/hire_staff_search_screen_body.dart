import 'package:flutter/material.dart';
import 'package:sizer/sizer.dart';

import '../../../components/forms/global_search_filed.dart';
import '../../../constants/image_constants.dart';
import '../../../utils/helpers/twl.dart';
import '../../HireStaffScreen/components/hire_staff_lists_card.dart';
import '../../StaffDetailsScreen/staff_details_screen.dart';
import 'hire_search_filter_Component.dart';

class HireStaffSearchScreenBody extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      child: Padding(
        padding: EdgeInsets.symmetric(horizontal: 2.5.w, vertical: 3.2.h),
        child: Column(
          children: [
            JobSearchField(
              onChanged: (value) => print(value),
              filterTap: () {
                showModalBottomSheet(
                  context: context,
                  isScrollControlled: true,
                  backgroundColor: Colors.transparent,
                  builder: (context) {
                    return HireSearchFilterComponent(
                      onClose: () {
                        Navigator.pop(context);
                      },
                    );
                  },
                );
              },
            ),
            SizedBox(height: 2.h),
            //list of jobs
            ListView.builder(
                shrinkWrap: true,
                scrollDirection: Axis.vertical,
                itemCount: 3,
                padding: EdgeInsets
                    .zero, // Remove any default padding of the ListView
                physics: const ClampingScrollPhysics(),
                itemBuilder: (_, index) {
                  return GestureDetector(
                    onTap: () {
                      Twl.navigateToScreenAnimated(const StaffDetailsScreen(),
                          context: context);
                    },
                    child: HireStaffListsCard(
                      skills: "figma, adobe, illustrator",
                      amount: "5",
                      experience: 1,
                      avatarHeight: 5.5.h,
                      avatarLeft: 3.w,
                      avatarTop: 1.h,
                      avatarWidth: 12.w,
                      imageUrl: ImageConstants.pavan,
                      title: 'UI/UX Designer',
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
      ),
    );
  }
}
