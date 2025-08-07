import 'package:diamond_node_slider/diamond_node_slider.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'package:sizer/sizer.dart';

import '../../../components/text/text_widget.dart';
import '../../../constants/image_constants.dart';
import '../../../constants/theme_constants.dart';
import '../../../utils/helpers/twl.dart';
import '../providers/hire_filter_provider.dart';

class HireSearchFilterComponent extends StatelessWidget {
  final VoidCallback onClose;

  const HireSearchFilterComponent({super.key, required this.onClose});

  @override
  Widget build(BuildContext context) {
    final provider = Provider.of<HireFilterProvider>(context);
    final categories = provider.filterOptions.keys.toList();
    final options = provider.currentOptions;
    final selectedOption = provider.selectedOption;
    final selectedCategory = provider.selectedCategory;

    return Consumer<HireFilterProvider>(
      builder: (BuildContext context, provider, Widget? child) {
        return Container(
          width: 100.w,
          height: 80.h,
          padding: EdgeInsets.all(2.w),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(3.w),
            boxShadow: [ThemeConstants.customBoxShadow],
          ),
          child: Column(
            children: [
              // top part
              Padding(
                padding:
                    EdgeInsets.symmetric(horizontal: 3.2.w, vertical: 2.0.h),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    GlobalText(
                      text: "All Filters",
                      fontSize: 9.sp,
                      fontWeight: FontWeight.w500,
                      color: ThemeConstants.blackColor,
                    ),
                    InkWell(
                      onTap: () {
                        Twl.navigateBack();
                      },
                      child: Image.asset(
                        ImageConstants.clearIcon,
                        height: 3.5.h,
                      ),
                    ),
                  ],
                ),
              ),
              Divider(
                color: ThemeConstants.colorgreyshade200,
              ),
              Expanded(
                child: Row(
                  children: [
                    /// LEFT MENU
                    SizedBox(
                      width: 25.w,
                      child: ListView(
                        children: categories.map((category) {
                          final isSelected = category == selectedCategory;
                          return ListTile(
                            title: GlobalText(
                              text: category,
                              fontSize: 9.sp, // Adjust the font size if needed
                              color: isSelected
                                  ? ThemeConstants.primary
                                  : ThemeConstants.blackColor,
                              fontWeight: isSelected
                                  ? FontWeight.w500
                                  : FontWeight.normal,
                            ),
                            onTap: () => provider.selectCategory(category),
                            contentPadding: EdgeInsets.symmetric(
                                vertical: 0.5.h, horizontal: 2.w),
                            dense: true,
                          );
                        }).toList(),
                      ),
                    ),

                    VerticalDivider(color: Colors.grey.shade300),

                    /// RIGHT FILTERS
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          SizedBox(height: 1.h),

                          /// Search Box (non-functional in this base version)
                          // Padding(
                          //   padding: EdgeInsets.symmetric(
                          //       horizontal: 2.1.w, vertical: 0),
                          //   child: TextField(
                          //     decoration: InputDecoration(
                          //       hintText: "Search...",
                          //       hintStyle: GoogleFonts.inter(
                          //         fontSize: 9.sp,
                          //         fontWeight: FontWeight.w400,
                          //         color: ThemeConstants.greytext,
                          //       ),
                          //       suffixIcon: Icon(
                          //         Icons.search,
                          //         size: 2.5.h,
                          //       ),
                          //       contentPadding:
                          //           EdgeInsets.symmetric(horizontal: 3.w),
                          //       border: OutlineInputBorder(
                          //         borderSide: BorderSide(
                          //             width: 0.1.w,
                          //             color: ThemeConstants.textFeildBorder),
                          //         borderRadius: BorderRadius.circular(28.w),
                          //       ),
                          //       enabledBorder: OutlineInputBorder(
                          //         borderSide: BorderSide(
                          //             width: 0.1.w,
                          //             color: ThemeConstants.textFeildBorder),
                          //         borderRadius: BorderRadius.circular(28.w),
                          //       ),
                          //       focusedBorder: OutlineInputBorder(
                          //         borderSide: BorderSide(
                          //             width: 0.1.w,
                          //             color: ThemeConstants.textFeildBorder),
                          //         borderRadius: BorderRadius.circular(28.w),
                          //       ),
                          //     ),
                          //     onChanged: (value) {
                          //       // Optional: Add search functionality
                          //     },
                          //   ),
                          // ),
                          // SizedBox(height: 2.h),

                          /// Filter Options
                          Expanded(
                            child: provider.selectedCategory ==
                                    "Salary Expectation"
                                ? Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      SizedBox(
                                        height: 2.1.h,
                                      ),

                                      /// Min Salary
                                      GlobalText(
                                        text: "Min salary :",
                                        color: ThemeConstants.blackColor,
                                        fontSize: 9.sp,
                                        fontWeight: FontWeight.w500,
                                      ),
                                      Row(
                                        mainAxisAlignment:
                                            MainAxisAlignment.spaceBetween,
                                        children: [
                                          //  Text('Min salary :'),
                                          Expanded(
                                            child: Slider(
                                              value: provider.minSalary,
                                              min: 0,
                                              max: 200000,
                                              divisions: 100,
                                              onChanged: (value) {
                                                if (value <=
                                                    provider.maxSalary) {
                                                  provider.setMinSalary(value);
                                                }
                                              },
                                              activeColor:
                                                  ThemeConstants.primary,
                                              inactiveColor: ThemeConstants
                                                  .sliderDeactiveColor,
                                            ),
                                          ),
                                          GlobalText(
                                            text:
                                                '₹${provider.minSalary.toInt()}',
                                            color: ThemeConstants.blackColor,
                                            fontSize: 9.sp,
                                            fontWeight: FontWeight.w500,
                                          ),
                                        ],
                                      ),

                                      const SizedBox(height: 16),
                                      GlobalText(
                                        text: 'Max salary :',
                                        color: ThemeConstants.blackColor,
                                        fontSize: 9.sp,
                                        fontWeight: FontWeight.w500,
                                      ),

                                      /// Max Salary
                                      Row(
                                        mainAxisAlignment:
                                            MainAxisAlignment.spaceBetween,
                                        children: [
                                          //  Text('Min salary :'),
                                          Expanded(
                                            child: Slider(
                                              value: provider.maxSalary,
                                              min: 0,
                                              max: 200000,
                                              divisions: 100,
                                              onChanged: (value) {
                                                if (value <=
                                                    provider.minSalary) {
                                                  provider.setMaxSalary(value);
                                                }
                                              },
                                              activeColor:
                                                  ThemeConstants.primary,
                                              inactiveColor: ThemeConstants
                                                  .sliderDeactiveColor,
                                            ),
                                          ),
                                          GlobalText(
                                            text:
                                                '₹${provider.maxSalary.toInt()}',
                                            color: ThemeConstants.blackColor,
                                            fontSize: 9.sp,
                                            fontWeight: FontWeight.w500,
                                          ),
                                        ],
                                      ),
                                    ],
                                  )
                                : ListView(
                                    children: options.map((option) {
                                      return RadioListTile<String>(
                                        title: GlobalText(
                                          text: option,
                                          fontSize: 9.sp,
                                          color: ThemeConstants.greytext,
                                          fontWeight: FontWeight.w500,
                                        ),
                                        value: option,
                                        groupValue: selectedOption,
                                        onChanged: (value) {
                                          if (value != null)
                                            provider.selectOption(value);
                                        },
                                        activeColor: ThemeConstants.primary,
                                        visualDensity:
                                            const VisualDensity(vertical: -4),
                                      );
                                    }).toList(),
                                  ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}
