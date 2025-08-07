import 'package:flutter/material.dart';
import 'package:flutter_starter_kit/components/text/text_widget.dart';
import 'package:flutter_starter_kit/constants/theme_constants.dart';
import 'package:gradient_borders/box_borders/gradient_box_border.dart';
import 'package:sizer/sizer.dart';

/// A reusable card displaying staff experience, salary, location, and preference sections.
class StaffDetailsCard extends StatelessWidget {
  const StaffDetailsCard({
    Key? key,
    required this.experience,
    required this.salary,
    required this.location,
    this.preferredLocations = const [],
    this.employmentTypes = const [],
    this.jobTypes = const [],
    this.shifts = const [],
    this.availability = const [],
  }) : super(key: key);

  /// e.g. "2yr 6m"
  final String experience;

  /// e.g. "5 LPA"
  final String salary;

  /// e.g. "Hyderabad"
  final String location;
  final List<String> preferredLocations;
  final List<String> employmentTypes;
  final List<String> jobTypes;
  final List<String> shifts;
  final List<String> availability;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(8.0),
      child: Container(
        padding: EdgeInsets.symmetric(horizontal: 2.w, vertical: 1.h),
        decoration: BoxDecoration(
          gradient: ThemeConstants.containerBackgroundGradient,
          borderRadius: BorderRadius.circular(15),
          border: const GradientBoxBorder(
            gradient: ThemeConstants.kAppGradient,
            width: 0.5,
          ),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _buildInfoRow(),
            if (preferredLocations.isNotEmpty)
              _buildPreferenceSection('Preferred Location', preferredLocations),
            if (employmentTypes.isNotEmpty)
              _buildPreferenceSection(
                  'Preferred Employment Type', employmentTypes),
            if (jobTypes.isNotEmpty)
              _buildPreferenceSection('Preferred Job Type', jobTypes),
            if (shifts.isNotEmpty)
              _buildPreferenceSection('Preferred Shift', shifts),
            if (availability.isNotEmpty)
              _buildPreferenceSection('Availability', availability),
          ],
        ),
      ),
    );
  }

  Widget _buildInfoRow() {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 2.w, vertical: 1.h),
      child: Row(
        children: [
          _buildInfoItem(Icons.work, experience),
          SizedBox(width: 4.w),
          _buildInfoItem(Icons.currency_rupee, salary),
          SizedBox(width: 4.w),
          _buildInfoItem(Icons.location_on, location),
        ],
      ),
    );
  }

  Widget _buildInfoItem(IconData icon, String text) {
    return Row(
      children: [
        Icon(icon, color: ThemeConstants.greytext, size: 2.h),
        SizedBox(width: 1.w),
        GlobalText(
          text: text,
          fontSize: 10.sp,
          color: ThemeConstants.greytext,
          fontWeight: FontWeight.w400,
        ),
      ],
    );
  }

  Widget _buildPreferenceSection(String title, List<String> options) {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 2.w, vertical: 0.5.h),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          GlobalText(
            text: title,
            fontSize: 10.sp,
            fontWeight: FontWeight.w600,
            color: ThemeConstants.backgroundColorDark,
          ),
          SizedBox(height: 1.h),
          Wrap(
            spacing: 2.w,
            runSpacing: 1.h,
            children: options.map((opt) => _buildChip(opt)).toList(),
          ),
        ],
      ),
    );
  }

  Widget _buildChip(String text) {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 2.w, vertical: 0.5.h),
      decoration: BoxDecoration(
        color: ThemeConstants.greytext.withOpacity(0.1),
        borderRadius: BorderRadius.circular(7),
      ),
      child: GlobalText(
        text: text,
        fontSize: 8.sp,
        fontWeight: FontWeight.w600,
        color: ThemeConstants.greytext,
      ),
    );
  }
}
