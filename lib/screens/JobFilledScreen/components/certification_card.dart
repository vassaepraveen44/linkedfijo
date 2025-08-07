import 'package:flutter/material.dart';
import 'package:flutter_starter_kit/components/text/gradient_text_widget.dart';
import 'package:flutter_starter_kit/components/text/text_widget.dart';
import 'package:flutter_starter_kit/constants/image_constants.dart';
import 'package:flutter_starter_kit/constants/theme_constants.dart';
import 'package:flutter_starter_kit/providers/profile_provider.dart';
import 'package:flutter_starter_kit/screens/DomesticJobCategoriesScreen/components/domestic_shimmer.dart';
import 'package:flutter_starter_kit/screens/JobPrefrencesScreen/Provider/certificate_skill_provider.dart';
import 'package:provider/provider.dart';
import 'package:sizer/sizer.dart';

class CertificationCard extends StatefulWidget {
  final VoidCallback onAddTap;

  const CertificationCard({
    super.key,
    required this.onAddTap,
  });

  @override
  State<CertificationCard> createState() => _CertificationCardState();
}

class _CertificationCardState extends State<CertificationCard> {
  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) async {
      await context.read<ProfileProvider>().ViewJobseekerProfile();
    });
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: widget.onAddTap,
      child: Container(
        width: double.infinity,
        decoration: ThemeConstants.gradientBorderDecoration,
        child: Padding(
          padding: EdgeInsets.all(12.0), // Reduced from 16.0
          child: Column(
            children: [
              Container(
                padding: EdgeInsets.symmetric(
                    horizontal: 4.w, vertical: 1.h), // Reduced vertical padding
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(12),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.grey.withOpacity(0.1),
                      spreadRadius: 1,
                      blurRadius: 4,
                      offset: const Offset(0, 2),
                    ),
                  ],
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    GlobalText(
                      text: "Certification",
                      fontSize: 11.sp, // Reduced from 11.sp
                      fontWeight: FontWeight.w600,
                    ),
                    Row(
                      children: [
                        Icon(
                          Icons.add,
                          color: Colors.green,
                          size: 2.h, // Reduced from 2.5.h
                        ),
                        GlobalText(
                          text: "Add",
                          fontSize: 9.sp, // Reduced from 10.sp
                          color: Colors.green,
                          fontWeight: FontWeight.w500,
                        ),
                      ],
                    ),
                  ],
                ),
              ),
              SizedBox(height: 1.5.h), // Reduced from 2.h
              Consumer<ProfileProvider>(
                builder: (BuildContext context, prov, Widget? child) {
                  if (prov.isLoading) {
                    return ShimmerJobCard(
                      height: 20.h,
                    );
                  }
                  if (prov.getcertificatesList == [] ||
                      prov.getcertificatesList.isEmpty) {
                    return Column(
                      children: [
                        GlobalText(
                          text: "No Certificates Found",
                          color: Colors.black,
                          fontWeight: FontWeight.w600,
                          fontSize: 10.sp,
                        ),
                      ],
                    );
                  }

                  return ListView.builder(
                    shrinkWrap: true,
                    physics: const NeverScrollableScrollPhysics(),
                    itemCount: prov.getcertificatesList.length,
                    itemBuilder: (context, index) {
                      final ctx = prov.getcertificatesList[index];
                      return Padding(
                        padding:
                            EdgeInsets.only(bottom: 1.h), // Reduced from 2.h
                        child: Row(
                          children: [
                            Image.asset(
                              ImageConstants.certificate,
                              height: 2.h, // Reduced from 4.h
                              width: 2.h, // Reduced from 4.h
                            ),
                            SizedBox(width: 2.w), // Reduced from 3.w
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  GlobalText(
                                    text: ctx['certificate_title'] ?? "",
                                    fontSize: 10.sp, // Reduced from 11.sp
                                    fontWeight: FontWeight.w600,
                                  ),
                                  SizedBox(height: 0.3.h), // Reduced from 0.5.h
                                  GlobalText(
                                    text: ctx['issuing_organization'] ?? "",
                                    fontSize: 8.sp, // Reduced from 9.sp
                                    color: Colors.grey,
                                  ),
                                ],
                              ),
                            ),
                            GestureDetector(
                              onTap: () {
                                showDialog(
                                  context: context,
                                  builder: (BuildContext context) {
                                    return AlertDialog(
                                      title: Text('Confirm Deletion'),
                                      content: const Text(
                                          'Are you sure you want to delete?'),
                                      actions: [
                                        TextButton(
                                          onPressed: () {
                                            // Close the dialog
                                            //id set and navigation
                                            Navigator.of(context).pop();
                                            context
                                                .read<
                                                    CertificateSkillProvider>()
                                                .certificateIdFun = ctx[
                                                    'id']
                                                .toString();

                                            // api call
                                            context
                                                .read<
                                                    CertificateSkillProvider>()
                                                .DeleteCertificateById(context);

                                            context
                                                .read<ProfileProvider>()
                                                .ViewJobseekerProfile();
                                              
                                          },
                                          child: Text('Yes'),
                                        ),
                                        TextButton(
                                          onPressed: () {
                                            Navigator.of(context)
                                                .pop(); // Close the dialog
                                          },
                                          child: Text('No'),
                                        ),
                                      ],
                                    );
                                  },
                                );
                              },
                              child: Row(
                                children: [
                                  Image.asset(
                                    ImageConstants.circleDelete,
                                    height: 1.8.h,
                                  ),
                                  SizedBox(width: 0.8.w),
                                  GradientText(
                                    text: "Delete",
                                    fontSize: 9.sp,
                                    fontWeight: FontWeight.w500,
                                  ),
                                ],
                              ),
                            )
                          ],
                        ),
                      );
                    },
                  );
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}
