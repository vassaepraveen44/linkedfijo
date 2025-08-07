import 'package:flutter/material.dart';
import 'package:gradient_borders/gradient_borders.dart';
import 'package:provider/provider.dart';
import 'package:sizer/sizer.dart';

import '../../../components/loaders/shimmer_loading.dart';
import '../../../components/text/text_widget.dart';
import '../../../constants/theme_constants.dart';
import '../../../providers/profile_provider.dart';
import '../../../providers/register_quick_service_provider.dart';

class PersonalInformationScreenBody extends StatefulWidget {
  @override
  State<PersonalInformationScreenBody> createState() =>
      _PersonalInformationScreenBodyState();
}

class _PersonalInformationScreenBodyState
    extends State<PersonalInformationScreenBody> {
  @override
  initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) async {
      final profileProvider = context.read<ProfileProvider>();
      await profileProvider.MyProfile();

      setState(() {
        _nameController.text = profileProvider.fullName;
        _ageController.text =
            calculateAge(profileProvider.dateOfBirth).toString();
        // locationcontroller.text = profileProvider.location;
        genderController.text =
            profileProvider.gender; // Set the initial gender
        context.read<ProfileProvider>().setGenderFun =
            profileProvider.gender; // Update provider state
      });
    });
  }

  int calculateAge(String dobString) {
    final dob = DateTime.parse(dobString);
    final today = DateTime.now();
    int age = today.year - dob.year;
    if (today.month < dob.month ||
        (today.month == dob.month && today.day < dob.day)) {
      age--;
    }
    return age;
  }

  final TextEditingController _nameController = TextEditingController();
  final TextEditingController _ageController = TextEditingController();
  final TextEditingController genderController = TextEditingController();
  @override
  Widget build(BuildContext context) {
    final profileProvider = context.read<ProfileProvider>();
    final registerProvider = Provider.of<RegisterQuickServiceProvider>(context);
    return SingleChildScrollView(
      child: Padding(
        padding: EdgeInsets.symmetric(horizontal: 2.5.w, vertical: 3.4.h),
        child: Column(
          children: [
            // Name and Age
            profileProvider.isLoading
                ? ShimmerLoading(height: 2.1.h)
                : Row(
                    children: [
                      // Name field
                      Expanded(
                        flex: 3,
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            GlobalText(
                              text: 'Name',
                              fontSize: 10.sp,
                              fontWeight: FontWeight.w500,
                            ),
                            SizedBox(height: 0.5.h),
                            _buildTextField(
                              readOnlytype: true,
                              controller: _nameController,
                              hintText: 'Enter Name',
                            ),
                          ],
                        ),
                      ),
                      SizedBox(width: 3.w),
                      // Age field
                      Expanded(
                        flex: 2,
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            GlobalText(
                              text: 'Age',
                              fontSize: 10.sp,
                              fontWeight: FontWeight.w500,
                            ),
                            SizedBox(height: 0.5.h),
                            _buildTextField(
                              readOnlytype: true,
                              controller: _ageController,
                              hintText: 'Age',
                              keyboardType: TextInputType.number,
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
            SizedBox(height: 2.h),
            Row(
              children: [
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      GlobalText(
                        text: 'Gender',
                        fontSize: 10.sp,
                        fontWeight: FontWeight.w500,
                      ),
                      SizedBox(
                        height: 2.1.h,
                      ),
                      _buildTextField(
                        readOnlytype: true,
                        controller: genderController,
                        hintText: 'Gender',
                        keyboardType: TextInputType.number,
                      ),
                    ],
                  ),
                ),
                Expanded(child: Container())
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildTextField({
    required TextEditingController controller,
    required String hintText,
    TextInputType keyboardType = TextInputType.text,
    Function(String)? onChanged,
    bool? readOnlytype,
    String? initialValue,
  }) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(8),
        border: Border.all(color: Colors.grey.shade200),
      ),
      child: TextFormField(
        readOnly: readOnlytype ?? false,
        controller: controller,
        keyboardType: keyboardType,
        onChanged: onChanged,
        decoration: InputDecoration(
          hintText: hintText,
          hintStyle: TextStyle(
            color: Colors.grey.shade400,
            fontSize: 10.sp,
          ),
          contentPadding:
              EdgeInsets.symmetric(horizontal: 3.w, vertical: 1.5.h),
          border: InputBorder.none,
        ),
      ),
    );
  }
}
