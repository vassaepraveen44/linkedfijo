import 'package:dotted_border/dotted_border.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_starter_kit/components/buttons/global_button2.dart';
import 'package:flutter_starter_kit/constants/image_constants.dart';
import 'package:flutter_starter_kit/constants/theme_constants.dart';
import 'package:flutter_starter_kit/screens/JobPrefrencesScreen/Provider/work_experinece_provider.dart';
import 'package:flutter_starter_kit/screens/RestaurantFormScreen/Providers/mutiple_image_upload_provider.dart';
import 'package:get/get.dart';
import 'package:image_picker/image_picker.dart';
import 'package:provider/provider.dart';
import 'package:r_dotted_line_border/r_dotted_line_border.dart';
import 'package:sizer/sizer.dart';
import '../../components/text/text_widget.dart';
import '../../utils/helpers/twl.dart';
import '../WorkExperienceScreen/components/common_textform_feild.dart';
import 'Providers/image_provider.dart';
import 'Providers/restaurant_form_provider.dart';
import 'components/common_textfeild_restuarnt.dart';

class RestaurantFormScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    TextEditingController restaurantNameController = TextEditingController();
    TextEditingController locationAdressController = TextEditingController();
    TextEditingController floorAreaController = TextEditingController();
    TextEditingController seatingCapacityController = TextEditingController();
    TextEditingController numberOfFloorsController = TextEditingController();
    TextEditingController yearInOperationController = TextEditingController();
    TextEditingController currentlyMonthlyController = TextEditingController();
    TextEditingController businessController = TextEditingController();
    TextEditingController monthyOperatingCostController =
        TextEditingController();
    TextEditingController numberOfStaffController = TextEditingController();
    TextEditingController sellingPriceController = TextEditingController();
    TextEditingController contactNameController = TextEditingController();

    final imageProvider = Provider.of<MainImageProvider>(context);
    final resProvider = Provider.of<RestaurantFormProvider>(context);
    final imageFile = imageProvider.mainImage;

//mutiple images
    final mulProvider = Provider.of<MultiUploadProvider>(context);
    final mulimages = mulProvider.images;

    return Scaffold(
      backgroundColor: ThemeConstants.whiteBackgroundCLR,
      appBar: AppBar(
        surfaceTintColor: ThemeConstants.whiteBackgroundCLR,
        automaticallyImplyLeading: false,
        leading: InkWell(
          onTap: () {
            Twl.navigateBack();
          },
          child: Padding(
            padding: EdgeInsets.all(1.9.h),
            child: Image.asset(
              ImageConstants.backarrow,
              color: ThemeConstants.blackColor,
            ),
          ),
        ),
        backgroundColor: ThemeConstants.whiteBackgroundCLR,
        title: GlobalText(
          text: "Restuarants Form",
          fontSize: 10.sp,
          color: ThemeConstants.blackColor,
          fontWeight: FontWeight.w700,
        ),
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: 2.2.w, vertical: 2.1.h),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              imageProvider.mainImage == null
                  ? GestureDetector(
                      onTap: () => showImageSourceActionSheet(context),
                      child: Container(
                        width: double.infinity,
                        height: 20.0.h,
                        decoration: BoxDecoration(
                          border: RDottedLineBorder.all(
                              dottedSpace: 3,
                              width: 1,
                              color: ThemeConstants.greytext),
                          color: ThemeConstants.colorgreyshade100,
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: Center(
                            child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Icon(Icons.camera_alt,
                                size: 4.1.h, color: Colors.grey),
                            SizedBox(height: 8),
                            GlobalText(
                              text: "Add main photo",
                              fontSize: 10.sp,
                              fontWeight: FontWeight.w600,
                              color: ThemeConstants.blackColor,
                            ),
                            SizedBox(height: 1.4.h),
                            GlobalText(
                              text: "This will be your listing's min photo",
                              fontSize: 8.sp,
                              fontWeight: FontWeight.w500,
                              color: ThemeConstants.blackColor,
                            ),
                          ],
                        )),
                      ),
                    )
                  : Stack(
                      children: [
                        Container(
                          width: double.infinity,
                          height: 20.0.h,
                          decoration: BoxDecoration(
                            image: DecorationImage(
                                image: FileImage(imageProvider.mainImage!),
                                fit: BoxFit.cover),
                            border: RDottedLineBorder.all(
                                dottedSpace: 3,
                                width: 1,
                                color: ThemeConstants.greytext),
                            borderRadius: BorderRadius.circular(12),
                            color: Colors.grey.shade50,
                          ),
                        ),
                        // ClipRRect(
                        //   borderRadius: BorderRadius.circular(12),
                        //   child: Image.file(
                        //     imageProvider.mainImage!,
                        //     fit: BoxFit.contain,
                        //   ),
                        // ),
                        Positioned(
                          top: 8,
                          right: 8,
                          child: Column(
                            children: [
                              CircleAvatar(
                                backgroundColor: Colors.black54,
                                child: IconButton(
                                  icon: const Icon(Icons.delete,
                                      color: Colors.white),
                                  onPressed: imageProvider.deleteMainImage,
                                ),
                              ),
                              const SizedBox(height: 8),
                              CircleAvatar(
                                backgroundColor: Colors.black54,
                                child: IconButton(
                                  icon: const Icon(Icons.refresh,
                                      color: Colors.white),
                                  onPressed: imageProvider.resetMainImage,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
              SizedBox(
                height: 1.5.h,
              ),
              // basic information
              GlobalText(
                text: "Basic Information",
                color: ThemeConstants.blackColor,
                fontSize: 9.sp,
                fontWeight: FontWeight.w600,
              ),
              SizedBox(
                height: 1.2.h,
              ),
              ResCommonTextFeild(
                initialValue: resProvider.restaName,
                controller: restaurantNameController,
                maxLines: 1,
                minLines: 1,
                hintText: "Restaurant Name",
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
                    return 'Please enter Restaurant Name';
                  }
                  return null;
                },
                isErrorText: false,
                isErrorTextString: "Please enter Restaurant Name",
                keyboardPopType: TextInputType.text,
                icontap: () {},
                isicon: false,
                passwordicon: Icons.visibility,
                lablename: 'Restaurant Name',
                isread: true,
                textCapitalization: TextCapitalization.sentences,
                onChangeVal: (value) async {
                  resProvider.setRestuarntData = value.toString();
                },
              ),
              SizedBox(
                height: 2.1.h,
              ),
              ResCommonTextFeild(
                initialValue: resProvider.adressName,
                controller: locationAdressController,
                maxLines: 1,
                minLines: 1,
                hintText: "Location/Address",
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
                    return 'Please enter Location/Address';
                  }
                  return null;
                },
                isErrorText: false,
                isErrorTextString: "Please enter Location/Address",
                keyboardPopType: TextInputType.text,
                icontap: () {},
                isicon: false,
                passwordicon: Icons.visibility,
                lablename: 'Location/Address',
                isread: true,
                textCapitalization: TextCapitalization.sentences,
                onChangeVal: (value) async {
                  resProvider.setAdressData = value.toString();
                },
              ),
              SizedBox(
                height: 2.1.h,
              ),
              Row(
                children: [
                  Consumer(
                    builder: (BuildContext context, value, Widget? child) {
                      return Container(
                        padding: EdgeInsets.symmetric(horizontal: 8),
                        decoration: BoxDecoration(
                          color: Color(0xFFFEF9FD),
                          border: Border.all(color: Colors.grey.shade400),
                          borderRadius: BorderRadius.circular(8),
                        ),
                        child: DropdownButtonHideUnderline(
                          child: DropdownButton<String>(
                            value: resProvider.selectedCurrency,
                            items: resProvider.currencies.map((currency) {
                              return DropdownMenuItem<String>(
                                value: currency,
                                child: GlobalText(
                                  text: currency,
                                  fontSize: 9.sp,
                                  color: ThemeConstants.blackColor,
                                  fontWeight: FontWeight.w500,
                                ),
                              );
                            }).toList(),
                            onChanged: (value) {
                              if (value != null) {
                                resProvider.setCurrency(value);
                              }
                            },
                            icon: Icon(Icons.arrow_drop_down),
                          ),
                        ),
                      );
                    },
                  ),
                  SizedBox(
                    width: 2.1.w,
                  ),
                  Expanded(
                    child: ResCommonTextFeild(
                      initialValue: resProvider.sellPrice,
                      controller: sellingPriceController,
                      maxLines: 1,
                      minLines: 1,
                      hintText: "Selling price",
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
                          return 'Please enter Selling price';
                        }
                        return null;
                      },
                      isErrorText: false,
                      isErrorTextString: "Please enter Selling price",
                      keyboardPopType: TextInputType.text,
                      icontap: () {},
                      isicon: false,
                      passwordicon: Icons.visibility,
                      lablename: 'Selling price',
                      isread: true,
                      textCapitalization: TextCapitalization.sentences,
                      onChangeVal: (value) async {
                        resProvider.setSellingData = value.toString();
                      },
                    ),
                  ),
                ],
              ),
              SizedBox(
                height: 2.1.h,
              ),
              Consumer<RestaurantFormProvider>(
                builder: (BuildContext context, resProvider, Widget? child) {
                  return DropdownButtonFormField<String>(
                    value: resProvider.uselectedTypeRes.isNotEmpty
                        ? resProvider.uselectedTypeRes
                        : null,
                    items: resProvider.typeResturantList.map((res) {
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
                        resProvider.setTypeRes(value);
                      }
                    },
                    decoration: InputDecoration(
                      hintText: "Restaurant type",
                      labelText: "Restaurant type",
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
              SizedBox(
                height: 2.1.h,
              ),
              GlobalText(
                text: "Property Details",
                color: ThemeConstants.blackColor,
                fontSize: 9.sp,
                fontWeight: FontWeight.w600,
              ),
              SizedBox(
                height: 1.3.h,
              ),
              //property details
              Row(
                children: [
                  Expanded(
                    child: ResCommonTextFeild(
                      initialValue: resProvider.floorArea,
                      controller: floorAreaController,
                      maxLines: 1,
                      minLines: 1,
                      hintText: "Floor Area (sq ft)",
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
                          return 'Please enter Floor Area';
                        }
                        return null;
                      },
                      isErrorText: false,
                      isErrorTextString: "Please enter Floor Area",
                      keyboardPopType: TextInputType.text,
                      icontap: () {},
                      isicon: false,
                      passwordicon: Icons.visibility,
                      lablename: 'Floor Area (sq ft)',
                      isread: true,
                      textCapitalization: TextCapitalization.sentences,
                      onChangeVal: (value) async {
                        resProvider.setFloorAreaData = value.toString();
                      },
                    ),
                  ),
                  SizedBox(
                    width: 4.3.w,
                  ),
                  Expanded(
                    child: ResCommonTextFeild(
                      initialValue: resProvider.seatingCapacity,
                      controller: seatingCapacityController,
                      maxLines: 1,
                      minLines: 1,
                      hintText: "Seating capacity",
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
                          return 'Please enter Seating capacity';
                        }
                        return null;
                      },
                      isErrorText: false,
                      isErrorTextString: "Please enter Seating capacity",
                      keyboardPopType: TextInputType.text,
                      icontap: () {},
                      isicon: false,
                      passwordicon: Icons.visibility,
                      lablename: 'Seating capacity',
                      isread: true,
                      textCapitalization: TextCapitalization.sentences,
                      onChangeVal: (value) async {
                        resProvider.setSeatingCapacityData = value.toString();
                      },
                    ),
                  ),
                ],
              ),
              SizedBox(
                height: 2.1.h,
              ),
              Row(
                children: [
                  Expanded(
                    child: ResCommonTextFeild(
                      initialValue: "",
                      controller: numberOfFloorsController,
                      maxLines: 1,
                      minLines: 1,
                      hintText: "Number of floors",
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
                          return 'Please enter Floor Area';
                        }
                        return null;
                      },
                      isErrorText: false,
                      isErrorTextString: "Please enter Floor Area",
                      keyboardPopType: TextInputType.text,
                      icontap: () {},
                      isicon: false,
                      passwordicon: Icons.visibility,
                      lablename: 'Number of floors',
                      isread: true,
                      textCapitalization: TextCapitalization.sentences,
                      onChangeVal: (value) async {
                        resProvider.setNumberOfData = value.toString();
                      },
                    ),
                  ),
                  SizedBox(
                    width: 4.3.w,
                  ),
                  Expanded(
                    child: ResCommonTextFeild(
                      initialValue: resProvider.yearInOperation,
                      controller: yearInOperationController,
                      maxLines: 1,
                      minLines: 1,
                      hintText: "Year in operation",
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
                          return 'Please enter Year in operation';
                        }
                        return null;
                      },
                      isErrorText: false,
                      isErrorTextString: "Please enter Year in operation",
                      keyboardPopType: TextInputType.text,
                      icontap: () {},
                      isicon: false,
                      passwordicon: Icons.visibility,
                      lablename: 'Year in operation',
                      isread: true,
                      textCapitalization: TextCapitalization.sentences,
                      onChangeVal: (value) async {
                        resProvider.setYearOFData = value.toString();
                      },
                    ),
                  ),
                ],
              ),

              SizedBox(
                height: 2.1.h,
              ),
              GlobalText(
                text: "Bussiness information",
                color: ThemeConstants.blackColor,
                fontSize: 9.sp,
                fontWeight: FontWeight.w600,
              ),
              SizedBox(
                height: 1.3.h,
              ),
              ResCommonTextFeild(
                initialValue: resProvider.currentMonthlyRevenue,
                controller: currentlyMonthlyController,
                maxLines: 1,
                minLines: 1,
                hintText: "Current monthly revenue",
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
                    return 'Please enter Current monthly revenue';
                  }
                  return null;
                },
                isErrorText: false,
                isErrorTextString: "Please enter Current monthly revenue",
                keyboardPopType: TextInputType.text,
                icontap: () {},
                isicon: false,
                passwordicon: Icons.visibility,
                lablename: 'Current monthly revenue',
                isread: true,
                textCapitalization: TextCapitalization.sentences,
                onChangeVal: (value) async {
                  resProvider.setCurrentMonData = value.toString();
                },
              ),
              SizedBox(
                height: 2.1.w,
              ),
              ResCommonTextFeild(
                initialValue: resProvider.currentMonthlyOperate,
                controller: monthyOperatingCostController,
                maxLines: 1,
                minLines: 1,
                hintText: "Monthly Operating costs",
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
                    return 'Please enter Monthly Operating costs';
                  }
                  return null;
                },
                isErrorText: false,
                isErrorTextString: "Please enter Monthly Operating costs",
                keyboardPopType: TextInputType.text,
                icontap: () {},
                isicon: false,
                passwordicon: Icons.visibility,
                lablename: 'Monthly Operating costs',
                isread: true,
                textCapitalization: TextCapitalization.sentences,
                onChangeVal: (value) async {
                  resProvider.setCurrentMonOpearteData = value.toString();
                },
              ),
              SizedBox(
                height: 2.1.w,
              ),
              ResCommonTextFeild(
                initialValue: resProvider.numberOfStaff,
                controller: numberOfStaffController,
                maxLines: 1,
                minLines: 1,
                hintText: "Number of Staff(Optional)",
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
                    return 'Please enter Number of Staff';
                  }
                  return null;
                },
                isErrorText: false,
                isErrorTextString: "Please enter Number of Staff",
                keyboardPopType: TextInputType.text,
                icontap: () {},
                isicon: false,
                passwordicon: Icons.visibility,
                lablename: 'Number of Staff(Optional)',
                isread: true,
                textCapitalization: TextCapitalization.sentences,
                onChangeVal: (value) async {
                  resProvider.setNumberOfStaffData = value.toString();
                },
              ),
              SizedBox(
                height: 2.1.h,
              ),
              ResCommonTextFeild(
                initialValue: resProvider.businessDescription,
                controller: businessController,
                maxLines: 7,
                minLines: 5,
                hintText: "Bussiness Description",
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
                    return 'Please enter Bussiness Description';
                  }
                  return null;
                },
                isErrorText: false,
                isErrorTextString: "Please enter Bussiness Description",
                keyboardPopType: TextInputType.text,
                icontap: () {},
                isicon: false,
                passwordicon: Icons.visibility,
                lablename: 'Bussiness Description',
                isread: true,
                textCapitalization: TextCapitalization.sentences,
                onChangeVal: (value) async {
                  resProvider.setBusinessDescription = value.toString();
                },
              ),
              SizedBox(
                height: 2.1.h,
              ),
              Consumer<RestaurantFormProvider>(
                builder: (context, provider, child) {
                  return GridView.builder(
                    physics: NeverScrollableScrollPhysics(),
                    shrinkWrap: true,
                    itemCount: provider.amenities.length,
                    padding: EdgeInsets.all(8),
                    gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                      crossAxisCount: 2,
                      mainAxisExtent: 60,
                      crossAxisSpacing: 12,
                      mainAxisSpacing: 12,
                    ),
                    itemBuilder: (context, index) {
                      final amenity = provider.amenities[index];
                      final isSelected = provider.isSelected(amenity);

                      return GestureDetector(
                        onTap: () => provider.toggleAmenity(amenity),
                        child: Container(
                          padding: EdgeInsets.symmetric(horizontal: 1.2.w),
                          decoration: BoxDecoration(
                            color: ThemeConstants.whiteBackgroundCLR,
                            // border: Border.all(
                            //   color: isSelected
                            //       ? ThemeConstants.primary
                            //       : ThemeConstants.greytext,
                            //   width: 0.2.w,
                            // ),
                            borderRadius: BorderRadius.circular(10),
                            boxShadow: [ThemeConstants.customBoxShadow],
                          ),
                          child: Row(
                            children: [
                              // Checkbox(

                              //   checkColor: ThemeConstants.whiteBackgroundCLR,
                              //   value: isSelected,
                              //   onChanged: (_) =>
                              //       provider.toggleAmenity(amenity),
                              // ),
                              Theme(
                                data: Theme.of(context).copyWith(
                                  checkboxTheme: CheckboxThemeData(
                                    shape: RoundedRectangleBorder(
                                      borderRadius: BorderRadius.circular(
                                          4), // ✅ Rounded border
                                    ),
                                    side: BorderSide(
                                        color: isSelected
                                            ? Colors.white
                                            : Colors.grey,
                                        width: 1.5), // ✅ Grey border

                                    fillColor: MaterialStateProperty
                                        .resolveWith<Color>((states) {
                                      if (states
                                          .contains(MaterialState.selected)) {
                                        return ThemeConstants
                                            .primary; // ✅ Background color when checked
                                      }
                                      return Colors
                                          .white; // ✅ Background color when unchecked
                                    }),
                                    checkColor: MaterialStateProperty.all(
                                      ThemeConstants
                                          .whiteBackgroundCLR, // ✅ Tick color
                                    ),
                                  ),
                                ),
                                child: Checkbox(
                                  value: isSelected,
                                  onChanged: (_) =>
                                      provider.toggleAmenity(amenity),
                                ),
                              ),
                              Expanded(
                                  child: GlobalText(
                                text: amenity,
                                fontSize: 9.sp,
                                color: ThemeConstants.blackColor,
                                fontWeight: FontWeight.w500,
                              )),
                            ],
                          ),
                        ),
                      );
                    },
                  );
                },
              ),
//contact details
              SizedBox(
                height: 2.1.h,
              ),
              GlobalText(
                text: "Contact Details",
                color: ThemeConstants.blackColor,
                fontSize: 9.sp,
                fontWeight: FontWeight.w600,
              ),
              SizedBox(
                height: 1.3.h,
              ),
              ResCommonTextFeild(
                initialValue: resProvider.contactName,
                controller: contactNameController,
                maxLines: 1,
                minLines: 1,
                hintText: "Contact Name",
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
                    return 'Please enter Contact Name';
                  }
                  return null;
                },
                isErrorText: false,
                isErrorTextString: "Please enter Contact Name",
                keyboardPopType: TextInputType.text,
                icontap: () {},
                isicon: false,
                passwordicon: Icons.visibility,
                lablename: 'Contact Name',
                isread: true,
                textCapitalization: TextCapitalization.sentences,
                onChangeVal: (value) async {
                  resProvider.setContactDetailsFun = value.toString();
                },
              ),
              SizedBox(
                height: 2.1.h,
              ),
              Consumer<RestaurantFormProvider>(
                builder: (BuildContext context, resProvider, Widget? child) {
                  return DropdownButtonFormField<String>(
                    value: resProvider.preferCallTypes.isNotEmpty
                        ? resProvider.preferCallTypes
                        : null,
                    items: resProvider.preferredContactMethods.map((res) {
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
                        resProvider.setpreferRes(value);
                      }
                    },
                    decoration: InputDecoration(
                      hintText: "Preferred contact method",
                      labelText: "Preferred contact method",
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

              // //adding photos
              SizedBox(
                height: 2.1.h,
              ),
              GlobalText(
                text: "Additional Photos",
                color: ThemeConstants.blackColor,
                fontSize: 9.sp,
                fontWeight: FontWeight.w600,
              ),
              SizedBox(
                height: 1.3.h,
              ),
              GlobalText(
                text: "Add up to 10 photos",
                color: ThemeConstants.greytext,
                fontSize: 9.sp,
                fontWeight: FontWeight.w500,
              ),
              SizedBox(
                height: 2.1.h,
              ),
              GridView.builder(
                shrinkWrap: true,
                itemCount: 10,
                physics: NeverScrollableScrollPhysics(),
                gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 3,
                  crossAxisSpacing: 15,
                  mainAxisSpacing: 10,
                  childAspectRatio: 1,
                ),
                itemBuilder: (context, index) {
                  if (index < mulimages.length) {
                    return Stack(
                      children: [
                        Container(
                          decoration: BoxDecoration(
                            border: Border.all(
                              color: index == 0
                                  ? ThemeConstants.primary
                                  : Colors.transparent,
                              width: 2,
                            ),
                            borderRadius: BorderRadius.circular(8),
                          ),
                          child: ClipRRect(
                            borderRadius: BorderRadius.circular(8),
                            child: Image.file(
                              mulimages[index],
                              width: double.infinity,
                              height: double.infinity,
                              fit: BoxFit.cover,
                            ),
                          ),
                        ),
                        Positioned(
                          top: 4,
                          right: 4,
                          child: GestureDetector(
                              onTap: () => mulProvider.removeImage(index),
                              child: Image.asset(
                                ImageConstants.circleDelete,
                                height: 5.1.h,
                              )),
                        ),
                      ],
                    );
                  } else {
                    return GestureDetector(
                      onTap: mulProvider.pickImages,
                      child: DottedBorder(
                        borderType: BorderType.RRect,
                        radius: Radius.circular(8),
                        dashPattern: [6, 3],
                        color: ThemeConstants.greytext,
                        child: Center(
                          child: Icon(Icons.add, color: Colors.grey),
                        ),
                      ),
                    );
                  }
                },
              ),
              SizedBox(
                height: 2.1.h,
              ),
              GlobalNormalButton(
                  height: 7.1.h,
                  width: Get.width,
                  text: "List Restaurant",
                  onPressed: () {})
            ],
          ),
        ),
      ),
    );
  }

  void showImageSourceActionSheet(BuildContext context) {
    // final imageProvider =
    //     Provider.of<ImageProviderModel>(context, listen: false);
    final imageProvider = context.read<MainImageProvider>();

    showModalBottomSheet(
      context: context,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(16)),
      ),
      builder: (_) {
        return Padding(
          padding: const EdgeInsets.all(16.0),
          child: Wrap(
            children: [
              ListTile(
                leading: const Icon(
                  Icons.photo_library,
                  color: ThemeConstants.primary,
                ),
                title: GlobalText(
                  text: "Gallery",
                  fontSize: 9.sp,
                  color: ThemeConstants.primary,
                  fontWeight: FontWeight.w600,
                ),
                onTap: () {
                  Navigator.pop(context);
                  imageProvider.pickMainImage(ImageSource.gallery);
                },
              ),
              ListTile(
                leading: const Icon(
                  Icons.camera_alt,
                  color: ThemeConstants.primary,
                ),
                title: GlobalText(
                  text: "Camera",
                  fontSize: 9.sp,
                  color: ThemeConstants.primary,
                  fontWeight: FontWeight.w600,
                ),
                onTap: () {
                  Navigator.pop(context);
                  imageProvider.pickMainImage(ImageSource.camera);
                },
              ),
            ],
          ),
        );
      },
    );
  }
}
