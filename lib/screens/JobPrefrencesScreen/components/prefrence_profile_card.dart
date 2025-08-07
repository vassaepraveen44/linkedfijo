import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_starter_kit/components/text/gradient_text_widget.dart';
import 'package:flutter_starter_kit/components/text/text_widget.dart';
import 'package:flutter_starter_kit/constants/image_constants.dart';
import 'package:flutter_starter_kit/constants/theme_constants.dart';
import 'package:flutter_starter_kit/providers/profile_provider.dart';
import 'package:provider/provider.dart';
import 'package:sizer/sizer.dart';

class PrefrenceProfileCard extends StatelessWidget {
  final List<Map<String, dynamic>> statusOptions = [
    {
      "text": "Actively looking",
      "icon": Icons.work_outline,
    },
    {
      "text": "Open to offers",
      "icon": Icons.mark_email_unread_outlined,
    },
    {
      "text": "Not looking",
      "icon": Icons.do_disturb_alt_outlined,
    },
  ];
  final String imageUrl, namePerson, locationName, phoneNumber, dateOfBirth;
  final VoidCallback updateEmailTap, editTap;
  PrefrenceProfileCard(
      {super.key,
      required this.imageUrl,
      required this.namePerson,
      required this.locationName,
      required this.phoneNumber,
      required this.dateOfBirth,
      required this.updateEmailTap,
      required this.editTap});

  @override
  Widget build(BuildContext context) {
    final provider = Provider.of<ProfileProvider>(context);

    return Container(
      decoration: BoxDecoration(
        color: ThemeConstants.whiteBackgroundCLR,
        borderRadius: BorderRadius.circular(10),
        boxShadow: const [ThemeConstants.customBoxShadow],
      ),
      child: Padding(
        padding: EdgeInsets.symmetric(
            horizontal: 2.5.w, vertical: 0.8.h), // Reduced padding
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                CircleAvatar(
                  radius: 4.h,
                  backgroundColor: Colors.grey.shade200,
                  child: ClipOval(
                    child: CachedNetworkImage(
                      imageUrl: imageUrl ?? '',
                      fit: BoxFit.cover,
                      width: 8.h,
                      height: 8.h,
                      placeholder: (context, url) => Center(
                        child: SizedBox(
                          width: 2.h,
                          height: 2.h,
                          child: CircularProgressIndicator(strokeWidth: 2),
                        ),
                      ),
                      errorWidget: (context, url, error) => Icon(
                        Icons.person,
                        size: 5.h,
                        color: Colors.grey,
                      ),
                    ),
                  ),
                ),
                SizedBox(
                  width: 2.w, // Reduced from 2.5.w
                ),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        SizedBox(
                          width: 36.1.w,
                          child: GlobalText(
                            overflow: TextOverflow.ellipsis,
                            maxLines: 2,
                            text: namePerson,
                            fontSize: 11.sp, // Reduced from 12.sp
                            color: ThemeConstants.blackColor,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                        SizedBox(
                          width: 20.w,
                        ),
                        GestureDetector(
                          onTap: editTap,
                          child: Row(
                            children: [
                              Image.asset(
                                ImageConstants.editIcon,
                                height: 1.8.h, // Reduced from 2.2.h
                                width: 1.8.w, // Reduced from 2.2.w
                              ),
                              SizedBox(
                                width: 0.8.w, // Reduced from 1.w
                              ),
                              GradientText(
                                text: "Edit",
                                fontSize: 9.sp, // Reduced from 10.sp
                                fontWeight: FontWeight.w600,
                              ),
                            ],
                          ),
                        )
                      ],
                    ),
                    SizedBox(
                      height: 0.8.h, // Reduced from 1.h
                    ),
                    Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Image.asset(
                          ImageConstants.loactionCheck,
                          height: 1.8.h, // Reduced from 2.0.h
                          width: 1.8.h, // Reduced from 2.0.h
                        ),
                        SizedBox(
                          width: 45.1.w,
                          child: GlobalText(
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            text: locationName,
                            fontSize: 9.sp, // Reduced from 9.5.sp
                            color: ThemeConstants.greytext,
                            fontWeight: FontWeight.w400,
                          ),
                        ),
                      ],
                    ),
                    SizedBox(
                      height: 0.8.h, // Reduced from 1.h
                    ),
                    Padding(
                      padding:
                          EdgeInsets.only(left: 1.8.w), // Reduced from 2.1.w
                      child: GlobalText(
                        text: phoneNumber,
                        fontSize: 9.sp, // Reduced from 9.3.sp
                        color: ThemeConstants.greytext,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                    SizedBox(
                      height: 0.8.h, // Reduced from 1.h
                    ),
                    Padding(
                      padding:
                          EdgeInsets.only(left: 1.8.w), // Reduced from 2.1.w
                      child: GlobalText(
                        text: "DOB : $dateOfBirth",
                        fontSize: 8.sp, // Reduced from 8.6.sp
                        color: ThemeConstants.greytext,
                        fontWeight: FontWeight.w500,
                      ),
                    )
                  ],
                ),
              ],
            ),
            SizedBox(
              height: 1.5.h, // Reduced from 2.h
            ),
            Consumer<ProfileProvider>(
              builder:
                  (BuildContext context, ProfileProvider value, Widget? child) {
                return Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    GestureDetector(
                      onTap: () => showModalBottomSheet(
                        context: context,
                        shape: RoundedRectangleBorder(
                          borderRadius:
                              BorderRadius.vertical(top: Radius.circular(20)),
                        ),
                        builder: (context) =>
                            JobStatusBottomSheet(statusOptions: statusOptions),
                      ),
                      child: Row(
                        children: [
                          Text(
                            provider.selectedStatus,
                            style: TextStyle(
                              // decoration: TextDecoration.underline,
                              fontSize: 8.5.sp,
                              fontWeight: FontWeight.w500,
                              color: ThemeConstants.primaryColorDark,
                            ),
                          ),
                          SizedBox(
                            width: 1.2.w,
                          ),
                          Image.asset(
                            ImageConstants.editIcon,
                            height: 1.2.h,
                            color: ThemeConstants.primaryColorDark,
                          ),
                        ],
                      ),
                    ),
                    Align(
                      alignment: Alignment.centerRight,
                      child: InkWell(
                        onTap: updateEmailTap,
                        child: GlobalText(
                          text: "Update Email",
                          isUnderline: true,
                          fontSize: 8.5.sp, // Reduced from 9.sp
                          fontWeight: FontWeight.w500,
                          color: ThemeConstants.updateEmailText,
                        ),
                      ),
                    ),
                  ],
                );
              },
            )
          ],
        ),
      ),
    );
  }
}

class JobStatusBottomSheet extends StatelessWidget {
  final List<Map<String, dynamic>> statusOptions;

  const JobStatusBottomSheet({required this.statusOptions});

  @override
  Widget build(BuildContext context) {
    final provider = Provider.of<ProfileProvider>(context);

    return Consumer<ProfileProvider>(
      builder: (BuildContext context, provider, Widget? child) {
        return Padding(
          padding: EdgeInsets.all(16),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                "Where are you in your job search journey?",
                style: TextStyle(fontSize: 14.sp, fontWeight: FontWeight.bold),
              ),
              SizedBox(height: 2.h),
              ListView.builder(
                shrinkWrap: true,
                itemCount: statusOptions.length,
                itemBuilder: (context, index) {
                  final option = statusOptions[index];
                  final isSelected = provider.selectedStatus == option['text'];

                  return ListTile(
                    leading: Icon(option['icon']),
                    title: Text(option['text']),
                    trailing: Radio<String>(
                      value: option['text'],
                      groupValue: provider.selectedStatus,
                      onChanged: (value) {
                        provider.setStatus(value!);
                        Navigator.pop(
                            context); // Close bottom sheet on selection
                      },
                    ),
                    onTap: () {
                      provider.setStatus(option['text']);
                      Navigator.pop(context);
                    },
                  );
                },
              ),
            ],
          ),
        );
      },
    );
  }
}
