import 'package:animated_custom_dropdown/custom_dropdown.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'package:sizer/sizer.dart';

import '../../../components/buttons/global_button.dart';
import '../../../components/text/text_widget.dart';
import '../../../constants/theme_constants.dart';
import '../../../providers/profile_provider.dart';
import '../../JobPrefrencesScreen/Provider/location_provider.dart';
import '../../WorkExperienceScreen/components/common_textform_feild.dart';

class LocationEditScreen extends StatefulWidget {
  const LocationEditScreen({super.key});

  @override
  State<LocationEditScreen> createState() => _LocationEditScreenState();
}

class _LocationEditScreenState extends State<LocationEditScreen> {
  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) async {
      await context.read<LocationProvider>().GetLocation(context);

      setState(() {
        context.read<LocationProvider>().countryNameData =
            context.read<LocationProvider>().getlocationList['country'];
        context.read<LocationProvider>().stateNameData =
            context.read<LocationProvider>().getlocationList['state'];
        context.read<LocationProvider>().zipNameDataFUn =
            context.read<LocationProvider>().getlocationList['pin_code'];
        context.read<LocationProvider>().cityFun =
            context.read<LocationProvider>().getlocationList['city'];
        context.read<LocationProvider>().fullAddressNameData =
            context.read<LocationProvider>().getlocationList['address'];
      });
    });
  }

  final List<String> countryLists = const [
    'United States',
    'Canada',
    'Mexico',
    'United Kingdom',
    'Germany',
    'France',
    'Japan',
    'China',
    'India',
    'Australia',
    // …add as many as you need
  ];

  // String? statesName;

  final List<String> stateLists = const [
    'Andhra Pradesh',
    'Telegana',
    'Maharastra',
    'Rajasthan',
    'Gujarat',
    'Tamilnadu',
    'Karanataka',
    'Kerala',
    'Odisa',
    'Madhya Pradesh',
    // …add as many as you need
  ];

  TextEditingController zipCodeController = TextEditingController();
  TextEditingController adressController = TextEditingController();
  TextEditingController citycontroller = TextEditingController();
  final GlobalKey<FormState> locationKey = GlobalKey<FormState>();

  @override
  Widget build(BuildContext context) {
    final workprovider = context.read<LocationProvider>();
    return Scaffold(
      resizeToAvoidBottomInset: true,
      backgroundColor: ThemeConstants.whiteBackgroundCLR,
      appBar: AppBar(
        backgroundColor: ThemeConstants.whiteBackgroundCLR,
        surfaceTintColor: ThemeConstants.whiteBackgroundCLR,
        automaticallyImplyLeading: true,
        title: GlobalText(
          text: 'Location',
          fontSize: 14.sp,
          fontWeight: FontWeight.bold,
        ),
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: 3.2.w, vertical: 2.1.h),
          child: Consumer<LocationProvider>(
            builder: (BuildContext context, value, Widget? child) {
              return Column(
                children: [
                  CustomDropdown<String>(
                    hintText: 'Country',
                    items: countryLists,
                    initialItem: workprovider.countryName.isEmpty
                        ? null
                        : workprovider.countryName,
                    onChanged: (value) {
                      // setState(() => countryName = value);
                      workprovider.countryNameData = value.toString();
                    },
                    decoration: CustomDropdownDecoration(
                      listItemStyle: GoogleFonts.inter(
                        textStyle: TextStyle(
                            color: ThemeConstants.blackColor,
                            fontSize: 9.sp,
                            fontWeight: FontWeight.w500),
                      ),
                      closedFillColor: ThemeConstants.textFeildFillColor,
                      closedBorder: Border.all(
                        color: ThemeConstants.textFeildBorder,
                        width: 0.2.w,
                      ),
                      closedBorderRadius: BorderRadius.circular(8),
                      hintStyle: GoogleFonts.inter(
                        textStyle: TextStyle(
                            color: ThemeConstants.backgroundColorDark,
                            fontSize: 9.sp,
                            fontWeight: FontWeight.w500),
                      ),
                    ),
                    validator: (value) {
                      if (value == null || value.isEmpty) {
                        return 'Please select a Country';
                      }
                      return null;
                    },
                  ),
                  SizedBox(
                    height: 2.1.h,
                  ),
                  CustomDropdown<String>(
                    hintText: 'State',
                    items: stateLists,
                    initialItem: workprovider.stateName.isEmpty
                        ? null
                        : workprovider.stateName,
                    onChanged: (value) {
                      // setState(() => statesName = value);
                      workprovider.stateNameData = value.toString();
                    },
                    decoration: CustomDropdownDecoration(
                      listItemStyle: GoogleFonts.inter(
                        textStyle: TextStyle(
                            color: ThemeConstants.blackColor,
                            fontSize: 9.sp,
                            fontWeight: FontWeight.w500),
                      ),
                      closedFillColor: ThemeConstants.textFeildFillColor,
                      closedBorder: Border.all(
                        color: ThemeConstants.textFeildBorder,
                        width: 0.2.w,
                      ),
                      closedBorderRadius: BorderRadius.circular(8),
                      hintStyle: GoogleFonts.inter(
                        textStyle: TextStyle(
                            color: ThemeConstants.backgroundColorDark,
                            fontSize: 9.sp,
                            fontWeight: FontWeight.w500),
                      ),
                    ),
                    validator: (value) {
                      if (value == null || value.isEmpty) {
                        return 'Please select a State';
                      }
                      return null;
                    },
                  ),
                  SizedBox(
                    height: 2.1.h,
                  ),
                  JobCommonTextFeild(
                    initialValue: workprovider.zipCodeName,
                    controller: zipCodeController,
                    maxLines: 1,
                    minLines: 1,
                    hintText: "ZIP/PIN code",
                    isPassword: false,
                    isSuffixPressed: () {},
                    isObscureText: false,
                    typeOfRed: <TextInputFormatter>[
                      SingleSpaceFormatter(), // Custom formatter to allow only one middle space
                      // FilteringTextInputFormatter.deny(RegExp(r'^\s')),
                      // FilteringTextInputFormatter.allow(
                      //     RegExp(r'[0-9\s]')), // Allow letters,

                      LengthLimitingTextInputFormatter(6),
                    ],
                    validator: (value) {
                      if (value == null || value.isEmpty) {
                        return 'Please enter ZIP/PIN code';
                      }
                      return null;
                    },
                    isErrorText: false,
                    isErrorTextString: "Please enter ZIP/PIN code",
                    keyboardPopType: TextInputType.text,
                    icontap: () {},
                    isicon: false,
                    passwordicon: Icons.visibility,
                    lablename: '',
                    isread: true,
                    textCapitalization: TextCapitalization.sentences,
                    onChangeVal: (value) {
                      workprovider.zipNameDataFUn = value.toString();
                    },
                  ),
                  SizedBox(
                    height: 2.1.h,
                  ),
                  JobCommonTextFeild(
                    initialValue: workprovider.city,
                    controller: citycontroller,
                    maxLines: 1,
                    minLines: 1,
                    hintText: "City",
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
                        return 'Please enter City';
                      }
                      return null;
                    },
                    isErrorText: false,
                    isErrorTextString: "Please enter City",
                    keyboardPopType: TextInputType.text,
                    icontap: () {},
                    isicon: false,
                    passwordicon: Icons.visibility,
                    lablename: '',
                    isread: true,
                    textCapitalization: TextCapitalization.sentences,
                    onChangeVal: (value) {
                      workprovider.cityFun = value.toString();
                    },
                  ),
                  SizedBox(
                    height: 2.1.h,
                  ),
                  JobCommonTextFeild(
                    initialValue: workprovider.fullAddressName,
                    controller: adressController,
                    maxLines: 7,
                    minLines: 5,
                    hintText: "Full address",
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
                        return 'Please enter Full address';
                      }
                      return null;
                    },
                    isErrorText: false,
                    isErrorTextString: "Please enter Full address",
                    keyboardPopType: TextInputType.text,
                    icontap: () {},
                    isicon: false,
                    passwordicon: Icons.visibility,
                    lablename: '',
                    isread: true,
                    textCapitalization: TextCapitalization.sentences,
                    onChangeVal: (value) {
                      workprovider.fullAddressNameData = value.toString();
                    },
                  ),
                  SizedBox(
                    height: 2.1.h,
                  ),
                  Center(
                    child: GlobalAnimateButton(
                      width: 80.1.w,
                      onPressed: (startloading, stoploading, btnsstate) async {
                        startloading();
                        if (workprovider.countryName.trim().isEmpty ||
                            workprovider.stateName.trim().isEmpty ||
                            workprovider.zipCodeName.trim().isEmpty ||
                            workprovider.fullAddressName.trim().isEmpty) {
                          showDialog(
                            context: context,
                            builder: (context) => AlertDialog(
                              title: GlobalText(
                                text: "InComplete Form",
                                fontSize: 9.sp,
                                color: ThemeConstants.primary,
                                fontWeight: FontWeight.w500,
                              ),
                              content: GlobalText(
                                text:
                                    "Please fill in all fields before saving.",
                                fontSize: 9.sp,
                                color: ThemeConstants.callcolor,
                                fontWeight: FontWeight.w400,
                              ),
                              actions: [
                                TextButton(
                                  onPressed: () => Navigator.of(context).pop(),
                                  child: GlobalText(
                                    text: "ok",
                                    color: ThemeConstants.primaryColorDark,
                                    fontSize: 9.sp,
                                    fontWeight: FontWeight.w600,
                                  ),
                                ),
                              ],
                            ),
                          );
                          return;
                        } else {
                          // Twl.navigateBack();

// get
                          context.read<LocationProvider>().countryNameData =
                              context
                                  .read<LocationProvider>()
                                  .countryName
                                  .toString();
                          context.read<LocationProvider>().stateNameData =
                              context
                                  .read<LocationProvider>()
                                  .stateName
                                  .toString();
                          context.read<LocationProvider>().zipNameDataFUn =
                              zipCodeController.text.toString();
                          context.read<LocationProvider>().cityFun =
                              citycontroller.text.toString();
                          context.read<LocationProvider>().fullAddressNameData =
                              adressController.text.toString();

// api

                          await context
                              .read<LocationProvider>()
                              .SaveLocation(context);

                          await context
                              .read<ProfileProvider>()
                              .ViewJobseekerProfile();
                          stoploading();
                        }
                      },
                      text: 'Save',
                    ),
                  ),
                ],
              );
            },
          ),
        ),
      ),
    );
  }
}
