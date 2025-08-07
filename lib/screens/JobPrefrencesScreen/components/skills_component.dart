// import 'package:flutter/material.dart';
// import 'package:provider/provider.dart';

// import '../skill_provider/skill_provider.dart';
// import 'package:multi_dropdown/multiselect_dropdown.dart';

// class SkillsComponent extends StatelessWidget {
//   const SkillsComponent({super.key});

//   @override
//   Widget build(BuildContext context) {
//    final skillprovider = Provider.of<SkillProvider>(context);
//     final selected = skillprovider.selected;
//     return Column(
//       crossAxisAlignment: CrossAxisAlignment.start,
//       children: [
//         Text("Pick a maximum of 10 roles"),
//         const SizedBox(height: 8),
//         MultiSelectDropDown(
//             onOptionSelected: (values) => skillprovider.updateSelected(values),
//             options: skillprovider.allSkills,
//             selectedOptions: selected,
//             maxItems: skillprovider.maxSkills,
//             searchEnabled: true,
//             hint: "Pick a maximum of 10 roles",
//             borderColor: Colors.grey.shade300,
//             fieldBackgroundColor: Color(0xFFF8F4FF),
//             borderRadius: 10.0,
//             selectionType: selected.length,
//             chipConfig: ChipConfig(
//               wrapType: WrapType.wrap,
//               backgroundColor: Color(0xFFE8E3FF),
//               labelColor: Colors.deepPurple,
//               deleteIconColor: Colors.deepPurple,
//             ),
//           ),
//       ],
//     );
//   }
// }

// import 'package:flutter/material.dart';
// import 'package:provider/provider.dart';

// import '../skill_provider/skill_provider.dart';
// import 'package:multi_dropdown/multiselect_dropdown.dart';

// class SkillsComponent extends StatelessWidget {
//   const SkillsComponent({super.key});

//   @override
//   Widget build(BuildContext context) {
//    final skillprovider = Provider.of<SkillProvider>(context);
//     final selected = skillprovider.selected;
//     return Column(
//       crossAxisAlignment: CrossAxisAlignment.start,
//       children: [
//         Text("Pick a maximum of 10 roles"),
//         const SizedBox(height: 8),
//         MultiSelectDropDown(
//             onOptionSelected: (values) => skillprovider.updateSelected(values),
//             options: skillprovider.allSkills,
//             selectedOptions: selected,
//             maxItems: skillprovider.maxSkills,
//             searchEnabled: true,
//             hint: "Pick a maximum of 10 roles",
//             borderColor: Colors.grey.shade300,
//             fieldBackgroundColor: Color(0xFFF8F4FF),
//             borderRadius: 10.0,
//             selectionType: selected.length,
//             chipConfig: ChipConfig(
//               wrapType: WrapType.wrap,
//               backgroundColor: Color(0xFFE8E3FF),
//               labelColor: Colors.deepPurple,
//               deleteIconColor: Colors.deepPurple,
//             ),
//           ),
//       ],
//     );
//   }
// }

import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_starter_kit/components/buttons/global_button2.dart';
import 'package:flutter_starter_kit/components/text/text_widget.dart';
import 'package:flutter_starter_kit/constants/theme_constants.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:multi_dropdown/multi_dropdown.dart';
import 'package:provider/provider.dart';
import 'package:sizer/sizer.dart';

import '../../../utils/helpers/twl.dart';

import '../../EmployerDetailsScreen/components/employer_custom_feilds.dart';
import '../../WorkExperienceScreen/components/common_textform_feild.dart';
import '../skill_provider/skill_provider.dart';

class JobMultiDropdown extends StatefulWidget {
  @override
  _JobMultiDropdownState createState() => _JobMultiDropdownState();
}

class _JobMultiDropdownState extends State<JobMultiDropdown> {
  final controller = MultiSelectController<User>();
  List<User> selectedUsers = [];
  String selectedUserNames = "";
  List<int> selectedSkillIds = [];

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      context.read<SkillProvider>().GetSkillsByFindJobCategory();
      setState(() {});
    });
  }

  final TextEditingController contactNumberController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    // final provider = context.watch<SkillProvider>();

    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 2.5.w, vertical: 2.1.h),
      child: Consumer<SkillProvider>(
        builder: (BuildContext context, provider, Widget? child) {
          return Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              GlobalText(
                textAlign: TextAlign.left,
                text: "Skills",
                color: ThemeConstants.blackColor,
                fontSize: 10.sp,
                fontWeight: FontWeight.w500,
              ),
              SizedBox(height: 1.1.h),
              provider.getisloading
                  ? const CircularProgressIndicator()
                  : MultiDropdown<User>(
                      items: provider.getMasterSkillsList,
                      controller: controller,
                      enabled: true,
                      searchEnabled: true,
                      chipDecoration: ChipDecoration(
                        border: Border.all(
                            width: 0.1.w, color: ThemeConstants.primary),
                        backgroundColor: ThemeConstants.colorgreyshade200,
                        labelStyle: GoogleFonts.inter(
                          color: ThemeConstants.primary,
                          fontSize: 9.sp,
                          fontWeight: FontWeight.w400,
                        ),
                        wrap: true,
                        runSpacing: 2,
                        spacing: 10,
                      ),
                      fieldDecoration: FieldDecoration(
                        hintText: 'Pick a maximum of 10 roles',
                        hintStyle: GoogleFonts.inter(
                          fontSize: 9.sp,
                          color: ThemeConstants.hintTextColor,
                          fontWeight: FontWeight.w500,
                        ),
                        showClearIcon: false,
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(13),
                          borderSide: BorderSide(color: Colors.grey.shade300),
                        ),
                        focusedBorder: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(13),
                          borderSide:
                              BorderSide(color: ThemeConstants.textFeildBorder),
                        ),
                      ),
                      dropdownDecoration: DropdownDecoration(
                        marginTop: 2,
                        maxHeight: 500,
                        header: Padding(
                          padding: EdgeInsets.all(2.1.h),
                          child: GlobalText(
                            text: "Select roles from the list",
                            fontSize: 9.sp,
                            color: ThemeConstants.primaryColorLight,
                            fontWeight: FontWeight.w400,
                          ),
                        ),
                      ),
                      dropdownItemDecoration: DropdownItemDecoration(
                        selectedBackgroundColor: ThemeConstants.primary,
                        textColor: ThemeConstants.blackColor,
                        selectedTextColor: ThemeConstants.whiteBackgroundCLR,
                        selectedIcon: const Icon(Icons.check_box,
                            color: ThemeConstants.whiteBackgroundCLR),
                        disabledIcon:
                            Icon(Icons.lock, color: Colors.grey.shade300),
                      ),
                      validator: (value) {
                        if (value == null || value.isEmpty) {
                          return 'Please select at least one role';
                        }
                        return null;
                      },
                      onSelectionChange: (selectedItems) {
                        selectedUsers = selectedItems;
                        selectedUserNames =
                            selectedItems.map((u) => u.name).join(", ");
                        debugPrint("Selected User Names: $selectedUserNames");
                        selectedSkillIds =
                            selectedItems.map((user) => user.id).toList();

                        debugPrint("Selected User Names: $selectedUserNames");
                        debugPrint("Selected User IDs: $selectedSkillIds");

                        // id set
                        context.read<SkillProvider>().skillsFun =
                            selectedSkillIds.toString();
                      },
                    ),
              SizedBox(height: 2.5.h),
              GlobalText(
                textAlign: TextAlign.left,
                text: "Optional Skills",
                color: ThemeConstants.blackColor,
                fontSize: 10.sp,
                fontWeight: FontWeight.w500,
              ),
              SizedBox(height: 1.1.h),
              EmployerCustomFeilds(
                initialValue: provider.getoptionalSkills,
                controller: contactNumberController,
                maxLines: 1,
                minLines: 1,
                hintText: "skills (Optional)",
                isPassword: false,
                isSuffixPressed: () {},
                isObscureText: false,
                typeOfRed: <TextInputFormatter>[
                  SingleSpaceFormatter(), // Custom formatter to allow only one middle space
                  // FilteringTextInputFormatter.deny(RegExp(r'^\s')),
                  // FilteringTextInputFormatter.allow(
                  //     RegExp(r'[0-9\s]')), // Allow letters,

                  // LengthLimitingTextInputFormatter(10),
                ],
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'Please enter skills';
                  }
                  return null;
                },
                isErrorText: false,
                isErrorTextString: "Please enter skills",
                keyboardPopType: TextInputType.text,
                icontap: () {},
                isicon: false,
                passwordicon: Icons.visibility,
                lablename: 'Skills (Optional)',
                isread: true,
                textCapitalization: TextCapitalization.sentences,
                onChangeVal: (value) async {
                  provider.OptionalSKillFun = value.toString();
                },
              ),
              SizedBox(
                height: 2.5.h,
              ),
              GlobalNormalButton(
                width: 100.w,
                text: "Save",
                onPressed: () {
                  if (selectedUsers.isEmpty) {
                    showDialog(
                      context: context,
                      builder: (context) => AlertDialog(
                        title: GlobalText(
                          text: "Incomplete Form",
                          fontSize: 9.sp,
                          color: ThemeConstants.primary,
                          fontWeight: FontWeight.w500,
                        ),
                        content: GlobalText(
                          text:
                              "Please select at least one role before saving.",
                          fontSize: 9.sp,
                          color: ThemeConstants.callcolor,
                          fontWeight: FontWeight.w400,
                        ),
                        actions: [
                          TextButton(
                            onPressed: () => Navigator.of(context).pop(),
                            child: GlobalText(
                              text: "OK",
                              color: ThemeConstants.primaryColorDark,
                              fontSize: 9.sp,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        ],
                      ),
                    );
                    return;
                  }

                  debugPrint("Saving with selected roles: $selectedUserNames");
                  context.read<SkillProvider>().SaveSkills();
                },
              )
            ],
          );
        },
      ),
    );
  }
}

// class JobMultiDropdown extends StatefulWidget {
//   @override
//   _JobMultiDropdownState createState() => _JobMultiDropdownState();
// }

// class _JobMultiDropdownState extends State<JobMultiDropdown> {
//   @override
//   void initState() {
//     // TODO: implement initState
//     super.initState();
//     WidgetsBinding.instance.addPostFrameCallback((_) async {
//       await context.read<SkillProvider>().GetSkillsByFindJobCategory();
//     });
//   }

//   final controller = MultiSelectController<User>();
//   List<User> selectedUsers = []; // To store selected users
//   String selectedUserNames = ""; // To store converted names as string
//   // Updated items list with job roles
//   var items = [
//     DropdownItem(label: 'Telesales', value: User(name: 'Telesales', id: 1)),
//     DropdownItem(
//         label: 'Telesales/telemarketing',
//         value: User(name: 'Telesales/telemarketing', id: 2)),
//     DropdownItem(
//         label: 'Communication', value: User(name: 'Communication', id: 3)),
//     DropdownItem(
//         label: 'Time management', value: User(name: 'Time management', id: 4)),
//   ];

//   final TextEditingController contactNumberController = TextEditingController();
//   @override
//   Widget build(BuildContext context) {
//     final provider = context.read<SkillProvider>();
//     return Padding(
//       padding: EdgeInsets.symmetric(horizontal: 2.5.w, vertical: 2.1.h),
//       child: Column(
//         children: [
//           MultiDropdown<User>(
//             items: items,
//             controller: controller,
//             enabled: true,
//             searchEnabled: true,
//             chipDecoration: ChipDecoration(
//               border: Border.all(width: 0.1.w, color: ThemeConstants.primary),
//               backgroundColor: ThemeConstants.colorgreyshade200,
//               labelStyle: GoogleFonts.inter(
//                   color: ThemeConstants.primary,
//                   fontSize: 9.sp,
//                   fontWeight: FontWeight.w400), // Changed to match the image
//               wrap: true,
//               runSpacing: 2,
//               spacing: 10,
//             ),
//             fieldDecoration: FieldDecoration(
//               hintText: 'Pick a maximum of 10 roles', // Updated hint text
//               hintStyle: GoogleFonts.inter(
//                   fontSize: 9.sp,
//                   color: ThemeConstants.hintTextColor,
//                   fontWeight: FontWeight.w500),
//               showClearIcon: false,
//               border: OutlineInputBorder(
//                 borderRadius: BorderRadius.circular(13),
//                 borderSide: BorderSide(color: Colors.grey.shade300),
//               ),
//               focusedBorder: OutlineInputBorder(
//                 borderRadius: BorderRadius.circular(13),
//                 borderSide: BorderSide(
//                   color: ThemeConstants
//                       .textFeildBorder, // Changed to match the theme
//                 ),
//               ),
//             ),
//             dropdownDecoration: DropdownDecoration(
//               marginTop: 2,
//               maxHeight: 500,
//               header: Padding(
//                   padding: EdgeInsets.all(2.1.h),
//                   child: GlobalText(
//                     text: "Select roles from the list",
//                     fontSize: 9.sp,
//                     color: ThemeConstants.primaryColorLight,
//                     fontWeight: FontWeight.w400,
//                   )),
//             ),
//             dropdownItemDecoration: DropdownItemDecoration(
//               selectedBackgroundColor: ThemeConstants.primary,
//               textColor: ThemeConstants.blackColor,
//               selectedTextColor: ThemeConstants.whiteBackgroundCLR,

//               selectedIcon: const Icon(Icons.check_box,
//                   color: ThemeConstants.whiteBackgroundCLR), // Changed color
//               disabledIcon: Icon(Icons.lock, color: Colors.grey.shade300),
//             ),
//             validator: (value) {
//               if (value == null || value.isEmpty) {
//                 return 'Please select at least one role';
//               }
//               return null;
//             },
//             onSelectionChange: (selectedItems) {
//               selectedUsers = selectedItems; // update list

//               selectedUserNames =
//                   selectedItems.map((user) => user.name).join(", ");

//               debugPrint("Selected User Names: $selectedUserNames");
//               debugPrint("OnSelectionChange: $selectedItems");
//             },
//           ),
//           SizedBox(height: 2.1.h),
//           EmployerCustomFeilds(
//             initialValue: provider.getoptionalSkills,
//             controller: contactNumberController,
//             maxLines: 1,
//             minLines: 1,
//             hintText: "skills (Optional)",
//             isPassword: false,
//             isSuffixPressed: () {},
//             isObscureText: false,
//             typeOfRed: <TextInputFormatter>[
//               SingleSpaceFormatter(), // Custom formatter to allow only one middle space
//               // FilteringTextInputFormatter.deny(RegExp(r'^\s')),
//               // FilteringTextInputFormatter.allow(
//               //     RegExp(r'[0-9\s]')), // Allow letters,

//               LengthLimitingTextInputFormatter(10),
//             ],
//             validator: (value) {
//               if (value == null || value.isEmpty) {
//                 return 'Please enter skills';
//               }
//               return null;
//             },
//             isErrorText: false,
//             isErrorTextString: "Please enter skills",
//             keyboardPopType: TextInputType.number,
//             icontap: () {},
//             isicon: false,
//             passwordicon: Icons.visibility,
//             lablename: 'Skills (Optional)',
//             isread: true,
//             textCapitalization: TextCapitalization.sentences,
//             onChangeVal: (value) async {
//               // provider.setContactPersonNumber = value.toString();
//             },
//           ),
//           SizedBox(
//             height: 2.1.h,
//           ),
//           GlobalNormalButton(
//               width: 60.w,
//               text: "Save",
//               onPressed: () {
//                 if (selectedUsers.isEmpty) {
//                   showDialog(
//                     context: context,
//                     builder: (context) => AlertDialog(
//                       title: GlobalText(
//                         text: "Incomplete Form",
//                         fontSize: 9.sp,
//                         color: ThemeConstants.primary,
//                         fontWeight: FontWeight.w500,
//                       ),
//                       content: GlobalText(
//                         text: "Please select at least one role before saving.",
//                         fontSize: 9.sp,
//                         color: ThemeConstants.callcolor,
//                         fontWeight: FontWeight.w400,
//                       ),
//                       actions: [
//                         TextButton(
//                           onPressed: () => Navigator.of(context).pop(),
//                           child: GlobalText(
//                             text: "OK",
//                             color: ThemeConstants.primaryColorDark,
//                             fontSize: 9.sp,
//                             fontWeight: FontWeight.w600,
//                           ),
//                         ),
//                       ],
//                     ),
//                   );
//                   return;
//                 }

//                 // If all good, continue saving
//                 debugPrint("Saving with selected roles: $selectedUserNames");

//                 // Proceed to save
//                 Twl.navigateBack();
//               })
//         ],
//       ),
//     );
//   }
// }

class User {
  final String name;
  final int id;

  User({required this.name, required this.id});

  @override
  String toString() {
    return 'User(name: $name, id: $id)';
  }
}
