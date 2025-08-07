import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_google_places_sdk/flutter_google_places_sdk.dart';

import 'package:google_fonts/google_fonts.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart' as gmaps;
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:provider/provider.dart';
import 'package:sizer/sizer.dart';
import 'package:http/http.dart' as http;

import '../../../components/buttons/global_button2.dart';
import '../../../components/text/text_widget.dart';
import '../../../constants/google_map_key.dart';
import '../../../constants/image_constants.dart';
import '../../../constants/theme_constants.dart';
import '../../../utils/helpers/twl.dart';
import '../../EmployerDetailsScreen/Providers/employer_Provider.dart';
import '../../EmployerDetailsScreen/components/employer_custom_feilds.dart';
import '../../EmployerDetailsScreen/components/job_details_Form.dart';
import '../../WorkExperienceScreen/components/common_textform_feild.dart';
import '../providers/find_job_search_provider.dart';

class FindJobSearchFilterComponent extends StatefulWidget {
  final VoidCallback onClose;

  const FindJobSearchFilterComponent({super.key, required this.onClose});

  @override
  State<FindJobSearchFilterComponent> createState() =>
      _FindJobSearchFilterComponentState();
}

class _FindJobSearchFilterComponentState
    extends State<FindJobSearchFilterComponent> {
  TextEditingController optionalskillsController = TextEditingController();
  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) async {
      await context.read<EmployerProvider>().GetFilterSkillsByFindJobCategory();
    });
  }

  final _places =
      FlutterGooglePlacesSdk('AIzaSyC_9cAGZnlvSGLKRUMCxIgteTpaMvE83oY');
  // String? _city, _area;
  // gmaps.LatLng? _location;

  void _showAutocomplete(Function(String) onSelected) async {
    final result = await _places.findAutocompletePredictions('city name');
    // Show results using a bottom sheet or custom search UI
    // On selection, call `onSelected(predictionText)`
  }

  Map<String, List<String>> cityAreaMap = {};
  String? _selectedCity;
  String? _selectedArea;
  gmaps.LatLng? _location;
  String get combinedLocation => _selectedCity != null && _selectedArea != null
      ? "${_selectedCity}, ${_selectedArea}"
      : '';

  List<String> get areasForSelectedCity =>
      _selectedCity != null ? cityAreaMap[_selectedCity!] ?? [] : [];
  Future<List<String>> fetchNearbyAreas(gmaps.LatLng cityLatLng) async {
    const int radiusInMeters = 10000; // 10 km
    final url =
        'https://maps.googleapis.com/maps/api/place/nearbysearch/json?location=${cityLatLng.latitude},${cityLatLng.longitude}&radius=$radiusInMeters&type=neighborhood&key=${MapConstants.googleMapKey}';

    final response = await http.get(Uri.parse(url));

    if (response.statusCode == 200) {
      final jsonData = json.decode(response.body);
      final List<String> areas = [];

      for (var result in jsonData['results']) {
        if (result['name'] != null) {
          areas.add(result['name']);
        }
      }

      return areas.toSet().toList();
    } else {
      print('Error: ${response.body}');
      return [];
    }
  }

  Future<void> handleCitySelection(
      String cityName, gmaps.LatLng cityLatLng) async {
    final areas = await fetchNearbyAreas(cityLatLng);
    setState(() {
      cityAreaMap[cityName] = areas;
      _selectedCity = cityName;
      _selectedArea = null;
    });
  }

  void _showCityAutocomplete(
      Function(String cityName, gmaps.LatLng cityLatLng) onSelected) async {
    // Show a search dialog with a TextField
    showDialog(
      context: context,
      builder: (context) {
        String searchValue = '';
        return AlertDialog(
          title: Text('Search City'),
          content: StatefulBuilder(
            builder: (BuildContext context, StateSetter setState) {
              return TextField(
                decoration: InputDecoration(
                  hintText: 'Enter city name',
                  contentPadding:
                      EdgeInsets.symmetric(horizontal: 2.w, vertical: 1.h),
                ),
                onChanged: (value) {
                  setState(() {
                    searchValue = value;
                  });
                },
              );
            },
          ),
          actions: [
            TextButton(
              onPressed: () async {
                final searchResponse =
                    await _places.findAutocompletePredictions(searchValue);
                if (searchResponse.predictions.isNotEmpty) {
                  Navigator.pop(context); // Close current dialog
                  // Show results in a new dialog
                  showDialog(
                    context: context,
                    builder: (context) => AlertDialog(
                      title: Text('Select City'),
                      content: Container(
                        width: double.maxFinite,
                        child: ListView.builder(
                          shrinkWrap: true,
                          itemCount: searchResponse.predictions.length,
                          itemBuilder: (context, index) {
                            final prediction =
                                searchResponse.predictions[index];
                            return ListTile(
                              title: Text(prediction.fullText ?? ''),
                              onTap: () async {
                                final placeId = prediction.placeId;
                                final detailUrl =
                                    'https://maps.googleapis.com/maps/api/place/details/json?place_id=$placeId&key=${MapConstants.googleMapKey}';
                                final detailResp =
                                    await http.get(Uri.parse(detailUrl));
                                final detailJson = json.decode(detailResp.body);
                                final location = detailJson['result']
                                    ['geometry']['location'];
                                final latLng = gmaps.LatLng(
                                    location['lat'], location['lng']);

                                Navigator.pop(context);
                                onSelected(prediction.fullText ?? '', latLng);
                              },
                            );
                          },
                        ),
                      ),
                      actions: [
                        TextButton(
                          onPressed: () => Navigator.pop(context),
                          child: Text('Cancel'),
                        ),
                      ],
                    ),
                  );
                }
              },
              child: Text('OK'),
            ),
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: Text('Cancel'),
            ),
          ],
        );
      },
    );
  }

  String? _combinedLocation;
  SkillItem? _selectedSkill;
  @override
  Widget build(BuildContext context) {
    final provider = Provider.of<FindJobSearchProvider>(context);
    final categories = provider.filterOptions.keys.toList();
    final options = provider.currentOptions;
    final selectedOption = provider.selectedOption;
    final selectedCategory = provider.selectedCategory;
    final selectedFilters = provider.selectedFilters;

    return Consumer<FindJobSearchProvider>(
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
                            onTap: () {
                              provider.selectCategory(category);
                              print("category: $category");
                            },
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
                          provider.selectedCategory == "Department"
                              ? Padding(
                                  padding: EdgeInsets.symmetric(
                                      horizontal: 2.1.w, vertical: 0),
                                  child: TextField(
                                    decoration: InputDecoration(
                                      hintText: "Search...",
                                      hintStyle: GoogleFonts.inter(
                                        fontSize: 9.sp,
                                        fontWeight: FontWeight.w400,
                                        color: ThemeConstants.greytext,
                                      ),
                                      suffixIcon: Icon(
                                        Icons.search,
                                        size: 2.5.h,
                                      ),
                                      contentPadding:
                                          EdgeInsets.symmetric(horizontal: 3.w),
                                      border: OutlineInputBorder(
                                        borderSide: BorderSide(
                                            width: 0.1.w,
                                            color:
                                                ThemeConstants.textFeildBorder),
                                        borderRadius:
                                            BorderRadius.circular(28.w),
                                      ),
                                      enabledBorder: OutlineInputBorder(
                                        borderSide: BorderSide(
                                            width: 0.1.w,
                                            color:
                                                ThemeConstants.textFeildBorder),
                                        borderRadius:
                                            BorderRadius.circular(28.w),
                                      ),
                                      focusedBorder: OutlineInputBorder(
                                        borderSide: BorderSide(
                                            width: 0.1.w,
                                            color:
                                                ThemeConstants.textFeildBorder),
                                        borderRadius:
                                            BorderRadius.circular(28.w),
                                      ),
                                    ),
                                    onChanged: (value) {
                                      // Optional: Add search functionality
                                    },
                                  ),
                                )
                              : const SizedBox.shrink(),
                          SizedBox(height: 2.h),

                          /// Filter Options
                          Expanded(
                            child: provider.selectedCategory == "Skills"
                                ?

                                // Column(
                                //     crossAxisAlignment:
                                //         CrossAxisAlignment.start,
                                //     children: [
                                //       SizedBox(
                                //         height: 2.1.h,
                                //       ),
                                //       Consumer<EmployerProvider>(
                                //         builder:
                                //             (context, employeprovider, child) {
                                //           List<SkillItem> skills =
                                //               employeprovider.getfindSkillsList
                                //                   .map((item) => SkillItem(
                                //                         id: item['id']
                                //                             .toString(),
                                //                         name: item['name']
                                //                             .toString(),
                                //                       ))
                                //                   .toList();

                                //           return Expanded(
                                //             child: Column(
                                //               crossAxisAlignment:
                                //                   CrossAxisAlignment.start,
                                //               children: skills.map((skill) {
                                //                 return RadioListTile<SkillItem>(
                                //                   title: Text(
                                //                     skill.name,
                                //                     style: TextStyle(
                                //                         fontSize: 9.sp),
                                //                   ),
                                //                   value: skill,
                                //                   groupValue: _selectedSkill,
                                //                   onChanged:
                                //                       (SkillItem? selected) {
                                //                     if (selected != null) {
                                //                       setState(() {
                                //                         _selectedSkill =
                                //                             selected;
                                //                       });

                                //                       // Notify provider with selected ID
                                //                       employeprovider
                                //                           .setSelectedSkills(
                                //                               [selected.id]);
                                //                       print(
                                //                           "Selected Skill ID: ${selected.id}");
                                //                     }
                                //                   },
                                //                   activeColor:
                                //                       ThemeConstants.primary,
                                //                   visualDensity:
                                //                       const VisualDensity(
                                //                           vertical: -3),
                                //                 );
                                //               }).toList(),
                                //             ),
                                //           );
                                //         },
                                //       ),

                                // /// Min Salary
                                // GlobalText(
                                //   text: "Min salary :",
                                //   color: ThemeConstants.blackColor,
                                //   fontSize: 9.sp,
                                //   fontWeight: FontWeight.w500,
                                // ),
                                // Row(
                                //   mainAxisAlignment:
                                //       MainAxisAlignment.spaceBetween,
                                //   children: [
                                //     //  Text('Min salary :'),
                                //     Expanded(
                                //       child: Slider(
                                //         value: provider.minSalary,
                                //         min: 0,
                                //         max: 200000,
                                //         divisions: 100,
                                //         onChanged: (value) {
                                //           if (value <=
                                //               provider.maxSalary) {
                                //             provider.setMinSalary(value);
                                //           }
                                //         },
                                //         activeColor:
                                //             ThemeConstants.primary,
                                //         inactiveColor: ThemeConstants
                                //             .sliderDeactiveColor,
                                //       ),
                                //     ),
                                //     GlobalText(
                                //       text:
                                //           '₹${provider.minSalary.toInt()}',
                                //       color: ThemeConstants.blackColor,
                                //       fontSize: 9.sp,
                                //       fontWeight: FontWeight.w500,
                                //     ),
                                //   ],
                                // ),

                                // const SizedBox(height: 16),
                                // GlobalText(
                                //   text: 'Max salary :',
                                //   color: ThemeConstants.blackColor,
                                //   fontSize: 9.sp,
                                //   fontWeight: FontWeight.w500,
                                // ),

                                // /// Max Salary
                                // Row(
                                //   mainAxisAlignment:
                                //       MainAxisAlignment.spaceBetween,
                                //   children: [
                                //     //  Text('Min salary :'),
                                //     Expanded(
                                //       child: Slider(
                                //         value: provider.maxSalary,
                                //         min: 0,
                                //         max: 200000,
                                //         divisions: 100,
                                //         onChanged: (value) {
                                //           if (value <=
                                //               provider.minSalary) {
                                //             provider.setMaxSalary(value);
                                //           }
                                //         },
                                //         activeColor:
                                //             ThemeConstants.primary,
                                //         inactiveColor: ThemeConstants
                                //             .sliderDeactiveColor,
                                //       ),
                                //     ),
                                //     GlobalText(
                                //       text:
                                //           '₹${provider.maxSalary.toInt()}',
                                //       color: ThemeConstants.blackColor,
                                //       fontSize: 9.sp,
                                //       fontWeight: FontWeight.w500,
                                //     ),
                                //   ],
                                // )
                                //   ],
                                // )

                                Consumer<EmployerProvider>(
                                    builder: (context, employeprovider, child) {
                                      List<SkillItem> skills = employeprovider
                                          .getfindSkillsList
                                          .map((item) => SkillItem(
                                                id: item['id'].toString(),
                                                name: item['name'].toString(),
                                              ))
                                          .toList();

                                      return SizedBox(
                                        height:
                                            300, // or use MediaQuery.of(context).size.height * 0.4
                                        child: ListView(
                                          children: skills.map((skill) {
                                            return RadioListTile<SkillItem>(
                                              title: Text(
                                                skill.name,
                                                style:
                                                    TextStyle(fontSize: 9.sp),
                                              ),
                                              value: skill,
                                              groupValue: _selectedSkill,
                                              onChanged: (SkillItem? selected) {
                                                if (selected != null) {
                                                  setState(() {
                                                    _selectedSkill = selected;
                                                  });

                                                  employeprovider
                                                      .setSelectedSkills(
                                                          [selected.id]);
                                                  print(
                                                      "Selected Skill ID: ${selected.id}");
                                                  context
                                                      .read<
                                                          FindJobSearchProvider>()
                                                      .setSelectedSkills(
                                                          [selected.id]);
                                                  context
                                                      .read<
                                                          FindJobSearchProvider>()
                                                      .updateFilter("Skills",
                                                          selected.name);
                                                }

                                                // if (selected != null) {
                                                //   setState(() {
                                                //     _selectedSkill = selected;
                                                //   });

                                                //   provider.setSelectedSkills(
                                                //       [selected.id]);

                                                //   // 🟦 Add this line to update the selectedFilters map
                                                //   provider.updateFilter(
                                                //       "Skills", selected.name);

                                                //   print(
                                                //       "Selected Skill ID: ${selected.id}");
                                                // }
                                              },
                                              activeColor:
                                                  ThemeConstants.primary,
                                              visualDensity:
                                                  const VisualDensity(
                                                      vertical: -3),
                                            );
                                          }).toList(),
                                        ),
                                      );
                                    },
                                  )
                                : provider.selectedCategory == "Location"
                                    ? Column(
                                        crossAxisAlignment:
                                            CrossAxisAlignment.start,
                                        children: [
                                          const SizedBox(height: 10),
                                          const Text("Select City"),
                                          GestureDetector(
                                            onTap: () {
                                              _showCityAutocomplete(
                                                  (cityName, latLng) {
                                                handleCitySelection(
                                                    cityName, latLng);
                                              });
                                            },
                                            child: InputDecorator(
                                              decoration: const InputDecoration(
                                                  hintText: 'Select city'),
                                              child: Text(_selectedCity ??
                                                  'Tap to select city'),
                                            ),
                                          ),
                                          const SizedBox(height: 10),
                                          const Text("Select Area"),
                                          DropdownButton<String>(
                                            isExpanded: true,
                                            hint: const Text('Select area'),
                                            value: _selectedArea,
                                            items: areasForSelectedCity
                                                .map((String area) {
                                              return DropdownMenuItem<String>(
                                                value: area,
                                                child: Text(area),
                                              );
                                            }).toList(),
                                            onChanged: (String? newValue) {
                                              setState(() {
                                                _selectedArea = newValue;
                                                _combinedLocation =
                                                    '$_selectedArea, $_selectedCity';
                                                print(
                                                    "combine location : $_combinedLocation");
                                              });

                                              setState(() {});
                                            },
                                          ),
                                          const SizedBox(height: 10),
                                          const SizedBox(height: 20),
                                          if (_selectedCity != null &&
                                              _selectedArea != null)
                                            // Text(
                                            //     "Selected: $_selectedArea, $_selectedCity"),
                                            GlobalText(
                                              text:
                                                  "Location: ${_combinedLocation}",
                                              fontSize: 9.sp,
                                              color: ThemeConstants.blackColor,
                                              fontWeight: FontWeight.w500,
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
                                              if (value != null) {
                                                provider.selectOption(value);
                                                print(
                                                    "Selected option: $value");

                                                // Update the appropriate filter based on selected category
                                                switch (
                                                    provider.selectedCategory) {
                                                  case 'Freshers':
                                                    context
                                                            .read<
                                                                FindJobSearchProvider>()
                                                            .freshnessFun =
                                                        value.toString();
                                                    break;
                                                  case 'Location':
                                                    // For Distance, we should use the combined location instead
                                                    context
                                                            .read<
                                                                FindJobSearchProvider>()
                                                            .locationFun =
                                                        _combinedLocation ?? '';
                                                    break;
                                                  case 'Work mode':
                                                    context
                                                            .read<
                                                                FindJobSearchProvider>()
                                                            .workModeFun =
                                                        value.toString();
                                                    break;
                                                  case 'Work type':
                                                    context
                                                            .read<
                                                                FindJobSearchProvider>()
                                                            .workTypeFun =
                                                        value.toString();
                                                    break;
                                                }
                                              }
                                            },
                                            activeColor: ThemeConstants.primary,
                                            visualDensity: const VisualDensity(
                                                vertical: -4),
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

              //selected chips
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

              //bottom part
              SizedBox(height: 2.h),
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
                      onPressed: () {
                        provider.clearFilters();
                      },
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
                              // finally fetch with all filters applied
                              provider.HomeJobListingsFilter();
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

class SkillItem {
  final String id;
  final String name;

  SkillItem({required this.id, required this.name});

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is SkillItem && runtimeType == other.runtimeType && id == other.id;

  @override
  int get hashCode => id.hashCode;
}
