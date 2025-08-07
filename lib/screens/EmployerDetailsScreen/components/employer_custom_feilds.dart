import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:sizer/sizer.dart';

import '../../../constants/theme_constants.dart';

class EmployerCustomFeilds extends StatelessWidget {
  final TextInputType keyboardPopType;
  final TextEditingController controller;
  final String hintText;
  final bool isPassword;
  final bool isObscureText;
  final VoidCallback isSuffixPressed;
  final List<TextInputFormatter>? typeOfRed;
  final TextCapitalization textCapitalization;
  final ValueChanged onChangeVal;
  final bool isErrorText;
  final String isErrorTextString;
  int maxLines;
  int minLines;
  final VoidCallback icontap;
  final IconData passwordicon;
  final bool isicon;
  final FormFieldValidator validator;
  final String lablename;
  final EdgeInsets? contentPadding;
  final bool isread;
  final String initialValue;
  int? maxlength;
  // final VoidCallback feildtap;

  // bool addInstructions;
  EmployerCustomFeilds({
    Key? key,
    required this.controller,
    required this.maxLines,
    required this.minLines,
    required this.hintText,
    required this.isPassword,
    required this.isSuffixPressed,
    required this.isObscureText,
    required this.typeOfRed,
    required this.isErrorText,
    required this.isErrorTextString,
    required this.keyboardPopType,
    required this.icontap,
    required this.passwordicon,
    required this.isicon,
    required this.validator,
    required this.lablename,
    this.contentPadding,
    this.maxlength,
    required this.isread,
    required this.textCapitalization,
    required this.onChangeVal,
    this.initialValue = '', // <--- Default to empty
  }) : super(key: key) {
    if (controller.text.isEmpty && initialValue.isNotEmpty) {
      controller.text = initialValue!;
    }
  }

  @override
  Widget build(BuildContext context) {
    return TextFormField(
      maxLength: maxlength,
      // onTap: feildtap,
      enabled: isread,
      keyboardType: keyboardPopType,
      controller: controller.text.isEmpty ? null : controller,
      initialValue: controller.text.isEmpty ? initialValue ?? '' : null,
      textAlign: TextAlign.start,
      autovalidateMode: AutovalidateMode.onUserInteraction,
      // readOnly: addInstructions,
      obscureText: isObscureText ? true : false,
      obscuringCharacter: "*",
      cursorColor: ThemeConstants.primary,
      inputFormatters: typeOfRed,
      textAlignVertical: TextAlignVertical.top,
      textInputAction: TextInputAction.next,
      textCapitalization: textCapitalization,

      style: GoogleFonts.inter(
        textStyle: TextStyle(
            color: ThemeConstants.blackColor,
            fontSize: 9.sp,
            fontWeight: FontWeight.w500),
      ),
      cursorWidth: 1,
      maxLines: maxLines,
      minLines: minLines,
      decoration: InputDecoration(
        // focusedBorder: const UnderlineInputBorder(
        //     borderSide: BorderSide(color: appThemecolor)),

        fillColor: ThemeConstants.textFeildFillColor,

        hintText: hintText,
        alignLabelWithHint: true,
        errorText: isErrorText ? isErrorTextString : null,
        labelText: lablename,
        // prefixIcon: Padding(
        //   padding: const EdgeInsets.all(14),
        //   child: SvgPicture.asset(
        //     prefiximage,
        //     height: 10,
        //     color: appThemecolor,
        //   ),
        // ),

        // label: Text('Name',style: TextStyle(color: text_color,fontSize: 15),),
        // suffixIcon: GestureDetector(
        //   onTap: icontap,
        //   // () {
        //   //   setState(() {
        //   //     _showpass = !_showpass;
        //   //   });
        //   // },
        //   child: isicon
        //       ? Icon(
        //           passwordicon,
        //           // _showpass ? Icons.visibility_off : Icons.visibility,
        //           color: Colors.grey,
        //         )
        //       : const SizedBox(
        //           height: 0,
        //         ),
        // ),

        hintStyle: GoogleFonts.inter(
          textStyle: TextStyle(
              color: ThemeConstants.hintTextColor,
              fontSize: 9.sp,
              fontWeight: FontWeight.w500),
        ),
        labelStyle: GoogleFonts.inter(
          textStyle: TextStyle(
              color: ThemeConstants.hintTextColor,
              fontSize: 9.sp,
              fontWeight: FontWeight.w500),
        ),
        // alignLabelWithHint: false,

        filled: true,

        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(6),
          borderSide: BorderSide(
            color: ThemeConstants.textFeildBorder,
            width: 0.2.w,
          ),
        ),

        //  focusedBorder: InputBorder({BorderSide borderSide = BorderSide.none}),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(6),
          borderSide: BorderSide(
            color: ThemeConstants.textFeildBorder,
            width: 0.2.w,
          ),
        ),
        errorStyle: TextStyle(
          color: Colors.red,
          fontSize: 8.sp,
          height: 1.5, // <-- this multiplier adds gap
        ),
        // labelText: lablename,
        // labelStyle: GoogleFonts.inter(
        //     textStyle: const TextStyle(
        //         color: ThemeConstants.hintTextColor,
        //         fontSize: 14,
        //         fontWeight: FontWeight.w400)),

        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(6),
          borderSide: BorderSide(
            color: ThemeConstants.textFeildBorder,
            width: 0.2.w,
          ),
        ),
        errorBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(6),
          borderSide: BorderSide(
            color: Colors.red,
            width: 0.2.w,
          ),
        ),
        // contentPadding: const EdgeInsets.symmetric(horizontal: 24, vertical: 0),
        contentPadding: contentPadding ?? EdgeInsets.all(1.8.h),
      ),

      validator: validator,
      onChanged: onChangeVal,
    );
  }
}



class EmployerDropdownField<T> extends StatelessWidget {
  /// The list of selectable items: label to display, T value to return.
  final List<DropdownMenuItem<T>> items;

  /// Currently selected value (can be null).
  final T? value;

  /// Called when user picks a new value.
  final ValueChanged<T?> onChanged;

  /// If non‑null, displays an error string below the field.
  final String? errorText;

  /// Optional label above the field.
  final String? labelText;

  /// Hint displayed when no item is selected.
  final String? hintText;

  /// Whether field is enabled.
  final bool enabled;

  /// Padding inside the field.
  final EdgeInsets? contentPadding;

  const EmployerDropdownField({
    Key? key,
    required this.items,
    required this.onChanged,
    this.value,
    this.errorText,
    this.labelText,
    this.hintText,
    this.enabled = true,
    this.contentPadding,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return DropdownButtonFormField<T>(
      value: value,
      items: items,
      onChanged: enabled ? onChanged : null,
      decoration: InputDecoration(
        labelText: labelText,
        hintText: hintText,
        errorText: errorText,
        contentPadding: contentPadding ?? EdgeInsets.symmetric(
          horizontal: 4.w, vertical: 2.h,
        ),
        filled: true,
        fillColor: ThemeConstants.textFeildFillColor,
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(6),
          borderSide: BorderSide(
            color: ThemeConstants.textFeildBorder,
            width: 0.2.w,
          ),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(6),
          borderSide: BorderSide(
            color: ThemeConstants.primary,
            width: 0.2.w,
          ),
        ),
        errorBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(6),
          borderSide: BorderSide(
            color: Colors.red,
            width: 0.2.w,
          ),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(6),
          borderSide: BorderSide(
            color: ThemeConstants.textFeildBorder,
            width: 0.2.w,
          ),
        ),
      ),
      style: GoogleFonts.inter(
        textStyle: TextStyle(
          color: enabled
            ? ThemeConstants.blackColor
            : ThemeConstants.greytext,
          fontSize: 9.sp,
          fontWeight: FontWeight.w500,
        ),
      ),
      dropdownColor: Colors.white,
      isExpanded: true,
    );
  }
}
