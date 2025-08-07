import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:provider/provider.dart';
import 'package:sizer/sizer.dart';

import '../../../components/text/gradient_text_widget.dart';
import '../../../components/text/text_widget.dart';
import '../../../constants/image_constants.dart';
import '../../../constants/theme_constants.dart';
import '../../../providers/profile_provider.dart';
import '../../../utils/helpers/twl.dart';
import '../../DomesticJobCategoriesScreen/components/domestic_shimmer.dart';
import '../../JobPrefrencesScreen/KnownLangauges_Provider/known_langauges_provider.dart';
import '../../JobPrefrencesScreen/components/known_langauges_component.dart';

class LangaugeKnowShowCard extends StatefulWidget {
  const LangaugeKnowShowCard({super.key});

  @override
  State<LangaugeKnowShowCard> createState() => _LangaugeKnowShowCardState();
}

class _LangaugeKnowShowCardState extends State<LangaugeKnowShowCard> {
  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) async {
      await context.read<ProfileProvider>().ViewJobseekerProfile();
    });
  }

  @override
  Widget build(BuildContext context) {
    final knownProvider = Provider.of<KnownLangaugesProvider>(context);
    return Container(
      width: double.infinity,
      decoration: ThemeConstants.gradientBorderDecoration,
      child: Padding(
        padding: EdgeInsets.all(12.0),
        child: Consumer<ProfileProvider>(
          builder: (BuildContext context, prov, Widget? child) {
            if (prov.isLoading) {
              return ShimmerJobCard(
                height: 4.h,
              );
            }

            if (prov.getlanguageLists == null ||
                prov.getlanguageLists == [] ||
                prov.getlanguageLists.isEmpty) {
              return Column(
                children: [
                  GlobalText(
                    text: "No Languages Found",
                    color: Colors.black,
                    fontWeight: FontWeight.w600,
                    fontSize: 10.sp,
                  ),
                ],
              );
            }
            return Column(
              children: [
                (prov.isLoading)
                    ? ShimmerJobCard(
                        height: 3.2.h,
                      )
                    : Container(
                        padding: EdgeInsets.symmetric(
                            horizontal: 4.w, vertical: 1.h), // Reduced padding
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(12),
                          boxShadow: [
                            BoxShadow(
                              color: Colors.grey.withOpacity(0.1),
                              spreadRadius: 1,
                              blurRadius: 4,
                              offset: const Offset(0, 2),
                            ),
                          ],
                        ),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            GlobalText(
                              text: 'Known Languages'.tr,
                              fontSize: 11.sp, // Reduced from 11.sp
                              fontWeight: FontWeight.w600,
                            ),
                            GestureDetector(
                              onTap: () {
                                knownProvider.setLanguage();
                                knownProvider.languageFun = "";
                                knownProvider.canRead = false;
                                knownProvider.canWrite = false;
                                knownProvider.canSpeak = false;
                                // knownProvider.scrollToKnown();
                                Twl.navigateToScreenAnimated(
                                    const KnownLangaugesComponent(),
                                    context: context);
                              },
                              child: Row(
                                children: [
                                  Image.asset(
                                    ImageConstants.addingIcon,
                                    height: 2.1.h,
                                  ),
                                  SizedBox(
                                    width: 1.2.w,
                                  ),
                                  GlobalText(
                                    text: "Add",
                                    fontSize: 9.sp,
                                    fontWeight: FontWeight.w500,
                                    color: ThemeConstants.addingColor,
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),
                      ),
                SizedBox(height: 1.5.h), // Reduced from 1.5.h

                ListView.builder(
                    shrinkWrap: true,
                    itemCount: prov.getlanguageLists.length,
                    scrollDirection: Axis.vertical,
                    itemBuilder: (_, index) {
                      return Container(
                        margin: EdgeInsets.symmetric(
                            horizontal: 3.w, vertical: 0.3.h),
                        padding: EdgeInsets.symmetric(
                            horizontal: 3.w,
                            vertical: 0.3.h), // Reduced padding
                        decoration: BoxDecoration(
                          color: Colors.transparent,
                          borderRadius: BorderRadius.circular(25),
                          border: Border.all(
                            color: ThemeConstants.greytext,
                            width: 1,
                          ),
                        ),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Center(
                              child: GlobalText(
                                text: prov.getlanguageLists[index]
                                        ['language_name'] ??
                                    "",
                                fontSize: 9.sp, // Reduced from 10.sp
                                color: ThemeConstants.greytext,
                                fontWeight: FontWeight.w400,
                              ),
                            ),
                            GestureDetector(
                              onTap: () {
                                showDialog(
                                  context: context,
                                  builder: (BuildContext context) {
                                    return AlertDialog(
                                      title: Text('Confirm Deletion'),
                                      content: Text(
                                          'Are you sure you want to delete?'),
                                      actions: [
                                        TextButton(
                                          onPressed: () {
                                            // Close the dialog
                                            //id set and navigation
                                            Navigator.of(context).pop();
                                            context
                                                    .read<KnownLangaugesProvider>()
                                                    .languageIdFun =
                                                prov.getlanguageLists[index]
                                                        ['id']
                                                    .toString();

                                            // api call
                                            context
                                                .read<KnownLangaugesProvider>()
                                                .DeleteLanguageById(context);

                                            context
                                                .read<ProfileProvider>()
                                                .ViewJobseekerProfile();
                                          },
                                          child: Text('Yes'),
                                        ),
                                        TextButton(
                                          onPressed: () {
                                            Navigator.of(context)
                                                .pop(); // Close the dialog
                                          },
                                          child: Text('No'),
                                        ),
                                      ],
                                    );
                                  },
                                );
                              },
                              child: Row(
                                children: [
                                  Image.asset(
                                    ImageConstants.circleDelete,
                                    height: 1.5.h,
                                  ),
                                  SizedBox(width: 0.8.w),
                                  GradientText(
                                    text: "Delete",
                                    fontSize: 9.sp,
                                    fontWeight: FontWeight.w500,
                                  ),
                                ],
                              ),
                            )
                          ],
                        ),
                      );
                    })
              ],
            );
          },
        ),
      ),
    );
  }
}
