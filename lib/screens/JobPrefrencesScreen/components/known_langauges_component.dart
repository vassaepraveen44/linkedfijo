import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_starter_kit/components/buttons/global_button.dart';
import 'package:provider/provider.dart';
import 'package:sizer/sizer.dart';

import '../../../components/buttons/custom_check_box.dart';
import '../../../components/buttons/global_button2.dart';
import '../../../components/text/text_widget.dart';
import '../../../constants/theme_constants.dart';
import '../../../providers/profile_provider.dart';
import '../../../utils/helpers/twl.dart';
import '../../WorkExperienceScreen/components/common_textform_feild.dart';
import '../KnownLangauges_Provider/known_langauges_provider.dart';
import '../Provider/work_experinece_provider.dart';

class KnownLangaugesComponent extends StatefulWidget {
  const KnownLangaugesComponent({super.key});

  @override
  State<KnownLangaugesComponent> createState() =>
      _KnownLangaugesComponentState();
}

class _KnownLangaugesComponentState extends State<KnownLangaugesComponent> {
  TextEditingController languageKnownController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    final knownProvider = Provider.of<KnownLangaugesProvider>(context);
    final provider = context.read<WorkExperineceProvider>();
    return Scaffold(
      resizeToAvoidBottomInset: true,
      backgroundColor: ThemeConstants.whiteBackgroundCLR,
      appBar: AppBar(
        backgroundColor: ThemeConstants.whiteBackgroundCLR,
        surfaceTintColor: ThemeConstants.whiteBackgroundCLR,
        automaticallyImplyLeading: true,
        title: GlobalText(
          text: 'Known Languages',
          fontSize: 14.sp,
          fontWeight: FontWeight.bold,
        ),
      ),
      body: Padding(
        padding: EdgeInsets.symmetric(horizontal: 2.5.w, vertical: 4.1.h),
        child: Column(
          children: [
            JobCommonTextFeild(
              initialValue: knownProvider.getlanguageName,
              controller: languageKnownController,
              maxLines: 1,
              minLines: 1,
              hintText: "Langauage Name",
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
                  return 'Please enter Langauage Name';
                }
                return null;
              },
              isErrorText: false,
              isErrorTextString: "Please enter Langauage Name",
              keyboardPopType: TextInputType.text,
              icontap: () {},
              isicon: false,
              passwordicon: Icons.visibility,
              lablename: '',
              isread: true,
              textCapitalization: TextCapitalization.sentences,
              onChangeVal: (value) {
                knownProvider.languageFun = value.toString();
              },
            ),
            SizedBox(
              height: 2.1.h,
            ),
            Row(
              // mainAxisSize: MainAxisSize.min,
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                CustomCheckTile(
                  label: 'Can Read',
                  value: knownProvider.canRead,
                  onChanged: (val) {
                    if (val != null) knownProvider.toggleCanRead(val);
                  },
                ),
                CustomCheckTile(
                  label: 'Can Write',
                  value: knownProvider.canWrite,
                  onChanged: (val) {
                    if (val != null) knownProvider.toggleCanWrite(val);
                  },
                ),
                CustomCheckTile(
                  label: 'Can Speak',
                  value: knownProvider.canSpeak,
                  onChanged: (val) {
                    if (val != null) knownProvider.toggleCanSpeak(val);
                  },
                ),
              ],
            ),
            SizedBox(
              height: 2.1.h,
            ),
            Center(
              child: GlobalAnimateButton(
                width: 80.1.w,
                onPressed: (startloading, stoploading, btnstate) async {
                  startloading();
                  if (languageKnownController.text.trim().isEmpty ||
                      knownProvider.canRead.toString().isEmpty ||
                      knownProvider.canSpeak.toString().isEmpty ||
                      knownProvider.canWrite.toString().isEmpty) {
                    // Show Dialog if any field is empty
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
                          text: "Please fill in all fields before saving.",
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
                    // All fields are filled
                    // Twl.navigateBack();
                    await context
                        .read<KnownLangaugesProvider>()
                        .SaveLanguages(context);
                    await context
                        .read<ProfileProvider>()
                        .ViewJobseekerProfile();
                    stoploading();
                  }
                  // if (educationKey.currentState!.validate()) {
                  //   Twl.navigateBack();
                  // }
                },
                text: 'Save',
              ),
            ),
          ],
        ),
      ),
    );
  }
}
