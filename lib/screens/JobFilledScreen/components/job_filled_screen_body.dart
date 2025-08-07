import 'package:flutter/material.dart';
import 'package:flutter_starter_kit/components/text/custom_app_bar.dart';
import 'package:flutter_starter_kit/components/text/text_widget.dart';
import 'package:flutter_starter_kit/constants/image_constants.dart';
import 'package:flutter_starter_kit/constants/theme_constants.dart';
import 'package:flutter_starter_kit/providers/profile_provider.dart';
import 'package:flutter_starter_kit/screens/DomesticJobCategoriesScreen/components/domestic_shimmer.dart';
import 'package:flutter_starter_kit/screens/EditProfileScreen/edit_profile_screen.dart';
import 'package:flutter_starter_kit/screens/JobFilledScreen/Providers/resume_document_upload_provider.dart';
import 'package:flutter_starter_kit/screens/JobFilledScreen/components/job_preferences_card.dart';
import 'package:flutter_starter_kit/screens/JobFilledScreen/components/location_add_screen.dart';
import 'package:flutter_starter_kit/screens/JobFilledScreen/components/resume_card.dart';
import 'package:flutter_starter_kit/screens/JobPrefrencesScreen/components/certificate_add_component.dart';
import 'package:flutter_starter_kit/screens/JobPrefrencesScreen/components/prefrence_profile_card.dart';
import 'package:flutter_starter_kit/screens/WorkExperienceScreen/work_experience_screen.dart';
import 'package:get/get.dart';
import 'package:provider/provider.dart';
import 'package:sizer/sizer.dart';
import '../../../components/buttons/global_button.dart';
import '../../../utils/helpers/twl.dart';
import '../../JobPrefrencesScreen/KnownLangauges_Provider/known_langauges_provider.dart';
import '../../JobPrefrencesScreen/Provider/location_provider.dart';
import '../../JobPrefrencesScreen/components/education_component.dart';
import '../../JobPrefrencesScreen/components/known_langauges_component.dart';
import '../../JobPrefrencesScreen/components/location_component.dart';
import '../../JobPrefrencesScreen/components/prefrence_option_card.dart';
import '../../JobPrefrencesScreen/components/skills_component.dart';
import '../../JobPrefrencesScreen/skill_provider/skill_provider.dart';
import 'langauge_know_show_card.dart';
import 'location_Edit_screen.dart';
import 'skills_add_screen.dart';
import 'work_experience_card.dart';
import 'education_card.dart';
import 'skills_card.dart';
import 'certification_card.dart';
import 'location_card.dart';

class JobFilledScreenBody extends StatefulWidget {
  const JobFilledScreenBody({super.key});

  @override
  State<JobFilledScreenBody> createState() => _JobFilledScreenBodyState();
}

class _JobFilledScreenBodyState extends State<JobFilledScreenBody> {
  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) async {
      await context.read<ProfileProvider>().ViewJobseekerProfile();
      await context.read<LocationProvider>().GetLocation(context);
    });
  }

  @override
  Widget build(BuildContext context) {
    final skillprovider = Provider.of<SkillProvider>(context);
    final localProvider = Provider.of<LocationProvider>(context);

    return RefreshIndicator(
      onRefresh: () async {
        await context.read<ProfileProvider>().ViewJobseekerProfile();
        await context.read<LocationProvider>().GetLocation(context);
        setState(() {});
      },
      child: SingleChildScrollView(
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: 1.w),
          child: Column(
            children: [
              SizedBox(height: 2.h),
              Padding(
                padding: const EdgeInsets.all(8.0),
                child: Column(
                  children: [
                    Consumer<ProfileProvider>(
                      builder: (BuildContext context, ProfileProvider value,
                          Widget? child) {
                        if (value.getjobseekerProfileList == null ||
                            value.getjobseekerProfileList.isEmpty) {
                          return Column(
                            children: [
                              GlobalText(
                                text: "Job seeker not found",
                                color: ThemeConstants.blackColor,
                                fontSize: 10.sp,
                                fontWeight: FontWeight.w500,
                              )
                            ],
                          );
                        }

                        return (value.isLoading)
                            ? ShimmerJobCard(
                                height: 10.h,
                              )
                            : PrefrenceProfileCard(
                                imageUrl: value
                                    .getjobseekerProfileList['job_Seeker_pic'],
                                namePerson:
                                    value.getjobseekerProfileList['name'] ??
                                        ''.tr,
                                locationName:
                                    value.getjobseekerProfileList['address'] ??
                                        "".tr,
                                phoneNumber: '9705001801',
                                dateOfBirth:
                                    value.getjobseekerProfileList['dob'] ?? "",
                                updateEmailTap: () {
                                  Twl.navigateToScreenAnimated(
                                      EditProfileScreen(),
                                      context: context);
                                },
                                editTap: () {
                                  Twl.navigateToScreenAnimated(
                                      EditProfileScreen(),
                                      context: context);
                                },
                              );
                      },
                    ),
                    SizedBox(height: 2.h),
                    WorkExperienceCard(
                      onAddTap: () {
                        Twl.navigateToScreenAnimated(
                            const WorkExperienceScreen(),
                            context: context);
                      },
                    ),
                    SizedBox(height: 2.h),
                    EducationCard(
                      onAddTap: () {
                        Twl.navigateToScreenAnimated(const EducationComponent(),
                            context: context);
                      },
                    ),
                    SizedBox(height: 2.h),
                    Consumer<ProfileProvider>(
                      builder: (BuildContext context, ProfileProvider value,
                          Widget? child) {
                        if (value.isLoading) {
                          return ShimmerJobCard(
                            height: 2.5.h,
                          );
                        }
                        if (value.getskillsProfieList != null &&
                            value.getskillsProfieList!.isNotEmpty) {
                          return SizedBox.shrink();
                        }

                        return PrefrenceOptionCard(
                          prefrenceText: 'Skills'.tr,
                          addtap: () {
                            context
                                .read<SkillProvider>()
                                .GetSkillsByFindJobCategory();
                            // skillprovider.setSkillReq();
                            Twl.navigateToScreenAnimated(
                                const SkillsAddScreen(),
                                context: context);
                          },
                          isupload: false,
                        );
                      },
                    ),
                    SizedBox(height: 2.h),
                    const SkillsCard(),
                    SizedBox(height: 2.h),
                    CertificationCard(
                      onAddTap: () {
                        // Handle add certification tap
                        Twl.navigateToScreenAnimated(
                            const AddCertificateComponent(),
                            context: context);
                      },
                    ),
                    SizedBox(height: 2.h),
                    Consumer<ProfileProvider>(
                      builder: (BuildContext context, ProfileProvider value,
                          Widget? child) {
                        if ((value
                                    .getjobseekerProfileList['address'] !=
                                null) &&
                            (value
                                    .getjobseekerProfileList['country'] !=
                                null) &&
                            ((value.getjobseekerProfileList['state'] !=
                                null)) &&
                            value.getjobseekerProfileList!.isNotEmpty) {
                          return SizedBox.shrink();
                        }
                        return PrefrenceOptionCard(
                          prefrenceText: 'Location'.tr,
                          addtap: () {
                            // context.read<LocationProvider>().countryNameData = "";
                            // context.read<LocationProvider>().stateNameData = "";
                            // context.read<LocationProvider>().zipNameDataFUn = "";
                            // context.read<LocationProvider>().cityFun = "";
                            // context.read<LocationProvider>().fullAddressNameData = "";

                            // localProvider.setLocater();
                            Twl.navigateToScreenAnimated(
                              LocationAddScreen(),
                              context: context,
                            );
                          },
                          isupload: false,
                        );
                      },
                    ),
                    SizedBox(
                      height: 2.1.h,
                    ),
                    Consumer<LocationProvider>(
                      builder:
                          (BuildContext context, localProvider, Widget? child) {
                        if (localProvider.getisloading) {
                          return ShimmerJobCard(
                            height: 10.h,
                          );
                        }

                        if (localProvider.getlocationList == null ||
                            localProvider.getlocationList.isEmpty) {
                          return Column(
                            children: [
                              GlobalText(
                                text: "No Location Found",
                                color: Colors.black,
                                fontWeight: FontWeight.w600,
                                fontSize: 10.sp,
                              ),
                            ],
                          );
                        }

                        return LocationCard(
                          landmark:
                              localProvider.getlocationList['address'] ?? "",
                          city: localProvider.getlocationList['city'] ?? "",
                          state: localProvider.getlocationList['state'] ?? '',
                          pincode:
                              localProvider.getlocationList['pin_code'] ?? '',
                          country:
                              localProvider.getlocationList['country'] ?? '',
                          onEditTap: () {
                            // Handle edit location tap
                            Twl.navigateToScreenAnimated(
                              LocationEditScreen(),
                              context: context,
                            );
                          },
                        );
                      },
                    ),
                    SizedBox(
                      height: 2.1.h,
                    ),
                    const LangaugeKnowShowCard(),
                    SizedBox(
                      height: 2.1.h,
                    ),
                    Consumer<ResumeDocumentUploadProvider>(
                      builder: (BuildContext context, value, Widget? child) {
                        return Column(
                          children: [
                            ResumeCard(),
                            SizedBox(
                              height: 1.h,
                            ),
                            if (value.resumeDocFile !=
                                null) // Only show Save button if resume selected
                              Center(
                                child: GlobalAnimateButton(
                                  width: 100.1.w,
                                  onPressed: (startLoading, stopLoading,
                                      btnstate) async {
                                    startLoading();
                                    await value.UploadResume(
                                        context); // ensure it's awaited
                                    await context
                                        .read<ProfileProvider>()
                                        .ViewJobseekerProfile();
                                    stopLoading();

                                    // Success message or navigation if needed
                                    Get.snackbar(
                                      'Success',
                                      'Resume uploaded successfully.',
                                      snackPosition: SnackPosition.BOTTOM,
                                      backgroundColor: Colors.green,
                                      colorText: Colors.white,
                                    );
                                  },
                                  text: 'Save'.tr,
                                ),
                              ),
                          ],
                        );
                      },
                    ),
                    SizedBox(height: 2.h),
                    JobPreferencesCard(
                      preferences: const [
                        'Work from Home',
                        'Part Time',
                        'Full time',
                        'Freelancing',
                      ],
                      onEditTap: () {
                        // Handle edit preferences tap
                      },
                    ),
                    SizedBox(height: 2.h),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
