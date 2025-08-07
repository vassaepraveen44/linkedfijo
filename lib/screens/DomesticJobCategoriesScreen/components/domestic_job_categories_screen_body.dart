import 'package:flutter/material.dart';
import 'package:flutter_starter_kit/components/buttons/global_button2.dart';
import 'package:flutter_starter_kit/constants/image_constants.dart';
import 'package:flutter_starter_kit/constants/theme_constants.dart';
import 'package:flutter_starter_kit/providers/find_job_catgories_provider.dart';
import 'package:provider/provider.dart';
import 'package:shimmer/shimmer.dart';
import 'package:sizer/sizer.dart';

import '../../../components/cards/categories_card.dart';
import '../../../components/cards/job_hire_postion_card.dart';
import 'domestic_shimmer.dart';

class DomesticJobCategoryScreenBody extends StatelessWidget {
  const DomesticJobCategoryScreenBody({super.key});

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
        child: Padding(
      padding: EdgeInsets.symmetric(horizontal: 2.7.w, vertical: 2.1.h),
      child: ChangeNotifierProvider(
        create: (BuildContext context) => FindJobCatgoriesProvider()
          ..getAllDomesticJobCategories(loadMore: false, groupType: 'domestic'),
        child: Consumer<FindJobCatgoriesProvider>(
          builder: (BuildContext context, provider, Widget? child) {
            // final domesticList = provider.getFindJobCategoryList;
            if (provider.isLoading) {
              return ShimmerJobCard();
            }

            if (provider.getJobCategoryDomesticList == "null" ||
                provider.getJobCategoryDomesticList.isEmpty) {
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
                        image: AssetImage(ImageConstants.jobSampplePic),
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
                  itemCount: provider.getJobCategoryDomesticList.length,
                  shrinkWrap: true,
                  itemBuilder: (_, i) {
                    final domesticList = provider.getJobCategoryDomesticList[i];
                    return JobHirePostionCard(
                      imageUrl: domesticList['icon']??"",
                      title: domesticList['name']??"",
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
