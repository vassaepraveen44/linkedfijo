// lib/widgets/filter_card_component.dart

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import 'package:flutter_starter_kit/components/buttons/global_button2.dart';
import 'package:flutter_starter_kit/components/text/text_widget.dart';
import 'package:flutter_starter_kit/constants/image_constants.dart';
import 'package:flutter_starter_kit/constants/theme_constants.dart';
import 'package:flutter_starter_kit/providers/service_list_provider.dart';

import 'package:provider/provider.dart';
import 'package:sizer/sizer.dart';

import '../../../constants/google_map_key.dart';

import '../Providers/quick_service_filter_provider.dart';
import 'map_textfeild_forms.dart'; // make sure this path is correct

class FilterQuickServiceComponent extends StatefulWidget {
  // final void Function(String selectedSkillId) onApply;
  final VoidCallback onClose;

  const FilterQuickServiceComponent({
    Key? key,
    // required this.onApply,
    required this.onClose,
  }) : super(key: key);

  @override
  State<FilterQuickServiceComponent> createState() =>
      _FilterQuickServiceComponentState();
}

class _FilterQuickServiceComponentState
    extends State<FilterQuickServiceComponent> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) async {
      // fetch skills list once widget is built
      await context.read<FilterProvider>().GetSkillsByServiceCategory();
    });
  }

  TextEditingController fromaddresscontroller = TextEditingController();
  double fromlatitudevalue = 0.0;
  double fromlongtitudevalue = 0.0;
  double tolatitudevalue = 0.0;
  double tolongtitudedevalue = 0.0;
  String _extractCityName(String address) {
    // Assuming address format is: "City, State, Country"
    List<String> parts = address.split(", ");
    return parts.isNotEmpty ? parts[0] : ""; // City name is the first part
  }

  @override
  Widget build(BuildContext context) {
    return Consumer<FilterProvider>(
      builder: (context, provider, child) {
        final categories = provider.filterOptions.keys.toList();
        final options = provider.currentOptions;
        final selectedOption = provider.selectedOption;
        final selectedFilters = provider.selectedFilters;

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
              // Header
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
                      onTap: widget.onClose,
                      child: Image.asset(
                        ImageConstants.clearIcon,
                        height: 3.5.h,
                      ),
                    ),
                  ],
                ),
              ),
              Divider(color: ThemeConstants.colorgreyshade200),

              // Body
              Expanded(
                child: Row(
                  children: [
                    // Category Menu
                    SizedBox(
                      width: 25.w,
                      child: ListView(
                        children: categories.map((category) {
                          final isSelected =
                              category == provider.selectedCategory;
                          return ListTile(
                            title: GlobalText(
                              text: category,
                              fontSize: 9.sp,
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

                    // Options + Search
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          SizedBox(height: 1.h),
                          // Search (optional)
                          provider.selectedCategory == "Skills"
                              ? Padding(
                                  padding:
                                      EdgeInsets.symmetric(horizontal: 2.1.w),
                                  child: TextField(
                                    decoration: InputDecoration(
                                      hintText: "Search...",
                                      hintStyle: TextStyle(
                                          fontSize: 9.sp,
                                          color: ThemeConstants.greytext),
                                      suffixIcon: Icon(
                                        Icons.search,
                                        size: 2.5.h,
                                      ),
                                      contentPadding:
                                          EdgeInsets.symmetric(horizontal: 3.w),
                                      border: OutlineInputBorder(
                                        borderRadius:
                                            BorderRadius.circular(28.w),
                                        borderSide: BorderSide(
                                            width: 0.1.w,
                                            color:
                                                ThemeConstants.textFeildBorder),
                                      ),
                                    ),
                                    onChanged: (value) {
                                      // TODO: implement search filter
                                    },
                                  ),
                                )
                              : SizedBox.shrink(),
                          SizedBox(height: 2.h),

                          // Option Radios
                          Expanded(
                            child: provider.selectedCategory == "Distance"
                                ? Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      SizedBox(
                                        height: 2.1.h,
                                      ),

                                      /// Min Salary
                                      GlobalText(
                                        text: "Distance : ",
                                        color: ThemeConstants.blackColor,
                                        fontSize: 9.sp,
                                        fontWeight: FontWeight.w500,
                                      ),
                                      SizedBox(
                                        height: 1.5.h,
                                      ),

                                      GlobalText(
                                        text:
                                            '${provider.maxDistance.toStringAsFixed(0)} km',
                                        color: ThemeConstants.blackColor,
                                        fontSize: 9.sp,
                                        fontWeight: FontWeight.w500,
                                      ),
                                      SizedBox(
                                        height: 2.5.h,
                                      ),
                                      Row(
                                        mainAxisAlignment:
                                            MainAxisAlignment.spaceBetween,
                                        children: [
                                          Expanded(
                                            child: Slider(
                                              value: provider.maxDistance,
                                              min: 0,
                                              max: 100,
                                              divisions: 100,
                                              onChanged: (value) {
                                                if (value >=
                                                    provider.minDistance) {
                                                  provider
                                                      .setMaxDistance(value);
                                                }
                                              },
                                              activeColor:
                                                  ThemeConstants.primary,
                                              inactiveColor: ThemeConstants
                                                  .sliderDeactiveColor,
                                            ),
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
                                          if (value == null) return;

                                          // 1) Store the name in the provider
                                          provider.selectOption(value);

                                          // 2) Branch by category
                                          if (provider.selectedCategory ==
                                              'Skills') {
                                            // Lookup the index of this skill name…
                                            final idx = options.indexOf(value);
                                            // …and fetch its ID from your parallel list
                                            final skillId =
                                                provider.filterOptionIds[
                                                    'Skills']![idx];
                                            // Log just the ID
                                            debugPrint(
                                                '▶️ Selected Skill ID: $skillId');
                                          } else {
                                            // For all others, just log the name
                                            debugPrint(
                                                '▶️ ${provider.selectedCategory}: $value');
                                          }
                                        },
                                        activeColor: ThemeConstants.primary,
                                        visualDensity:
                                            const VisualDensity(vertical: -4),
                                      );
                                    }).toList(),
                                  ),
                          )
                        ],
                      ),
                    ),
                  ],
                ),
              ),

              // Selected Chips
              SizedBox(
                height: 40,
                child: ListView.builder(
                  scrollDirection: Axis.horizontal,
                  padding: const EdgeInsets.symmetric(horizontal: 8),
                  itemCount: provider.categoryOrder.length,
                  itemBuilder: (context, index) {
                    final category = provider.categoryOrder[index];
                    final selectedValue = selectedFilters[category];

                    if (selectedValue == null) return const SizedBox.shrink();

                    return Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 4),
                      child: Chip(
                        label: GlobalText(
                          text: "$category: $selectedValue",
                          color: ThemeConstants.blackColor,
                          fontSize: 8.sp,
                          fontWeight: FontWeight.w500,
                        ),
                        backgroundColor: Colors.white,
                        shape: StadiumBorder(
                          side: BorderSide(color: Colors.blueAccent),
                        ),
                        deleteIcon: Icon(Icons.close, size: 18),
                        onDeleted: () => provider.removeFilter(category),
                      ),
                    );
                  },
                ),
              ),

              SizedBox(height: 2.1.h),

              // Bottom Actions
              Padding(
                padding: EdgeInsets.symmetric(horizontal: 3.5.w),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    // Clear
                    OutlinedButton(
                      style: OutlinedButton.styleFrom(
                        side: BorderSide(
                          width: 0.1.w,
                          color: ThemeConstants.primary,
                        ),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(8),
                        ),
                      ),
                      onPressed: () => provider.clearFilters(),
                      child: Padding(
                        padding: EdgeInsets.symmetric(
                          horizontal: 4.1.w,
                          vertical: 2.0.h,
                        ),
                        child: GlobalText(
                          text: "Clear filters",
                          fontSize: 9.sp,
                          fontWeight: FontWeight.w500,
                          color: ThemeConstants.primary,
                        ),
                      ),
                    ),
                    GlobalNormalButton(
                      text: "Apply",
                      onPressed: selectedOption != null
                          ? () {
                              final filterProv = context.read<FilterProvider>();
                              final listProv =
                                  context.read<ServiceListProvider>();
                              final category = filterProv.selectedCategory!;
                              final value = filterProv.selectedOption!;

                              switch (category) {
                                case 'Skills':
                                  // 1) find the index of the selected name
                                  final idx = filterProv
                                      .filterOptionIds['Skills']!
                                      .indexWhere((_) {
                                    // but better: find index in names list
                                    return filterProv.filterOptions['Skills']![
                                            filterProv
                                                .filterOptionIds['Skills']!
                                                .indexOf(_)] ==
                                        value;
                                  });
                                  // Actually simpler: use names list to get index
                                  final nameIndex = filterProv
                                      .filterOptions['Skills']!
                                      .indexOf(value);
                                  // 2) grab the matching ID
                                  final skillId = filterProv
                                      .filterOptionIds['Skills']![nameIndex];
                                  // 3) set it on your service list provider
                                  listProv.setskillId = skillId;
                                  debugPrint("▶️ Applying Skills ID: $skillId");
                                  break;

                                case 'Experience':
                                  listProv.setexp = value;
                                  debugPrint("▶️ Applying Experience: $value");
                                  break;

                                case 'Payment Modes':
                                  listProv.setpaymentModes = value;
                                  debugPrint(
                                      "▶️ Applying Payment Modes: $value");
                                  break;

                                case 'Gender':
                                  listProv.setgender = value;
                                  debugPrint("▶️ Applying Gender: $value");
                                  break;

                                case 'Languages':
                                  listProv.setlanguage = value;
                                  debugPrint("▶️ Applying Language: $value");
                                  break;

                                case 'Rating':
                                  listProv.setrating = value;
                                  debugPrint("▶️ Applying Rating: $value");
                                  break;

                                // add Location or other categories as needed...

                                default:
                                  debugPrint(
                                      "▶️ Unhandled category $category → $value");
                              }

                              // finally fetch with all filters applied
                              listProv.GetNearbyServiceProviderswithFilter(
                                  context);
                              widget.onClose();
                            }
                          : () {},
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
