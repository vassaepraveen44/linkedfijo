import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:sizer/sizer.dart';

import '../../../constants/theme_constants.dart';

class CustomDropdownFormField<T> extends StatelessWidget {
  final String labelText;
  final String hintText;
  final List<DropdownMenuItem<T>> items;
  final T? value;
  final FormFieldSetter<T>? onChanged;
  final FormFieldValidator<T>? validator;
  final bool enabled;

  const CustomDropdownFormField({
    Key? key,
    required this.labelText,
    required this.hintText,
    required this.items,
    this.value,
    this.onChanged,
    this.validator,
    this.enabled = true,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return DropdownButtonFormField<T>(
      value: value,
      items: items,
      onChanged: enabled ? onChanged : null,
      validator: validator,
      decoration: InputDecoration(
        hintText: hintText,
        hintStyle: GoogleFonts.inter(
            textStyle: TextStyle(
                color: ThemeConstants.hintTextColor,
                fontSize: 8.sp,
                fontWeight: FontWeight.w500)),
        filled: true,
        fillColor: ThemeConstants.textFeildFillColor,
        contentPadding: EdgeInsets.symmetric(
          horizontal: 2.2.w,
          vertical: 1.8.h,
        ),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(6),
          borderSide:
              BorderSide(color: ThemeConstants.textFeildBorder, width: 0.2.w),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(6),
          borderSide:
              BorderSide(color: ThemeConstants.textFeildBorder, width: 0.2.w),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(6),
          borderSide:
              BorderSide(color: ThemeConstants.textFeildBorder, width: 0.2.w),
        ),
      ),
    );
  }
}
