import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:sizer/sizer.dart';

import '../../constants/image_constants.dart';

class GlobalSearchField extends StatelessWidget {
  final TextEditingController? controller;
  final ValueChanged<String>? onChanged;
  final ValueChanged<String>? onSubmitted;
  final String hintText;
  final double borderRadius;
  final Color fillColor;
  final Color borderColor;
  final Color iconColor;
  final bool autoFocus;
  bool readstatus;
  VoidCallback? tappedOn;

  GlobalSearchField({
    Key? key,
    this.controller,
    this.onChanged,
    this.onSubmitted,
    this.hintText = 'Search',
    this.borderRadius = 16.0,
    this.fillColor = Colors.white,
    this.borderColor = const Color(0xFFE0E0E0),
    this.iconColor = Colors.grey,
    this.autoFocus = false,
    this.tappedOn,
    this.readstatus = false,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return TextField(
      readOnly: true,
      onTap: tappedOn,
      controller: controller,
      autofocus: autoFocus,
      onChanged: onChanged,
      onSubmitted: onSubmitted,
      style: GoogleFonts.quicksand(
        fontSize: 16.0,
        color: Colors.black87,
      ),
      decoration: InputDecoration(
        contentPadding: const EdgeInsets.symmetric(
          horizontal: 16.0,
          vertical: 12.0,
        ),
        hintText: hintText,
        hintStyle: GoogleFonts.quicksand(
          fontSize: 16.0,
          color: Colors.grey,
        ),
        filled: true,
        fillColor: fillColor,
        suffixIcon: Icon(
          Icons.search,
          color: iconColor,
        ),
        enabledBorder: OutlineInputBorder(
          borderSide: BorderSide(color: borderColor),
          borderRadius: BorderRadius.circular(borderRadius),
        ),
        focusedBorder: OutlineInputBorder(
          borderSide: BorderSide(color: borderColor, width: 1.5),
          borderRadius: BorderRadius.circular(borderRadius),
        ),
      ),
    );
  }
}

class GlobalSearchField2 extends StatelessWidget {
  final TextEditingController? controller;
  final ValueChanged<String>? onChanged;
  final ValueChanged<String>? onSubmitted;
  final String hintText;
  final double borderRadius;
  final Color fillColor;
  final Color borderColor;
  final Color iconColor;
  final bool autoFocus;
  final bool? isReadOnly;
  final VoidCallback? searchTap, filterTap;

  const GlobalSearchField2(
      {Key? key,
      this.controller,
      this.onChanged,
      this.onSubmitted,
      this.hintText = 'Search Services..',
      this.borderRadius = 16.0,
      this.fillColor = Colors.white,
      this.borderColor = const Color(0xFFE0E0E0),
      this.iconColor = Colors.grey,
      this.autoFocus = false,
      this.searchTap,
      this.filterTap,
      this.isReadOnly})
      : super(key: key);

  @override
  Widget build(BuildContext context) {
    return TextField(
      onTap: searchTap,
      readOnly: isReadOnly ?? false,
      controller: controller,
      autofocus: autoFocus,
      onChanged: onChanged,
      onSubmitted: onSubmitted,
      style: GoogleFonts.quicksand(
        fontSize: 16.0,
        color: Colors.black87,
      ),
      decoration: InputDecoration(
        contentPadding: const EdgeInsets.symmetric(
          horizontal: 16.0,
          vertical: 12.0,
        ),
        hintText: hintText,
        hintStyle: GoogleFonts.quicksand(
          fontSize: 10.sp,
          fontWeight: FontWeight.w600,
          color: Colors.grey,
        ),
        suffixIcon: InkWell(
          onTap: filterTap,
          child: Padding(
            padding: EdgeInsets.all(0.5.h),
            child: Container(
              decoration: BoxDecoration(
                color: Colors.deepPurple.shade50,
                borderRadius: BorderRadius.circular(borderRadius - 5),
              ),
              child: Padding(
                padding: EdgeInsets.all(0.8.h),
                child: Image.asset(
                  ImageConstants.filter,
                  height: 1.8.h,
                  width: 1.8.h,
                ),
              ),
            ),
          ),
        ),
        filled: true,
        fillColor: fillColor,
        prefixIcon: Icon(
          Icons.search,
          color: iconColor,
        ),
        enabledBorder: OutlineInputBorder(
          borderSide: BorderSide(color: borderColor),
          borderRadius: BorderRadius.circular(borderRadius),
        ),
        focusedBorder: OutlineInputBorder(
          borderSide: BorderSide(color: borderColor, width: 1.5),
          borderRadius: BorderRadius.circular(borderRadius),
        ),
      ),
    );
  }
}

class JobSearchField extends StatelessWidget {
  final TextEditingController? controller;
  final ValueChanged<String>? onChanged;
  final ValueChanged<String>? onSubmitted;
  final String hintText;
  final double borderRadius;
  final Color fillColor;
  final Color borderColor;
  final Color iconColor;
  final bool autoFocus;
  final bool? isReadOnly;
  final VoidCallback? searchTap, filterTap;

  const JobSearchField({
    Key? key,
    this.controller,
    this.onChanged,
    this.onSubmitted,
    this.hintText = 'Search Jobs..',
    this.borderRadius = 16.0,
    this.fillColor = Colors.white,
    this.borderColor = const Color(0xFFE0E0E0),
    this.iconColor = Colors.grey,
    this.autoFocus = false,
    this.searchTap,
    this.filterTap,
    this.isReadOnly,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return TextField(
      readOnly: isReadOnly ?? false,
      // ignore: prefer_const_constructors
      onTap: searchTap,
      controller: controller,
      autofocus: autoFocus,
      onChanged: onChanged,
      onSubmitted: onSubmitted,
      style: GoogleFonts.quicksand(
        fontSize: 16.0,
        color: Colors.black87,
      ),
      decoration: InputDecoration(
        contentPadding: const EdgeInsets.symmetric(
          horizontal: 16.0,
          vertical: 12.0,
        ),
        hintText: hintText,
        hintStyle: GoogleFonts.quicksand(
          fontSize: 10.sp,
          fontWeight: FontWeight.w600,
          color: Colors.grey,
        ),
        suffixIcon: GestureDetector(
          onTap: filterTap,
          child: Padding(
            padding: EdgeInsets.all(0.5.h),
            child: Container(
              decoration: BoxDecoration(
                color: Colors.deepPurple.shade50,
                borderRadius: BorderRadius.circular(borderRadius - 5),
              ),
              child: Padding(
                padding: EdgeInsets.all(0.8.h),
                child: Image.asset(
                  ImageConstants.filter,
                  height: 1.8.h,
                  width: 1.8.h,
                ),
              ),
            ),
          ),
        ),
        filled: true,
        fillColor: fillColor,
        prefixIcon: Icon(
          Icons.search,
          color: iconColor,
        ),
        enabledBorder: OutlineInputBorder(
          borderSide: BorderSide(color: borderColor),
          borderRadius: BorderRadius.circular(borderRadius),
        ),
        focusedBorder: OutlineInputBorder(
          borderSide: BorderSide(color: borderColor, width: 1.5),
          borderRadius: BorderRadius.circular(borderRadius),
        ),
      ),
    );
  }
}

// serach buy widget
class BuySearchField extends StatelessWidget {
  final TextEditingController? controller;
  final ValueChanged<String>? onChanged;
  final ValueChanged<String>? onSubmitted;
  final String hintText;
  final double borderRadius;
  final Color fillColor;
  final Color borderColor;
  final Color iconColor;
  final bool autoFocus;

  const BuySearchField({
    Key? key,
    this.controller,
    this.onChanged,
    this.onSubmitted,
    this.hintText = 'Search Services ...',
    this.borderRadius = 16.0,
    this.fillColor = Colors.white,
    this.borderColor = const Color(0xFFE0E0E0),
    this.iconColor = Colors.grey,
    this.autoFocus = false,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return TextField(
      controller: controller,
      autofocus: autoFocus,
      onChanged: onChanged,
      onSubmitted: onSubmitted,
      style: GoogleFonts.quicksand(
        fontSize: 16.0,
        color: Colors.black87,
      ),
      decoration: InputDecoration(
        contentPadding: const EdgeInsets.symmetric(
          horizontal: 16.0,
          vertical: 12.0,
        ),
        hintText: hintText,
        hintStyle: GoogleFonts.quicksand(
          fontSize: 10.sp,
          fontWeight: FontWeight.w600,
          color: Colors.grey,
        ),
        suffixIcon: Padding(
          padding: EdgeInsets.all(0.5.h),
          child: Container(
            decoration: BoxDecoration(
              color: Colors.deepPurple.shade50,
              borderRadius: BorderRadius.circular(borderRadius - 5),
            ),
            child: Padding(
              padding: EdgeInsets.all(0.8.h),
              child: Image.asset(
                ImageConstants.filter,
                height: 1.8.h,
                width: 1.8.h,
              ),
            ),
          ),
        ),
        filled: true,
        fillColor: fillColor,
        prefixIcon: Icon(
          Icons.search,
          color: iconColor,
        ),
        enabledBorder: OutlineInputBorder(
          borderSide: BorderSide(color: borderColor),
          borderRadius: BorderRadius.circular(borderRadius),
        ),
        focusedBorder: OutlineInputBorder(
          borderSide: BorderSide(color: borderColor, width: 1.5),
          borderRadius: BorderRadius.circular(borderRadius),
        ),
      ),
    );
  }
}
