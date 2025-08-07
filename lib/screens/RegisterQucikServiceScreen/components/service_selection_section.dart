import 'package:flutter/material.dart';
import 'package:flutter_starter_kit/providers/all_skill_provider.dart';
import 'package:flutter_starter_kit/providers/find_job_catgories_provider.dart';
import 'package:gradient_borders/box_borders/gradient_box_border.dart';
import 'package:provider/provider.dart';
import 'package:sizer/sizer.dart';
import '../../../components/loaders/shimmer_loading.dart';
import '../../../constants/theme_constants.dart';
import '../../../components/text/text_widget.dart';
import '../../../providers/quick_services_categories_provider.dart';

class ServiceSelectionSection extends StatefulWidget {
  final String selectedService;
  final bool isDropdownOpen;
  // final List<String> availableServices;
  final Function(String) onServiceSelected;
  final VoidCallback onDropdownTap;
  final VoidCallback onBackPressed;
  final VoidCallback onNextPressed;

  const ServiceSelectionSection({
    Key? key,
    required this.selectedService,
    required this.isDropdownOpen,
    // required this.availableServices,
    required this.onServiceSelected,
    required this.onDropdownTap,
    required this.onBackPressed,
    required this.onNextPressed,
  }) : super(key: key);

  @override
  State<ServiceSelectionSection> createState() =>
      _ServiceSelectionSectionState();
}

class _ServiceSelectionSectionState extends State<ServiceSelectionSection> {
  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) async {
      await context
          .read<QuickServicesCategoriesProvider>()
          .getAllServiceCategories();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // Header
        GlobalText(
          text: 'Select a Service',
          fontSize: 14.sp,
          fontWeight: FontWeight.w600,
        ),
        SizedBox(height: 2.h),

        // Service dropdown
        GestureDetector(
          onTap: widget.onDropdownTap,
          child: Container(
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(12),
              border: const GradientBoxBorder(
                  gradient: ThemeConstants.kAppGradient, width: 2),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Padding(
                  padding: EdgeInsets.symmetric(horizontal: 4.w, vertical: 1.h),
                  child: GlobalText(
                    text: 'Select Service',
                    fontSize: 12.sp,
                    color: ThemeConstants.primary,
                    fontWeight: FontWeight.w500,
                  ),
                ),
                Padding(
                  padding: EdgeInsets.symmetric(horizontal: 4.w, vertical: 1.h),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      GlobalText(
                        text: widget.selectedService.isEmpty
                            ? 'Select Service'
                            : widget.selectedService,
                        fontSize: 12.sp,
                        color: widget.selectedService.isEmpty
                            ? Colors.grey
                            : Colors.black,
                      ),
                      Icon(
                        widget.isDropdownOpen
                            ? Icons.keyboard_arrow_up
                            : Icons.keyboard_arrow_down,
                        color: Colors.grey,
                      ),
                    ],
                  ),
                ),

                // Show the options if dropdown is open
                if (widget.isDropdownOpen) ...[
                  SizedBox(height: 1.h),
                  Divider(height: 1, color: Colors.grey.shade200),

                  // Service options with radio buttons
                  Consumer<QuickServicesCategoriesProvider>(
                    builder: (BuildContext context, value, Widget? child) {
                      if (value.getLoading) {
                        return ListView.builder(
                          shrinkWrap: true,
                          physics: const NeverScrollableScrollPhysics(),
                          itemCount: 5, // Show 5 shimmer items while loading
                          itemBuilder: (context, index) {
                            return Padding(
                              padding: EdgeInsets.symmetric(
                                  vertical: 0.5.h, horizontal: 2.w),
                              child: Row(
                                children: [
                                  ShimmerLoading(
                                    height: 20,
                                    width: 20,
                                  ),
                                  SizedBox(width: 3.w),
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

                      if (value.getServiceCategoryList == null ||
                          value.getServiceCategoryList.isEmpty) {
                        return const Center(
                          child: Padding(
                            padding: EdgeInsets.all(16.0),
                            child: Text("No services available"),
                          ),
                        );
                      }
                      return ListView.builder(
                        shrinkWrap: true,
                        physics: const NeverScrollableScrollPhysics(),
                        itemCount: value.getServiceCategoryList.length,
                        itemBuilder: (context, index) {
                          final service = value.getServiceCategoryList[index];
                          return RadioListTile<String>(
                            value: service["name"],
                            groupValue: widget.selectedService,
                            onChanged: (value) {
                              widget.onServiceSelected(value!);
                              print("Slect >> $value");
                              context.read<AllSkillProvider>().serviceIdFun =
                                  service["id"].toString();
                              context.read<AllSkillProvider>().skillLoadFun =
                                  true;
                              Future.delayed(Duration.zero, () async {
                                await context
                                    .read<AllSkillProvider>()
                                    .GetSkillsByServiceCategory();
                              });
                            },
                            title: GlobalText(
                              text: service["name"],
                              fontSize: 12.sp,
                            ),
                            activeColor: ThemeConstants.primary,
                            contentPadding: EdgeInsets.symmetric(
                              horizontal: 2.w,
                              vertical: 0.5.h,
                            ),
                            dense: true,
                            visualDensity: const VisualDensity(
                              horizontal: -4,
                              vertical: -4,
                            ),
                          );
                        },
                      );
                    },
                  ),
                ],
              ],
            ),
          ),
        ),

        // Navigation buttons
        SizedBox(height: 3.h),
        Row(
          children: [
            Expanded(
              child: GestureDetector(
                onTap: widget.onBackPressed,
                child: Container(
                  padding: EdgeInsets.symmetric(vertical: 1.5.h),
                  decoration: BoxDecoration(
                    gradient: ThemeConstants.kAppGradient,
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      const Icon(Icons.arrow_back,
                          color: Colors.white, size: 16),
                      SizedBox(width: 2.w),
                      GlobalText(
                        text: 'Back',
                        fontSize: 12.sp,
                        color: Colors.white,
                      ),
                    ],
                  ),
                ),
              ),
            ),
            SizedBox(width: 3.w),
            Expanded(
              child: GestureDetector(
                onTap: widget.onNextPressed,
                child: Container(
                  padding: EdgeInsets.symmetric(vertical: 1.5.h),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(8),
                    border: Border.all(color: ThemeConstants.primary),
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      GlobalText(
                        text: 'Next',
                        fontSize: 12.sp,
                        color: ThemeConstants.primary,
                      ),
                      SizedBox(width: 2.w),
                      const Icon(Icons.arrow_forward,
                          color: ThemeConstants.primary, size: 16),
                    ],
                  ),
                ),
              ),
            ),
          ],
        ),
      ],
    );
  }
}
