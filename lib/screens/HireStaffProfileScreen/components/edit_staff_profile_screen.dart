import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'package:sizer/sizer.dart';

import '../../../components/buttons/common_button.dart';
import '../../../components/buttons/global_button2.dart';
import '../../../components/text/text_widget.dart';
import '../../../constants/theme_constants.dart';
import '../../../utils/helpers/twl.dart';
import '../../RestaurantFormScreen/components/common_textfeild_restuarnt.dart';
import '../../WorkExperienceScreen/components/common_textform_feild.dart';
import '../Provider/staff_profile_provider.dart';
import 'profile_form_Component.dart';

class EditStaffProfileScreen extends StatelessWidget {
  const EditStaffProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final TextEditingController companyNameController = TextEditingController();
    final TextEditingController industryTypeController =
        TextEditingController();
    final TextEditingController locationNameController =
        TextEditingController();
    final TextEditingController yearEstablishedController =
        TextEditingController();
    final TextEditingController companySizeController = TextEditingController();
    final TextEditingController profileFullNameController =
        TextEditingController();
    final TextEditingController profileEmailNameController =
        TextEditingController();
    final TextEditingController profilePhoneController =
        TextEditingController();

    return Scaffold(
      resizeToAvoidBottomInset: true,
      backgroundColor: ThemeConstants.whiteBackgroundCLR,
      appBar: AppBar(
        surfaceTintColor: ThemeConstants.whiteBackgroundCLR,
        automaticallyImplyLeading: false,
        backgroundColor: ThemeConstants.whiteBackgroundCLR,
        title: GlobalText(
          text: "Profile",
          fontSize: 10.sp,
          color: ThemeConstants.blackColor,
          fontWeight: FontWeight.w700,
        ),
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: 2.5.w, vertical: 2.1.h),
          child: Column(
            children: [
              Align(
                alignment: Alignment.center,
                child: GlobalText(
                  textAlign: TextAlign.center,
                  text: "Company Info".tr,
                  fontSize: 9.sp,
                  fontWeight: FontWeight.w500,
                  color: ThemeConstants.blackColor,
                ),
              ),
              SizedBox(
                height: 2.1.h,
              ),
              ProfileFormComponent(
                initialValue: "",
                controller: companyNameController,
                maxLines: 1,
                minLines: 1,
                hintText: "Company name",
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
                    return 'Please enter Company name';
                  }
                  return null;
                },
                isErrorText: false,
                isErrorTextString: "Please enter Company name",
                keyboardPopType: TextInputType.text,
                icontap: () {},
                isicon: false,
                passwordicon: Icons.visibility,
                lablename: 'Company name',
                isread: true,
                textCapitalization: TextCapitalization.sentences,
                onChangeVal: (value) async {
                  // resProvider.setAdressData = value.toString();
                },
              ),
              SizedBox(
                height: 2.1.h,
              ),
              //industry type
              ProfileFormComponent(
                initialValue: "",
                controller: industryTypeController,
                maxLines: 1,
                minLines: 1,
                hintText: "Industry type",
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
                    return 'Please enter Industry type';
                  }
                  return null;
                },
                isErrorText: false,
                isErrorTextString: "Please enter Industry type",
                keyboardPopType: TextInputType.text,
                icontap: () {},
                isicon: false,
                passwordicon: Icons.visibility,
                lablename: 'Industry type',
                isread: true,
                textCapitalization: TextCapitalization.sentences,
                onChangeVal: (value) async {
                  // resProvider.setAdressData = value.toString();
                },
              ),
              SizedBox(
                height: 2.1.h,
              ),
              //location
              SizedBox(
                height: 2.1.h,
              ),
              //industry type
              ProfileFormComponent(
                initialValue: "",
                controller: locationNameController,
                maxLines: 1,
                minLines: 1,
                hintText: "Location",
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
                    return 'Please enter Location';
                  }
                  return null;
                },
                isErrorText: false,
                isErrorTextString: "Please enter Location",
                keyboardPopType: TextInputType.text,
                icontap: () {},
                isicon: false,
                passwordicon: Icons.visibility,
                lablename: 'Location',
                isread: true,
                textCapitalization: TextCapitalization.sentences,
                onChangeVal: (value) async {
                  // resProvider.setAdressData = value.toString();
                },
              ),
              //year established
              SizedBox(
                height: 2.1.h,
              ),

              ProfileFormComponent(
                initialValue: "",
                controller: yearEstablishedController,
                maxLines: 1,
                minLines: 1,
                hintText: "Year Established",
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
                    return 'Please enter Year Established';
                  }
                  return null;
                },
                isErrorText: false,
                isErrorTextString: "Please enter Year Established",
                keyboardPopType: TextInputType.text,
                icontap: () {},
                isicon: false,
                passwordicon: Icons.visibility,
                lablename: 'Year Established',
                isread: true,
                textCapitalization: TextCapitalization.sentences,
                onChangeVal: (value) async {
                  // resProvider.setAdressData = value.toString();
                },
              ),
              SizedBox(
                height: 2.1.h,
              ),
              //comapny size
              ProfileFormComponent(
                initialValue: "",
                controller: companySizeController,
                maxLines: 1,
                minLines: 1,
                hintText: "Company Size",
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
                  // resProvider.setAdressData = value.toString();
                },
              ),
              SizedBox(
                height: 2.1.h,
              ),

              ProfileFormComponent(
                initialValue: "",
                controller: companySizeController,
                maxLines: 8,
                minLines: 6,
                hintText: "About company",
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
                    return 'Please enter About company';
                  }
                  return null;
                },
                isErrorText: false,
                isErrorTextString: "Please enter About company",
                keyboardPopType: TextInputType.text,
                icontap: () {},
                isicon: false,
                passwordicon: Icons.visibility,
                lablename: 'About company',
                isread: true,
                textCapitalization: TextCapitalization.sentences,
                onChangeVal: (value) async {
                  // resProvider.setAdressData = value.toString();
                },
              ),
              SizedBox(
                height: 2.5.h,
              ),
              GlobalText(
                textAlign: TextAlign.center,
                text: "Recruiter Details",
                fontSize: 9.sp,
                fontWeight: FontWeight.w500,
                color: ThemeConstants.blackColor,
              ),
              SizedBox(
                height: 2.2.h,
              ),
              ProfileFormComponent(
                initialValue: "",
                controller: profileFullNameController,
                maxLines: 1,
                minLines: 1,
                hintText: "Full Name",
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
                    return 'Please enter Full Name';
                  }
                  return null;
                },
                isErrorText: false,
                isErrorTextString: "Please enter Full Name",
                keyboardPopType: TextInputType.text,
                icontap: () {},
                isicon: false,
                passwordicon: Icons.visibility,
                lablename: 'Full Name',
                isread: true,
                textCapitalization: TextCapitalization.sentences,
                onChangeVal: (value) async {
                  // resProvider.setAdressData = value.toString();
                },
              ),

              SizedBox(
                height: 2.2.h,
              ),
              ProfileFormComponent(
                initialValue: "",
                controller: profileEmailNameController,
                maxLines: 1,
                minLines: 1,
                hintText: "Email",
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
                    return 'Please enter Email';
                  }
                  return null;
                },
                isErrorText: false,
                isErrorTextString: "Please enter Email",
                keyboardPopType: TextInputType.text,
                icontap: () {},
                isicon: false,
                passwordicon: Icons.visibility,
                lablename: 'Email',
                isread: true,
                textCapitalization: TextCapitalization.sentences,
                onChangeVal: (value) async {
                  // resProvider.setAdressData = value.toString();
                },
              ),

              // phone number

              SizedBox(
                height: 2.2.h,
              ),
              ProfileFormComponent(
                initialValue: "",
                controller: profilePhoneController,
                maxLines: 1,
                minLines: 1,
                hintText: "Phone Number",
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
                    return 'Please enter Phone Number';
                  }
                  return null;
                },
                isErrorText: false,
                isErrorTextString: "Please enter Phone Number",
                keyboardPopType: TextInputType.text,
                icontap: () {},
                isicon: false,
                passwordicon: Icons.visibility,
                lablename: 'Phone Number',
                isread: true,
                textCapitalization: TextCapitalization.sentences,
                onChangeVal: (value) async {
                  // resProvider.setAdressData = value.toString();
                },
              ),
              //hiring
              SizedBox(
                height: 2.2.h,
              ),
              Consumer<StaffProfileProvider>(
                builder: (BuildContext context, restProvider, Widget? child) {
                  return DropdownButtonFormField<String>(
                    value: restProvider.companyHire.isNotEmpty
                        ? restProvider.companyHire
                        : null,
                    items: restProvider.companyHireList.map((res) {
                      return DropdownMenuItem<String>(
                        value: res,
                        child: GlobalText(
                          text: res,
                          color: ThemeConstants.primary,
                          fontSize: 9.sp,
                          fontWeight: FontWeight.w500,
                        ),
                      );
                    }).toList(),
                    onChanged: (value) {
                      if (value != null) {
                        restProvider.setHireTypeRes(value);
                      }
                    },
                    decoration: InputDecoration(
                      hintText: "vvvh",
                      labelText: "vvvh",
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
                      filled: true,
                      fillColor: ThemeConstants.textFeildFillColor,
                      contentPadding: EdgeInsets.symmetric(
                        horizontal: 2.2.w,
                        vertical: 1.8.h,
                      ),
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(6),
                        borderSide: BorderSide(
                          color: ThemeConstants.textFeildBorder,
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
                      focusedBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(6),
                        borderSide: BorderSide(
                          color: ThemeConstants.textFeildBorder,
                          width: 0.2.w,
                        ),
                      ),
                    ),
                    icon: Icon(Icons.arrow_drop_down),
                  );
                },
              ),
            ],
          ),
        ),
      ),
      bottomNavigationBar: Container(
        color: Colors.white,
        height: 8.0.h,
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: 2.3.w),
          child: Row(
            children: [
              Expanded(
                  child: SizedBox(
                height: 6.3.h,
                child: BorderChatButton(
                  buttonTap: () {
                    Twl.navigateBack();
                  },
                  buttonText: 'Cancel',
                  buttonBgColor: ThemeConstants.whiteBackgroundCLR,
                  textColor: ThemeConstants.primary,
                ),
              )),
              SizedBox(
                width: 2.3.w,
              ),
              Expanded(
                  child: GlobalNormalButton(
                      height: 6.3.h,
                      text: "Save Changes",
                      onPressed: () {
                        Twl.navigateBack();
                      }))
            ],
          ),
        ),
      ),
    );
  }
}
