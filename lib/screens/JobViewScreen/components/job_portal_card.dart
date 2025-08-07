import 'package:flutter/material.dart';
import 'package:flutter_starter_kit/components/text/custom_app_bar.dart';
import 'package:flutter_starter_kit/constants/image_constants.dart';
import 'package:flutter_starter_kit/constants/theme_constants.dart';
import 'package:flutter_starter_kit/providers/home_job_listings_provider.dart';
import 'package:flutter_starter_kit/screens/DomesticJobCategoriesScreen/components/domestic_shimmer.dart';
import 'package:gradient_borders/box_borders/gradient_box_border.dart';
import 'package:provider/provider.dart';
import 'package:sizer/sizer.dart';
import '../../../components/text/text_widget.dart';

class JobPortalCard extends StatefulWidget {
  const JobPortalCard({
    super.key,
  });

  @override
  State<JobPortalCard> createState() => _JobPortalCardState();
}

class _JobPortalCardState extends State<JobPortalCard> {
  @override
  initState() {
    super.initState();
    // Any initialization logic can go here
    WidgetsBinding.instance.addPostFrameCallback((_) async {
      // You can perform any actions after the widget is built
      await context.read<HomeJobListingsProvider>().ViewJobPost();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Consumer<HomeJobListingsProvider>(
      builder: (BuildContext context, HomeJobListingsProvider detailsProv,
          Widget? child) {
        if (detailsProv.isLoading) {
          return Center(
            child: ShimmerJobCard(
              height: 20.h,
              width: double.infinity,
            ),
          );
        }
        final requiredSkills =
            detailsProv.getViewJobDetails['required_skills'] as List<dynamic>?;

        final skillsText = requiredSkills != null
            ? requiredSkills
                .map((e) => e['name']?.toString() ?? '')
                .where((name) => name.isNotEmpty)
                .join(', ')
            : 'No skills listed';

        return Container(
          decoration: BoxDecoration(
            gradient: ThemeConstants.containerBackgroundGradient,
            borderRadius: BorderRadius.circular(20),
            border: const GradientBoxBorder(
                gradient: ThemeConstants.kAppGradient, width: 0.5),
          ),
          child: Padding(
            padding: const EdgeInsets.all(12.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                rowBuild(ImageConstants.fullTimeIcon,
                    detailsProv.getViewJobDetails['job_duration'] ?? ''),
                SizedBox(
                  height: 1.h,
                ),
                rowBuild(ImageConstants.vaccanyPersons,
                    "${detailsProv.getViewJobDetails['number_of_vacancies'] ?? ''} vacancy"),
                SizedBox(
                  height: 1.h,
                ),
                rowBuild(ImageConstants.monthStartsLogo,
                    "${detailsProv.getViewJobDetails['start_time'] ?? ''}"),
                SizedBox(
                  height: 1.h,
                ),
                // rowBuild(ImageConstants.loactionCheck,
                //     "Hyderabad,Chennai,Jaipur,Kolkata,Mumbai,Nagpur"),
                Row(
                  children: [
                    Padding(
                      padding: EdgeInsets.only(bottom: 2.4.h),
                      child: Image.asset(
                        ImageConstants.loactionCheck,
                        height: 2.h,
                        width: 2.h,
                        fit: BoxFit.contain,
                      ),
                    ),
                    SizedBox(
                      height: 5.1.h,
                      child: ListView.builder(
                          itemCount: detailsProv
                                  .getViewJobDetails['job_locations']?.length ??
                              0,
                          shrinkWrap: true,
                          scrollDirection: Axis.horizontal,
                          padding: EdgeInsets.symmetric(vertical: 0.1.h),
                          physics: const NeverScrollableScrollPhysics(),
                          itemBuilder: (_, i) {
                            final loc = detailsProv
                                .getViewJobDetails['job_locations'][i];

                            return Padding(
                              padding: EdgeInsets.only(bottom: 1.h),
                              child: GlobalText(
                                text:
                                    (loc['location']?.split('|')?.join(', ')) ??
                                        'Unknown Location',
                                fontSize: 9.5.sp,
                                fontWeight: FontWeight.w400,
                                overflow: TextOverflow.ellipsis,
                                maxLines: 1,
                              ),
                            );
                          }),
                    ),
                  ],
                ),
                // SizedBox(
                //   height: 1.h,
                // ),
                rowBuild(ImageConstants.partTimeIcon,
                    "${detailsProv.getViewJobDetails['experience_required'] ?? ""}"),
                SizedBox(
                  height: 1.h,
                ),
                rowBuild(ImageConstants.amountCash,
                    detailsProv.getViewJobDetails['job_type'] ?? ""),
                SizedBox(
                  height: 1.h,
                ),
                rowBuild(ImageConstants.interfaceWifi, skillsText),
                SizedBox(
                  height: 1.h,
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  Widget rowBuild(String imageUrl, String globalText) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Image.asset(
          imageUrl,
          height: 2.h,
          width: 2.h,
          fit: BoxFit.contain,
        ),
        SizedBox(
          width: 2.w,
        ),
        Expanded(
          child: GlobalText(
            overflow: TextOverflow.ellipsis,
            maxLines: 4,
            text: globalText,
            fontSize: 9.5.sp,
            fontWeight: FontWeight.w400,
          ),
        )
      ],
    );
  }
}
