import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_pdfview/flutter_pdfview.dart';
import 'package:flutter_starter_kit/components/buttons/global_button2.dart';
import 'package:provider/provider.dart';
import 'package:sizer/sizer.dart';

import '../../../components/text/text_widget.dart';
import '../../../constants/image_constants.dart';
import '../../../constants/theme_constants.dart';
import '../../../utils/helpers/twl.dart';
import '../Provider/resume_upload_provider.dart';
import 'certificate_component.dart';

class ResumeuploadComponent extends StatefulWidget {
  const ResumeuploadComponent({super.key});

  @override
  State<ResumeuploadComponent> createState() => _ResumeuploadComponentState();
}

class _ResumeuploadComponentState extends State<ResumeuploadComponent> {
  @override
  Widget build(BuildContext context) {
    final resumeInstanceProvider = Provider.of<ResumeProvider>(context);
    final fileName = resumeInstanceProvider.resumeFile;
    return Column(
      children: [
        fileName == null
            ? _buildUploadResume(context)
            // 👉 File loaded: show inline PDF + “tap to view”
            : _buildResumePreview(context, fileName),
        SizedBox(
          height: 2.1.h,
        ),
        GlobalNormalButton(
            width: 75.1.w,
            text: "Save",
            onPressed: () {
              if (fileName.toString().isEmpty ||
                  fileName == null ||
                  fileName == "") {
                showDialog(
                  context: context,
                  builder: (context) => AlertDialog(
                    title: GlobalText(
                      text: "Incomplete Form",
                      fontSize: 9.sp,
                      color: ThemeConstants.primary,
                      fontWeight: FontWeight.w500,
                    ),
                    content: GlobalText(
                      text: "Please select at least one role before saving.",
                      fontSize: 9.sp,
                      color: ThemeConstants.callcolor,
                      fontWeight: FontWeight.w400,
                    ),
                    actions: [
                      TextButton(
                        onPressed: () => Navigator.of(context).pop(),
                        child: GlobalText(
                          text: "OK",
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
                Twl.navigateBack();
              }
            })
      ],
    );
  }

  Widget _buildUploadResume(BuildContext context) {
    final provider = context.read<ResumeProvider>();
    return GestureDetector(
      onTap: () => provider.pickResume(),
      child: Center(
        child: Image.asset(
          ImageConstants.uploadResumeIcon,
          height: 18.5.h,
        ),
      ),
    );
  }

  Widget _buildResumePreview(BuildContext context, File file) {
    return GestureDetector(
      onTap: () {
        Navigator.of(context).push(MaterialPageRoute(
          builder: (_) => FullScreenPdfPage(file: file),
        ));
      },
      child: Stack(
        alignment: Alignment.center,
        children: [
          // Inline PDF preview (first page only, small height)
          Card(
            shape:
                RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
            elevation: 2,
            child: SizedBox(
              height: 200,
              child: PDFView(
                filePath: file.path,
                enableSwipe: false,
                swipeHorizontal: false,
                autoSpacing: false,
                pageSnap: false,
                pageFling: false,
                defaultPage: 0,
              ),
            ),
          ),
          // “Tap to view” overlay
          Container(
            height: 200,
            decoration: BoxDecoration(
              color: Colors.black12,
              borderRadius: BorderRadius.circular(8),
            ),
            child: Center(
              child: GlobalText(
                text: "Tap to view",
                fontSize: 18.sp,
                color: ThemeConstants.whiteBackgroundCLR,
                fontWeight: FontWeight.w500,
              ),
            ),
          ),
          // Optional “Re-upload” button
          Positioned(
            top: 8,
            right: 8,
            child: IconButton(
              icon: Icon(
                Icons.refresh,
                color: Colors.white,
                size: 3.5.h,
              ),
              onPressed: () => context.read<ResumeProvider>().clearResume(),
            ),
          ),
        ],
      ),
    );
  }
}
