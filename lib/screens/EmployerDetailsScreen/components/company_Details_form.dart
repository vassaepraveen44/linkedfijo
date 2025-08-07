import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_starter_kit/components/text/text_widget.dart';
import 'package:flutter_starter_kit/screens/EmployerDetailsScreen/Providers/employer_Provider.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:multi_dropdown/multi_dropdown.dart';

import 'package:provider/provider.dart';
import 'package:sizer/sizer.dart';

import '../../../components/buttons/global_button2.dart';
import '../../../constants/theme_constants.dart';
import '../../../utils/helpers/twl.dart';
import '../../WorkExperienceScreen/components/common_textform_feild.dart';
import 'employer_custom_feilds.dart';
import 'package:form_searchable_dropdown/form_searchable_dropdown.dart';

class CompanyDetailsForm extends StatefulWidget {
  const CompanyDetailsForm({super.key});

  @override
  State<CompanyDetailsForm> createState() => _CompanyDetailsFormState();
}

class _CompanyDetailsFormState extends State<CompanyDetailsForm> {
  @override
  Widget build(BuildContext context) {
    final provider = Provider.of<EmployerProvider>(context);
    final file = provider.getLogoFile;
    TextEditingController interviewLocationController = TextEditingController();
    final TextEditingController companyNameController = TextEditingController();
    TextEditingController companySizeController = TextEditingController();
    TextEditingController industryTypeController = TextEditingController();
    TextEditingController companyAdressController = TextEditingController();
    TextEditingController contactPersonController = TextEditingController();
    TextEditingController contactNumberController = TextEditingController();
    TextEditingController languagePreferController = TextEditingController();

    List<String> selectedLocations = [];
    String selectedLocationsString = "";

    return Consumer<EmployerProvider>(
      builder: (BuildContext context, provider, Widget? child) {
        return GestureDetector(
          onTap: () {
            FocusScope.of(context).unfocus(); // Dismiss the keyboard
          },
          child: Column(
            children: [
              // _buildDropdownField(
              //   hintText: provider.selectedLanguages.isEmpty
              //       ? 'Select Languages'
              //       : provider.selectedLanguages.join(', '),
              //   onTap: () {
              //     _showLanguagesSelectionDialog();
              //   },
              // ),
              EmployerCustomFeilds(
                initialValue: provider.preferredLang,
                controller: languagePreferController,
                maxLines: 1,
                minLines: 1,
                hintText: "preferred Languages",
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
                    return 'Please enter preferred Languages';
                  }
                  return null;
                },
                isErrorText: false,
                isErrorTextString: "Please enter preferred Languages",
                keyboardPopType: TextInputType.text,
                icontap: () {},
                isicon: false,
                passwordicon: Icons.visibility,
                lablename: 'preferred Languages',
                isread: true,
                textCapitalization: TextCapitalization.sentences,
                onChangeVal: (value) async {
                  provider.setPreferredLang = value.toString();
                },
              ),
              SizedBox(height: 2.h),

              // interview loaction
              EmployerCustomFeilds(
                initialValue: provider.interviewLocation,
                controller: interviewLocationController,
                maxLines: 1,
                minLines: 1,
                hintText: "Interview Location",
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
                    return 'Please enter Interview Location';
                  }
                  return null;
                },
                isErrorText: false,
                isErrorTextString: "Please enter Interview Location",
                keyboardPopType: TextInputType.text,
                icontap: () {},
                isicon: false,
                passwordicon: Icons.visibility,
                lablename: 'Interview Location',
                isread: true,
                textCapitalization: TextCapitalization.sentences,
                onChangeVal: (value) async {
                  provider.setInterviewLocation = value.toString();
                },
              ),
              SizedBox(height: 2.h),

//company name
              EmployerCustomFeilds(
                initialValue: provider.companyName,
                controller: companyNameController,
                maxLines: 1,
                minLines: 1,
                hintText: "Company Name",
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
                    return 'Please enter Company Name';
                  }
                  return null;
                },
                isErrorText: false,
                isErrorTextString: "Please enter Company Name",
                keyboardPopType: TextInputType.text,
                icontap: () {},
                isicon: false,
                passwordicon: Icons.visibility,
                lablename: 'Company Name',
                isread: true,
                textCapitalization: TextCapitalization.sentences,
                onChangeVal: (value) async {
                  provider.companyName = value.toString();
                },
              ),
              SizedBox(
                height: 2.1.h,
              ),

              // company Size
              EmployerCustomFeilds(
                initialValue: provider.companySize,
                controller: companySizeController,
                maxLines: 1,
                minLines: 1,
                hintText: "Company Size",
                isPassword: false,
                isSuffixPressed: () {},
                isObscureText: false,
                typeOfRed: <TextInputFormatter>[
                  SingleSpaceFormatter(), // Custom formatter to allow only one middle space
                  FilteringTextInputFormatter.deny(RegExp(r'^\s')),
                  // FilteringTextInputFormatter.allow(
                  //     RegExp(r'[0-9,\s]')), // Allow letters,

                  // LengthLimitingTextInputFormatter(10),
                ],
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'Please enter Company Size';
                  }
                  return null;
                },
                isErrorText: false,
                isErrorTextString: "Please enter Company Size",
                keyboardPopType: TextInputType.text,
                icontap: () {},
                isicon: false,
                passwordicon: Icons.visibility,
                lablename: 'Company Size',
                isread: true,
                textCapitalization: TextCapitalization.sentences,
                onChangeVal: (value) async {
                  provider.setCompanySize = value.toString();
                },
              ),
              SizedBox(height: 2.h),
              //Industry Type

              //Company Address
              EmployerCustomFeilds(
                initialValue: provider.companyAddress,
                controller: companyAdressController,
                maxLines: 1,
                minLines: 1,
                hintText: "Company Address",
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
                    return 'Please enter Company Address';
                  }
                  return null;
                },
                isErrorText: false,
                isErrorTextString: "Please enter Company Address",
                keyboardPopType: TextInputType.text,
                icontap: () {},
                isicon: false,
                passwordicon: Icons.visibility,
                lablename: 'Company Address',
                isread: true,
                textCapitalization: TextCapitalization.sentences,
                onChangeVal: (value) async {
                  provider.setCompanyAddress = value.toString();
                },
              ),
              SizedBox(height: 2.h),
              // Posted By / Contact Person
              EmployerCustomFeilds(
                initialValue: provider.contactPersonName,
                controller: contactPersonController,
                maxLines: 1,
                minLines: 1,
                hintText: "Posted By / Contact Person",
                isPassword: false,
                isSuffixPressed: () {},
                isObscureText: false,
                typeOfRed: <TextInputFormatter>[
                  SingleSpaceFormatter(), // Custom formatter to allow only one middle space
                  // FilteringTextInputFormatter.deny(RegExp(r'^\s')),
                  // FilteringTextInputFormatter.allow(
                  //     RegExp(r'[0-9\s]')), // Allow letters,

                  LengthLimitingTextInputFormatter(10),
                ],
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'Please enter Contact Person';
                  }
                  return null;
                },
                isErrorText: false,
                isErrorTextString: "Please enter Contact Person",
                keyboardPopType: TextInputType.text,
                icontap: () {},
                isicon: false,
                passwordicon: Icons.visibility,
                lablename: 'Contact Person',
                isread: true,
                textCapitalization: TextCapitalization.sentences,
                onChangeVal: (value) async {
                  provider.setContactPersonName = value.toString();
                },
              ),
              //Contact Number (Optional)

              SizedBox(height: 2.h),
              EmployerCustomFeilds(
                initialValue: provider.contactPersonNumber,
                controller: contactNumberController,
                maxLines: 1,
                minLines: 1,
                hintText: "Contact Number (Optional)",
                isPassword: false,
                isSuffixPressed: () {},
                isObscureText: false,
                typeOfRed: <TextInputFormatter>[
                  SingleSpaceFormatter(), // Custom formatter to allow only one middle space
                  // FilteringTextInputFormatter.deny(RegExp(r'^\s')),
                  // FilteringTextInputFormatter.allow(
                  //     RegExp(r'[0-9\s]')), // Allow letters,

                  LengthLimitingTextInputFormatter(10),
                ],
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'Please enter Contact Number';
                  }
                  return null;
                },
                isErrorText: false,
                isErrorTextString: "Please enter Contact Number",
                keyboardPopType: TextInputType.number,
                icontap: () {},
                isicon: false,
                passwordicon: Icons.visibility,
                lablename: 'Contact Number (Optional)',
                isread: true,
                textCapitalization: TextCapitalization.sentences,
                onChangeVal: (value) async {
                  provider.setContactPersonNumber = value.toString();
                },
              ),

              SizedBox(height: 2.h),
//upload company logo
              GestureDetector(
                onTap: () => provider.pickResume(),
                child: Container(
                  width: double.infinity,
                  height: 180,
                  margin: const EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    color: Colors.grey[50],
                    borderRadius: BorderRadius.circular(12),
                    border: Border.all(color: Colors.grey.shade300),
                  ),
                  child: file == null
                      ? const Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Icon(Icons.upload_file,
                                size: 40, color: Colors.black),
                            SizedBox(height: 10),
                            Text(
                              "Upload Logo",
                              style: TextStyle(
                                  fontWeight: FontWeight.w600, fontSize: 16),
                            ),
                            SizedBox(height: 6),
                            Text(
                              "No chosen file",
                              style:
                                  TextStyle(fontSize: 14, color: Colors.grey),
                            ),
                          ],
                        )
                      : ClipRRect(
                          borderRadius: BorderRadius.circular(10),
                          child: Image.file(
                            file,
                            fit: BoxFit.cover,
                            width: double.infinity,
                            height: double.infinity,
                          ),
                        ),
                ),
              ),

              SizedBox(height: 18.h),

              GlobalNormalButton(
                text: 'Next',
                width: 90.w,
                height: 6.h,
                onPressed: () {
                  if (provider.selectedLanguages.toString().isEmpty ||
                      provider.interviewLocation.trim().isEmpty ||
                      provider.getLogoFile == null ||
                      provider.getLogoFile == "" ||
                      provider.companySize.trim().isEmpty) {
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
                          text: "Please fill in all fields before proceeding.",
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
                  } else {
                    provider.setCompanyDetailsComplete(true);
                    provider.setSelectedIndex(
                        1); // Automatically select Job Details tab
                  }
                },
              ),
              // GlobalNormalButton(
              //   text: 'Next',
              //   width: 90.w,
              //   height: 6.h,
              //   onPressed: () {
              //     // Handle next button tap
              //     if (provider.interviewLocation.trim().isEmpty ||
              //         provider.companySize.trim().isEmpty ||
              //         provider.industryType.trim().isEmpty ||
              //         provider.companyAddress.trim().isEmpty ||
              //         provider.contactPersonName.trim().isEmpty ||
              //         provider.contactPersonNumber.trim().isEmpty) {
              //       // Show Dialog if any field is empty
              //       showDialog(
              //         context: context,
              //         builder: (context) => AlertDialog(
              //           title: GlobalText(
              //             text: "InComplete Form",
              //             fontSize: 9.sp,
              //             color: ThemeConstants.primary,
              //             fontWeight: FontWeight.w500,
              //           ),
              //           content: GlobalText(
              //             text: "Please fill in all fields before saving.",
              //             fontSize: 9.sp,
              //             color: ThemeConstants.callcolor,
              //             fontWeight: FontWeight.w400,
              //           ),
              //           actions: [
              //             TextButton(
              //               onPressed: () => Navigator.of(context).pop(),
              //               child: GlobalText(
              //                 text: "ok",
              //                 color: ThemeConstants.primaryColorDark,
              //                 fontSize: 9.sp,
              //                 fontWeight: FontWeight.w600,
              //               ),
              //             ),
              //           ],
              //         ),
              //       );
              //     } else {
              //       // All fields are filled
              //       Twl.navigateBack();
              //     }
              //     //  if (certificateKey.currentState!.validate()) {
              //     //     Twl.navigateBack();
              //     //   }
              //   },
              // ),
              // SizedBox(
              //   height: 2.1.h,
              // ),
            ],
          ),
        );
      },
    );
  }

  void _showLanguagesSelectionDialog() {
    final provider = Provider.of<EmployerProvider>(context, listen: false);
    final tempSelectedLanguages = List<String>.from(provider.selectedLanguages);

    showDialog(
      context: context,
      builder: (BuildContext context) {
        return StatefulBuilder(
          builder: (context, setDialogState) {
            return AlertDialog(
              title: const Text('Select Languages'),
              content: SizedBox(
                width: double.maxFinite,
                child: ListView.builder(
                  shrinkWrap: true,
                  itemCount: provider.availableLanguages.length,
                  itemBuilder: (context, index) {
                    final language = provider.availableLanguages[index];
                    final isSelected = tempSelectedLanguages.contains(language);

                    return CheckboxListTile(
                      title: GlobalText(
                        text: language,
                        fontSize: 9.sp,
                        color: ThemeConstants.primary,
                      ),
                      value: isSelected,
                      activeColor: ThemeConstants.primary,
                      onChanged: (bool? value) {
                        setDialogState(() {
                          if (value == true) {
                            tempSelectedLanguages.add(language);
                          } else {
                            tempSelectedLanguages.remove(language);
                          }
                          print("selected langaguge $language");
                        });
                      },
                    );
                  },
                ),
              ),
              actions: [
                TextButton(
                  onPressed: () => Navigator.of(context).pop(),
                  child: const Text('Cancel',
                      style: TextStyle(color: ThemeConstants.primary)),
                ),
                TextButton(
                  onPressed: () {
                    // Update both provider and local state
                    provider.setSelectedLanguages(tempSelectedLanguages);
                    provider.selectedLanguages.clear();
                    provider.selectedLanguages.addAll(tempSelectedLanguages);
                    // setState(() {

                    // });
                    Navigator.of(context).pop();
                  },
                  child: const Text('Done',
                      style: TextStyle(color: ThemeConstants.primary)),
                ),
              ],
            );
          },
        );
      },
    );
  }

  Widget _buildDropdownField({
    required String hintText,
    required VoidCallback onTap,
  }) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: EdgeInsets.symmetric(horizontal: 3.w, vertical: 1.5.h),
        decoration: BoxDecoration(
          color: ThemeConstants.textFeildFillColor,
          borderRadius: BorderRadius.circular(8),
          border:
              Border.all(color: ThemeConstants.textFeildBorder, width: 0.2.w),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            GlobalText(
              text: hintText,
              fontSize: 10.sp,
              color: Colors.black,
            ),
            Icon(
              Icons.keyboard_arrow_down,
              color: Colors.grey.shade600,
              size: 20,
            ),
          ],
        ),
      ),
    );
  }
}
