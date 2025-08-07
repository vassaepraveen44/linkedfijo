import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_starter_kit/constants/theme_constants.dart';
import 'package:google_fonts/google_fonts.dart';

class TextFieldAuthentication extends StatelessWidget {
  final TextInputType keyboardPopType;
  final TextEditingController controller;
  final String hintText;
  final bool isPassword;
  final bool isObscureText;
  final VoidCallback isSuffixPressed;
  final List<TextInputFormatter>? typeOfRed;
  final TextCapitalization textCapitalization;
  // final ValueChanged onChangeVal;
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
  int? maxlength;
  // final VoidCallback feildtap;

  // bool addInstructions;
  TextFieldAuthentication({
    Key? key,
    required this.controller,
    // required this.addInstructions,
    required this.maxLines,
    required this.minLines,
    required this.hintText,
    required this.isPassword,
    required this.isSuffixPressed,
    required this.isObscureText,
    required this.typeOfRed,
    // required this.onChangeVal,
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

    //  required this.feildtap,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return TextFormField(
      maxLength: maxlength,
      // onTap: feildtap,
      enabled: isread,
      keyboardType: keyboardPopType,
      controller: controller,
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

      // style: theme.textTheme.labelLarge,

      // GoogleFonts.openSans(
      //   textStyle: const TextStyle(
      //       color: normalblack, fontSize: 14, fontWeight: FontWeight.w500),
      // ),
      cursorWidth: 1,
      maxLines: maxLines,
      minLines: minLines,
      decoration: InputDecoration(
        // focusedBorder: const UnderlineInputBorder(
        //     borderSide: BorderSide(color: appThemecolor)),

        fillColor: Colors.white,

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
              color: ThemeConstants.greytext,
              fontSize: 12,
              fontWeight: FontWeight.w400),
        ),
        // alignLabelWithHint: false,

        filled: true,

        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(24),
          borderSide: BorderSide(
            color: ThemeConstants.textFeildBorder,
            width: 1,
          ),
        ),

        //  focusedBorder: InputBorder({BorderSide borderSide = BorderSide.none}),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(24),
          borderSide: BorderSide(
            color: ThemeConstants.textFeildBorder,
            width: 1,
          ),
        ),
        // labelText: lablename,
        labelStyle: GoogleFonts.inter(
          textStyle: TextStyle(
              color: ThemeConstants.greytext,
              fontSize: 12,
              fontWeight: FontWeight.w400),
        ),
        // GoogleFonts.montserrat(
        //     textStyle: const TextStyle(
        //         color: hinttext, fontSize: 14, fontWeight: FontWeight.w400)

        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(24),
          borderSide: BorderSide(
            color: ThemeConstants.textFeildBorder,
            width: 1,
          ),
        ),
        // contentPadding: const EdgeInsets.symmetric(horizontal: 24, vertical: 0),
        contentPadding: contentPadding ?? EdgeInsets.all(15),
      ),

      validator: validator,
    );
  }
}
