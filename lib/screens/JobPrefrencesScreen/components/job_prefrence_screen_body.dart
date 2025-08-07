import 'package:flutter/material.dart';
import 'package:flutter_starter_kit/constants/image_constants.dart';
import 'package:flutter_starter_kit/screens/JobPrefrencesScreen/Provider/resume_upload_provider.dart';
import 'package:flutter_starter_kit/screens/JobPrefrencesScreen/components/certificate_component.dart';
import 'package:flutter_starter_kit/screens/JobPrefrencesScreen/components/job_preference_component.dart';
import 'package:flutter_starter_kit/screens/JobPrefrencesScreen/components/known_langauges_component.dart';
import 'package:flutter_starter_kit/screens/JobPrefrencesScreen/components/skills_component.dart';
import 'package:flutter_starter_kit/screens/JobPrefrencesScreen/skill_provider/skill_provider.dart';
import 'package:get/get.dart';
import 'package:provider/provider.dart';
import 'package:sizer/sizer.dart';

import '../../../utils/helpers/twl.dart';
import '../../EditProfileScreen/components/edit_profile_screen_body.dart';
import '../../WorkExperienceScreen/work_experience_screen.dart';
import '../Provider/job_prefrence_provider.dart';
import '../KnownLangauges_Provider/known_langauges_provider.dart';
import '../Provider/location_provider.dart';
import '../Provider/certificate_skill_provider.dart';
import '../Provider/educate_provider.dart';
import 'education_component.dart';
import 'location_component.dart';
import 'prefrence_option_card.dart';
import 'prefrence_profile_card.dart';
import 'resumeUpload_component.dart';

class JobPrefrenceScreenBody extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final ScrollController _scrollController = ScrollController();

    final eduProvider = context.read<EducateProvider>();
    final skillprovider = Provider.of<SkillProvider>(context);
    final certificateprovider = Provider.of<CertificateSkillProvider>(context);
    final localProvider = Provider.of<LocationProvider>(context);
    final knownProvider = Provider.of<KnownLangaugesProvider>(context);
    final resumeProvider = Provider.of<ResumeProvider>(context);
    final jobReference = Provider.of<JobPrefrenceProvider>(context);

    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 3.w, vertical: 1.5.h),
      child: SingleChildScrollView(
        controller: _scrollController,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            PrefrenceProfileCard(
              imageUrl: ImageConstants.profile,
              namePerson: 'Mareddy Lavanya'.tr,
              locationName: 'Madhapur, Hyderabad'.tr,
              phoneNumber: '9705001801',
              dateOfBirth: '09-05-1999',
              updateEmailTap: () {},
              editTap: () {
                Twl.navigateToScreenAnimated(EditProfileScreenBody(),
                    context: context);
              },
            ),
            SizedBox(
              height: 3.5.h,
            ),
            //work experience
            PrefrenceOptionCard(
              prefrenceText: 'Work Experience'.tr,
              addtap: () {
                Twl.navigateToScreenAnimated(const WorkExperienceScreen(),
                    context: context);
              },
              isupload: false,
            ),
            SizedBox(
              height: 3.5.h,
            ),
            // eduaction
            PrefrenceOptionCard(
              prefrenceText: 'Education'.tr,
              addtap: () {
                eduProvider.setEducate();
              },
              isupload: false,
            ),
            Consumer<EducateProvider>(
              builder: (context, provider, child) {
                return eduProvider.isEducate
                    ? const Column(
                        children: [EducationComponent()],
                      )
                    : const SizedBox.shrink();
              },
            ),
            SizedBox(
              height: 3.5.h,
            ),
            // skills
            PrefrenceOptionCard(
              prefrenceText: 'Skills'.tr,
              addtap: () {
                skillprovider.setSkillReq();
              },
              isupload: false,
            ),
            Consumer<SkillProvider>(
              builder: (context, provider, child) {
                return skillprovider.isSkillReq
                    ? const SizedBox.shrink()
                    : Column(
                        children: [
                          SizedBox(
                            height: 2.1.h,
                          ),
                          JobMultiDropdown()
                        ],
                      );
              },
            ),
            SizedBox(
              height: 2.1.h,
            ),
            //location
            PrefrenceOptionCard(
              prefrenceText: 'Location'.tr,
              addtap: () {
                localProvider.setLocater();
              },
              isupload: false,
            ),
            Consumer(builder: (context, provider, child) {
              return localProvider.isLocation
                  ? const Column(
                      children: [
                        LocationComponent(),
                      ],
                    )
                  : const SizedBox.shrink();
            }),
            SizedBox(
              height: 3.5.h,
            ),
            //known langauges
            PrefrenceOptionCard(
              prefrenceText: 'Known Languages'.tr,
              addtap: () {
                knownProvider.setLanguage();
                knownProvider.canRead = false;
                knownProvider.canWrite = false;
                knownProvider.scrollToKnown();
              },
              isupload: false,
            ),
            Consumer(builder: (context, provider, child) {
              return knownProvider.isLanguages
                  ? KnownLangaugesComponent(key: knownProvider.knownKey)
                  : const SizedBox.shrink();
            }),
            SizedBox(
              height: 3.5.h,
            ),
            // job refreneces
            PrefrenceOptionCard(
              prefrenceText: 'Job Prefrences'.tr,
              addtap: () {
                jobReference.setJobPrefred();
                jobReference.scrollToRefer();
              },
              isupload: false,
            ),
            Consumer(builder: (context, provider, child) {
              return jobReference.isJobprefered
                  ? Column(
                      children: [
                        JobPreferenceComponent(
                          key: jobReference.jobScrollKey,
                        )
                      ],
                    )
                  : const SizedBox.shrink();
            }),

            SizedBox(
              height: 3.5.h,
            ),

            // certifications
            PrefrenceOptionCard(
              prefrenceText: 'Certifications'.tr,
              addtap: () {
                certificateprovider.setCertified();
                certificateprovider.scrollToCerticates();
              },
              isupload: false,
            ),
            Consumer(builder: (context, provider, child) {
              return certificateprovider.iscertified
                  ? Column(
                      children: [
                        SizedBox(
                          height: 2.1.h,
                        ),
                        CertificateComponent(
                          key: certificateprovider.certficateKey,
                        )
                      ],
                    )
                  : const SizedBox.shrink();
            }),
            SizedBox(
              height: 3.5.h,
            ),

            // resume
            PrefrenceOptionCard(
              prefrenceText: 'Resume'.tr,
              addtap: () {
                resumeProvider.setResumeTap();
                resumeProvider.scrollToResume();
              },
              isupload: true,
            ),
            Consumer(builder: (context, provider, child) {
              return resumeProvider.isResumed
                  ? Column(
                      children: [
                        SizedBox(
                          height: 2.5.h,
                        ),
                        ResumeuploadComponent(
                          key: resumeProvider.resumeKey,
                        ),
                      ],
                    )
                  : const SizedBox.shrink();
            }),
            SizedBox(
              height: 6.5.h,
            ),
          ],
        ),
      ),
    );
  }
}
