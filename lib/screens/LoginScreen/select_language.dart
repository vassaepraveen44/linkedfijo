import 'package:flutter/material.dart';
import 'package:flutter_starter_kit/providers/apiProvider.dart';
import 'package:flutter_starter_kit/services/translation_service.dart';
import 'package:get/get.dart';
import 'package:provider/provider.dart';
import 'package:sizer/sizer.dart';
import '../../components/buttons/global_button.dart';
import '../../components/text/text_widget.dart';
import '../../constants/theme_constants.dart';

class LanguageSelectionScreen extends StatefulWidget {
  const LanguageSelectionScreen({Key? key}) : super(key: key);

  @override
  State<LanguageSelectionScreen> createState() =>
      _LanguageSelectionScreenState();
}

class _LanguageSelectionScreenState extends State<LanguageSelectionScreen> {
  // Update initial selected language to use translation
  String selectedLanguage = 'english'.tr;

  final List<String> languages = [
    'english',
    'telugu',
    'hindi',
  ];

  bool isDropdownOpen = false;

  /// Mapping display names to locale codes
  final Map<String, String> _languageCodes = {
    'english': TranslationService.ENGLISH,
    'telugu': TranslationService.TELUGU,
    'hindi': TranslationService.HINDI,
  };

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: 8.w),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              SizedBox(height: 8.h),
              Center(
                child: GlobalText(
                  text: 'select_language'.tr,
                  fontSize: 13.sp,
                  fontWeight: FontWeight.w600,
                ),
              ),
              SizedBox(height: 3.h),
              GestureDetector(
                onTap: () {
                  setState(() {
                    isDropdownOpen = !isDropdownOpen;
                  });
                },
                child: Container(
                  width: 90.w,
                  height: 6.h,
                  padding: EdgeInsets.symmetric(horizontal: 4.w),
                  decoration: BoxDecoration(
                    border: Border.all(color: Colors.grey[300]!),
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      GlobalText(
                        fontWeight: FontWeight.w500,
                        text: selectedLanguage,
                        fontSize: 11.sp,
                      ),
                      Icon(
                        isDropdownOpen
                            ? Icons.keyboard_arrow_up
                            : Icons.keyboard_arrow_down,
                        color: Colors.grey[700],
                      ),
                    ],
                  ),
                ),
              ),
              if (isDropdownOpen)
                Align(
                  alignment: Alignment.centerRight,
                  child: Container(
                    width: 60.w,
                    margin: EdgeInsets.only(top: 1.h),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(8),
                      border: Border.all(color: Colors.grey[300]!),
                    ),
                    child: Column(
                      children: languages.map((language) {
                        final isSelected = selectedLanguage == language.tr;
                        return InkWell(
                          onTap: () async {
                            final code = _languageCodes[language] ??
                                TranslationService.ENGLISH;
                            await TranslationService.changeLocale(code);
                            setState(() {
                              selectedLanguage = language.tr;
                              isDropdownOpen = false;
                            });
                          },
                          child: Padding(
                            padding: EdgeInsets.symmetric(
                                horizontal: 4.w, vertical: 0.6.h),
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                GlobalText(
                                  fontSize: 11.sp,
                                  text: language.tr,
                                ),
                                Container(
                                  height: 16,
                                  width: 16,
                                  decoration: BoxDecoration(
                                    shape: BoxShape.circle,
                                    border: Border.all(
                                      color: isSelected
                                          ? ThemeConstants.primary
                                          : Colors.grey,
                                      width: 2,
                                    ),
                                  ),
                                  child: isSelected
                                      ? Center(
                                          child: Container(
                                            height: 8,
                                            width: 8,
                                            decoration: const BoxDecoration(
                                              shape: BoxShape.circle,
                                              color: Colors.deepPurpleAccent,
                                            ),
                                          ),
                                        )
                                      : null,
                                ),
                              ],
                            ),
                          ),
                        );
                      }).toList(),
                    ),
                  ),
                ),
              const Spacer(),
              GlobalAnimateButton(
                text: 'next'.tr,
                width: 100.w,
                height: 6.h,
                fontSize: 12.sp,
                onPressed: (startLoading, stopLoading, btnState) async {
                  startLoading();
                  await context.read<apiProvider>().check(context);
                  stopLoading();
                },
              ),
              SizedBox(height: 10.h),
            ],
          ),
        ),
      ),
    );
  }
}
