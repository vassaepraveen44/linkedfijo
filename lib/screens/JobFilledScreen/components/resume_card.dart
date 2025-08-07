import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_pdfview/flutter_pdfview.dart';
import 'package:flutter_starter_kit/components/text/gradient_text_widget.dart';
import 'package:flutter_starter_kit/components/text/text_widget.dart';
import 'package:flutter_starter_kit/constants/theme_constants.dart';
import 'package:flutter_starter_kit/screens/JobFilledScreen/Providers/resume_document_upload_provider.dart';
import 'package:get/get.dart';
import 'package:gradient_borders/box_borders/gradient_box_border.dart';
import 'package:provider/provider.dart';
import 'package:sizer/sizer.dart';

import '../../../components/buttons/global_button.dart';
import '../../../constants/image_constants.dart';
import '../../../providers/profile_provider.dart';

class ResumeCard extends StatelessWidget {
  // final VoidCallback onUploadTap;

  const ResumeCard({
    super.key,
    // required this.onUploadTap,
  });

  @override
  Widget build(BuildContext context) {
    final resumeUploadProvider =
        Provider.of<ResumeDocumentUploadProvider>(context);
    final fileNameUpload = resumeUploadProvider.resumeDocFile;
    return Container(
      decoration: ThemeConstants.gradientBorderDecoration,
      child: fileNameUpload == null
          ? _buildUploadResume(context)
          // 👉 File loaded: show inline PDF + “tap to view”
          : _buildResumePreview(context, fileNameUpload),
    );
  }

  Widget _buildUploadResume(BuildContext context) {
    final provider = context.read<ResumeDocumentUploadProvider>();
    return Padding(
        padding: const EdgeInsets.all(12.0),
        child: Column(
          children: [
            Container(
              width: double.infinity,
              padding: EdgeInsets.symmetric(horizontal: 4.w, vertical: 1.h),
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
              child: GlobalText(
                text: 'Resume',
                fontSize: 11.sp,
                fontWeight: FontWeight.w600,
              ),
            ),
            SizedBox(height: 3.h),
            Column(
              children: [
                Icon(
                  Icons.upload_outlined,
                  size: 3.h,
                  color: Colors.black54,
                ),
                SizedBox(height: 1.h),
                GlobalText(
                  text: 'Upload Resume',
                  fontSize: 11.sp,
                  color: Colors.grey[400],
                ),
                SizedBox(height: 1.h),
                GlobalText(
                  text: 'No choosen file',
                  fontSize: 9.sp,
                  color: ThemeConstants.blackColor,
                  fontWeight: FontWeight.w400,
                ),
                SizedBox(height: 2.h),
                InkWell(
                  onTap: () => provider.pickDocumentResume(),
                  child: Container(
                    padding:
                        EdgeInsets.symmetric(horizontal: 6.w, vertical: 0.5.h),
                    decoration: BoxDecoration(
                      border: const GradientBoxBorder(
                        gradient: ThemeConstants.kAppGradient,
                        width: 1,
                      ), // Add a border radi
                      borderRadius: BorderRadius.circular(25),
                    ),
                    child: GradientText(
                      text: 'Upload resume',
                      fontSize: 10.sp,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ),
                SizedBox(height: 1.h),
              ],
            ),
          ],
        ));

    // GestureDetector(
    //   onTap: () => provider.pickDocumentResume(),
    //   child: Center(
    //     child: Image.asset(
    //       ImageConstants.uploadResumeIcon,
    //       height: 18.5.h,
    //     ),
    //   ),
    // );
  }

  Widget _buildResumePreview(BuildContext context, File file) {
    return GestureDetector(
      onTap: () {
        Navigator.of(context).push(MaterialPageRoute(
          builder: (_) => FullViewPdfPage(file: file),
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
              onPressed: () =>
                  context.read<ResumeDocumentUploadProvider>().clearResume(),
            ),
          ),
        ],
      ),
    );
  }
}

// full pdf view part
class FullViewPdfPage extends StatelessWidget {
  final File file;
  const FullViewPdfPage({required this.file});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Your Resume')),
      body: PDFView(
        filePath: file.path,
        enableSwipe: true,
        swipeHorizontal: true,
        autoSpacing: true,
        pageFling: true,
      ),
    );
  }
}
