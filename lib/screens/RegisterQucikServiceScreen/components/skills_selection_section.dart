import 'package:flutter/material.dart';
import 'package:flutter_starter_kit/components/buttons/global_button.dart';
import 'package:flutter_starter_kit/components/loaders/shimmer_loading.dart';
import 'package:flutter_starter_kit/components/text/gradient_text_widget.dart';
import 'package:get/get.dart';
import 'package:gradient_borders/gradient_borders.dart';
import 'package:provider/provider.dart';
import 'package:sizer/sizer.dart';
import '../../../components/text/text_widget.dart';
import '../../../constants/theme_constants.dart';
import '../../../providers/all_skill_provider.dart';

class SkillsSelectionSection extends StatelessWidget {
  final List<String> selectedSkills;
  final List<String> optionalSkills;
  final Function(String) onSkillSelected;
  final Function(String) onOptionalSkillSelected;
  final Function(String) onAddOtherSkill;
  final Future<void> Function() onSubmit;

  final VoidCallback onBackPressed;

  SkillsSelectionSection({
    Key? key,
    required this.selectedSkills,
    required this.optionalSkills,
    required this.onSkillSelected,
    required this.onOptionalSkillSelected,
    required this.onAddOtherSkill,
    required this.onSubmit,
    required this.onBackPressed,
  }) : super(key: key);

  @override
  final TextEditingController _otherSkillController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // Header
        GlobalText(
          text: 'Select Your Skills',
          fontSize: 16.sp,
          fontWeight: FontWeight.w600,
        ),
        SizedBox(height: 2.h),

        // Main skills with checkboxes
        Consumer<AllSkillProvider>(
          builder: (context, provider, _) {
            if (provider.getLoading) {
              // … your shimmer list …
              return ListView.builder(
                shrinkWrap: true,
                physics: NeverScrollableScrollPhysics(),
                itemCount: 5,
                itemBuilder: (context, index) {
                  return Padding(
                    padding: EdgeInsets.symmetric(vertical: 0.5.h),
                    child: Row(
                      children: [
                        ShimmerLoading(
                          height: 24,
                          width: 24,
                        ),
                        SizedBox(width: 4.w),
                        ShimmerLoading(
                          height: 20,
                          width: 60.w,
                        ),
                      ],
                    ),
                  );
                },
              );
            }
            final skills = provider.getSkillCategoryList;
            if (skills == null || skills.isEmpty) {
              return const Center(
                  child: GlobalText(text: "NO Skills Available"));
            }

            return ListView.builder(
              shrinkWrap: true,
              physics: NeverScrollableScrollPhysics(),
              itemCount: skills.length,
              itemBuilder: (context, index) {
                final skill = skills[index];
                final skillId = skill["id"] as int;
                final skillName = skill["name"] as String;
                final isSelected = provider.selectedSkillIds.contains(skillId);

                return ListTile(
                  visualDensity: VisualDensity(horizontal: -4, vertical: -3),
                  title: GlobalText(text: skillName, fontSize: 12.sp),
                  leading: Container(
                    width: 24,
                    height: 24,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(4),
                      gradient: isSelected ? ThemeConstants.kAppGradient : null,
                      border: isSelected
                          ? null
                          : Border.all(color: Colors.grey.shade400),
                      color: isSelected ? null : Colors.white,
                    ),
                    child: isSelected
                        ? const Center(
                            child: Icon(Icons.check,
                                size: 16, color: Colors.white),
                          )
                        : null,
                  ),
                  onTap: () {
                    provider.toggleSkillId(skillId);
                  },
                );
              },
            );
          },
        ),

        // Optional skills section
        SizedBox(height: 2.h),
        GlobalText(
          text: 'Optional',
          fontSize: 12.sp,
          fontWeight: FontWeight.w500,
        ),
        SizedBox(height: 1.h),

        // Optional skills chips
        // Wrap(
        //   spacing: 2.w,
        //   runSpacing: 1.h,
        //   children: [
        //     ...optionalSkills.map((skill) => _buildOptionalSkillChip(skill)),
        //   ],
        // ),
        /// 1) The horizontal chip list
        Consumer<AllSkillProvider>(
          builder: (BuildContext context, prov, Widget? child) {
            return Column(
              children: [
                SizedBox(
                  height: 40, // Adjust height as needed
                  child: ListView(
                    scrollDirection: Axis.horizontal,
                    children: prov.customSkills.map((skill) {
                      final isSelected = prov.selectedSkills.contains(skill);
                      return Padding(
                        padding: const EdgeInsets.only(right: 8),
                        child: GestureDetector(
                          onTap: () => prov.toggleSkill(skill),
                          child: Container(
                            padding: EdgeInsets.symmetric(
                                horizontal: 4.w, vertical: 1.h),
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(30),
                              color: isSelected
                                  ? ThemeConstants.primary
                                  : ThemeConstants.whiteBackgroundCLR,
                              border: isSelected
                                  ? null
                                  : Border.all(color: Colors.grey.shade400),
                            ),
                            child: Text(
                              skill,
                              style: TextStyle(
                                color: isSelected ? Colors.white : Colors.grey,
                                fontSize: 12.sp,
                              ),
                            ),
                          ),
                        ),
                      );
                    }).toList(),
                  ),
                ),

                // Add other skills
                SizedBox(height: 2.h),
                Row(
                  children: [
                    Expanded(
                      child: Container(
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(8),
                          border: Border.all(color: Colors.grey.shade300),
                        ),
                        child: TextField(
                          controller: _otherSkillController,
                          decoration: InputDecoration(
                            hintText: 'Add Other Skills',
                            contentPadding: EdgeInsets.symmetric(
                                horizontal: 4.w, vertical: 1.h),
                            border: InputBorder.none,
                          ),
                        ),
                      ),
                    ),
                    SizedBox(width: 2.w),
                    GestureDetector(
                      onTap: () {
                        final text = _otherSkillController.text.trim();
                        if (text.isNotEmpty) {
                          prov.addCustomSkill(text);
                          _otherSkillController.clear();
                        }
                        // if (_otherSkillController.text.isNotEmpty) {
                        //   onAddOtherSkill(_otherSkillController.text);
                        //   _otherSkillController.clear();
                        // }
                      },
                      child: Container(
                          padding: EdgeInsets.symmetric(
                              horizontal: 4.w, vertical: 1.h),
                          decoration: BoxDecoration(
                            border: const GradientBoxBorder(
                                gradient: ThemeConstants.kAppGradient),
                            color: Colors.white,
                            borderRadius: BorderRadius.circular(8),
                          ),
                          child: GradientText(text: "Add", fontSize: 12.sp)),
                    ),
                  ],
                ),
              ],
            );
          },
        ),

        // Submit button
        SizedBox(height: 4.h),
        // GestureDetector(
        //   onTap: onSubmit,
        //   child: Container(
        //     width: double.infinity,
        //     padding: EdgeInsets.symmetric(vertical: 1.5.h),
        //     decoration: BoxDecoration(
        //       gradient: ThemeConstants.kAppGradient,
        //       borderRadius: BorderRadius.circular(8),
        //     ),
        //     child: Center(
        //       child: GlobalText(
        //         text: 'Submit',
        //         fontSize: 14.sp,
        //         fontWeight: FontWeight.w500,
        //         color: Colors.white,
        //       ),
        //     ),
        //   ),
        // ),

        Center(
          child: GlobalAnimateButton(
              width: 100.w,
              text: "Submit",
              onPressed: (startloading, stoploading, btnstate) async {
                startloading();
                await onSubmit();
                stoploading();
              }),
        ),

        // Back button
        SizedBox(height: 2.h),
      ],
    );
  }

  Widget _buildOptionalSkillChip(String skill) {
    final isSelected = selectedSkills.contains(skill);

    return GestureDetector(
      onTap: () => onOptionalSkillSelected(skill),
      child: Container(
        padding: EdgeInsets.symmetric(horizontal: 4.w, vertical: 1.h),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(30),
          gradient: isSelected ? ThemeConstants.kAppGradient : null,
          border: isSelected ? null : Border.all(color: Colors.grey.shade400),
          color: isSelected ? null : Colors.white,
        ),
        child: GlobalText(
          text: skill,
          fontSize: 10.sp,
          color: isSelected ? Colors.white : Colors.black,
        ),
      ),
    );
  }
}
