import 'package:flutter/material.dart';
import 'package:flutter_starter_kit/providers/find_job_catgories_provider.dart';
import 'package:provider/provider.dart';
import 'package:sizer/sizer.dart';

import '../../../components/cards/categories_card.dart';
import '../../../components/cards/job_hire_postion_card.dart';
import '../../../constants/image_constants.dart';
import '../../DomesticJobCategoriesScreen/components/domestic_shimmer.dart';

class DomesticJobHireScreenBody extends StatelessWidget {
  const DomesticJobHireScreenBody({super.key});

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      child: Padding(
        padding: EdgeInsets.symmetric(horizontal: 2.7.w, vertical: 2.1.h),
        child: ChangeNotifierProvider(
          create: (BuildContext context) => FindJobCatgoriesProvider()
            ..getAllDomesticJobCategories(groupType: "domestic"),
          //this api domestic but group type is hotel and resturant
          child: Consumer<FindJobCatgoriesProvider>(
            builder: (BuildContext context, provider, Widget? child) {
              if (provider.isLoading) {
                return const ShimmerJobCard();
              }
              if (provider.findJobCategoryDomesticList.isEmpty) {
                return const Center(child: Text('No categories available.'));
              }
              return Column(
                children: [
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
                      physics: const ScrollPhysics(),
                      itemCount: provider.getJobCategoryDomesticList.length,
                      shrinkWrap: true,
                      itemBuilder: (_, i) {
                        final hireList = provider.getJobCategoryDomesticList[i];
                        return JobHirePostionCard(
                          imageUrl: hireList['icon'] ?? "",
                          title: hireList['name'] ?? "",
                          jobsCount: '(450 Postions)',
                          rating: '4.2',
                        );
                      }),
                  SizedBox(
                    height: 2.1.h,
                  ),
                ],
              );
            },
          ),
        ),
      ),
    );
  }
}
