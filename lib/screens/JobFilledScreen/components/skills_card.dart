import 'package:flutter/material.dart';
import 'package:flutter_starter_kit/components/text/gradient_text_widget.dart';
import 'package:flutter_starter_kit/components/text/text_widget.dart';
import 'package:flutter_starter_kit/constants/image_constants.dart';
import 'package:flutter_starter_kit/constants/theme_constants.dart';
import 'package:flutter_starter_kit/providers/profile_provider.dart';
import 'package:flutter_starter_kit/screens/DomesticJobCategoriesScreen/components/domestic_shimmer.dart';
import 'package:provider/provider.dart';
import 'package:sizer/sizer.dart';

class SkillsCard extends StatefulWidget {
  const SkillsCard({
    super.key,
  });

  @override
  State<SkillsCard> createState() => _SkillsCardState();
}

class _SkillsCardState extends State<SkillsCard> {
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
    return Container(
      width: double.infinity,
      decoration: ThemeConstants.gradientBorderDecoration,
      child: Padding(
        padding: EdgeInsets.all(12.0),
        child: Consumer<ProfileProvider>(
          builder: (BuildContext context, prov, Widget? child) {
            if (prov.getskillsProfieList == null ||
                prov.getskillsProfieList.isEmpty) {
              return Column(
                children: [
                  GlobalText(
                    text: "No Skills Found",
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
                              text: 'Skills',
                              fontSize: 11.sp, // Reduced from 11.sp
                              fontWeight: FontWeight.w600,
                            ),
                            GestureDetector(
                              onTap: () {},
                              child: Row(
                                children: [
                                  Image.asset(
                                    ImageConstants.editIcon,
                                    height: 1.2.h, // Reduced from 1.5.h
                                  ),
                                  SizedBox(width: 0.5.w), // Reduced from 1.w
                                  GradientText(
                                    text: "Edit",
                                    fontSize: 9.sp, // Reduced from 10.sp
                                    fontWeight: FontWeight.w500,
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),
                      ),
                SizedBox(height: 1.5.h), // Reduced from 1.5.h
                // Align(
                //   alignment: Alignment.centerLeft,
                //   child: Wrap(
                //     spacing: 1.5.w, // Reduced from 2.w
                //     runSpacing: 0.8.h, // Reduced from 1.h
                //     children:
                //         skills.map((skill) => _buildSkillChip(skill)).toList(),
                //   ),
                // ),
                GridView.builder(
                    gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                        crossAxisCount: 3,
                        mainAxisExtent: 25,
                        crossAxisSpacing: 10,
                        mainAxisSpacing: 10),
                    shrinkWrap: true,
                    itemCount: prov.getskillsProfieList.length,
                    itemBuilder: (_, i) {
                      return Container(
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
                        child: Center(
                          child: GlobalText(
                            text: prov.getskillsProfieList[i]['name'] ?? "",
                            fontSize: 9.sp, // Reduced from 10.sp
                            color: ThemeConstants.greytext,
                            fontWeight: FontWeight.w400,
                          ),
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

  Widget _buildSkillChip(String skill) {
    return Container(
      padding: EdgeInsets.symmetric(
          horizontal: 3.w, vertical: 0.3.h), // Reduced padding
      decoration: BoxDecoration(
        color: Colors.transparent,
        borderRadius: BorderRadius.circular(25),
        border: Border.all(
          color: ThemeConstants.greytext,
          width: 1,
        ),
      ),
      child: GlobalText(
        text: skill,
        fontSize: 9.sp, // Reduced from 10.sp
        color: ThemeConstants.greytext,
        fontWeight: FontWeight.w400,
      ),
    );
  }
}
