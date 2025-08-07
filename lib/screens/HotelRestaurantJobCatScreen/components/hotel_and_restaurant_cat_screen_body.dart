import 'package:flutter/material.dart';
import 'package:flutter_starter_kit/providers/find_job_catgories_provider.dart';
import 'package:flutter_starter_kit/screens/DomesticJobCategoriesScreen/components/domestic_shimmer.dart';
import 'package:provider/provider.dart';
import 'package:sizer/sizer.dart';

import '../../../components/cards/job_hire_postion_card.dart';
import '../../../constants/image_constants.dart';

class HotelAndRestaurantJobCatScreenBody extends StatelessWidget {
  const HotelAndRestaurantJobCatScreenBody({super.key});

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
        child: Padding(
      padding: EdgeInsets.symmetric(horizontal: 2.7.w, vertical: 2.1.h),
      child: ChangeNotifierProvider(
        create: (BuildContext context) => FindJobCatgoriesProvider()
          ..getAllDomesticJobCategories(groupType: "hotel_restaurent "),
        child: Consumer<FindJobCatgoriesProvider>(
          builder: (BuildContext context, FindJobCatgoriesProvider value,
              Widget? child) {
            if (value.isLoading) {
              return ShimmerJobCard();
            }
            if (value.getJobCategoryDomesticList.isEmpty) {
              return const Center(child: Text('No categories available.'));
            }
            return Column(children: [
              // Code for Basic screen body with four blocks
              Container(
                height: 28.5.h,
                width: double.infinity,
                decoration: BoxDecoration(
                    // color: ThemeConstants.primary,
                    image: const DecorationImage(
                        image: AssetImage(ImageConstants.hotelImagepic),
                        fit: BoxFit.cover),
                    borderRadius: BorderRadius.circular(20)),
              ),
              SizedBox(
                height: 2.1.h,
              ),
              GridView.builder(
                  gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                      crossAxisCount: 2,
                      mainAxisExtent: 19.5.h,
                      mainAxisSpacing: 3.2.w,
                      crossAxisSpacing: 3.2.w),
                  scrollDirection: Axis.vertical,
                  physics: ScrollPhysics(),
                  itemCount: value.getJobCategoryDomesticList.length,
                  shrinkWrap: true,
                  itemBuilder: (_, i) {
                    final hotelList = value.getJobCategoryDomesticList[i];
                    return JobHirePostionCard(
                      imageUrl: hotelList['icon'] ?? "",
                      title: hotelList['name'] ?? "",
                      jobsCount: '(450 Jobs)',
                      rating: '4.2',
                    );
                  }),
              SizedBox(
                height: 2.1.h,
              ),
            ]);
          },
        ),
      ),
    ));
  }
}
