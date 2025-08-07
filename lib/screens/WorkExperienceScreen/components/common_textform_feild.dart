import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_starter_kit/constants/theme_constants.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:sizer/sizer.dart';

class JobCommonTextFeild extends StatelessWidget {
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
  JobCommonTextFeild({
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

//space for textformfeilds
class SingleSpaceFormatter extends TextInputFormatter {
  bool _isPreviousSpace = false;

  @override
  TextEditingValue formatEditUpdate(
      TextEditingValue oldValue, TextEditingValue newValue) {
    if (newValue.text == ' ') {
      // If only a space is entered, keep the previous value
      return oldValue;
    }

    // Allow a single space only if not preceded by another space
    if (newValue.text == ' ' && _isPreviousSpace) {
      return TextEditingValue(
        text: oldValue.text,
        selection: TextSelection.collapsed(offset: oldValue.text.length),
      );
    }

    _isPreviousSpace = newValue.text.endsWith(' ');
    return newValue;
  }
}
