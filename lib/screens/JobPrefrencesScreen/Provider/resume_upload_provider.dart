// resume_provider.dart
import 'dart:io';
import 'package:flutter/material.dart';
import 'package:file_picker/file_picker.dart';
import 'package:flutter_starter_kit/components/text/text_widget.dart';
import 'package:get/get.dart';

class ResumeProvider extends ChangeNotifier {
//--------------------------------------------------------------------
  final GlobalKey resumeKey = GlobalKey();
  bool isResumed = false;
  void setResumeTap() {
    isResumed = !isResumed;
    notifyListeners();
  }

  void scrollToResume() {
    Future.delayed(const Duration(milliseconds: 100), () {
      final context = resumeKey.currentContext;
      if (context != null) {
        Scrollable.ensureVisible(
          context,
          duration: Duration(milliseconds: 300),
          curve: Curves.easeInOut,
        );
      }
    });
  }

//------------------------------------------------------------------------------------------

  File? _resumeFile;
  File? get resumeFile => _resumeFile;

  /// Opens the file picker and loads a single PDF.
  Future<void> pickResume() async {
    final result = await FilePicker.platform.pickFiles(
      type: FileType.custom,
      allowedExtensions: ['pdf'],
    );
    // if (result != null && result.files.single.path != null) {
    //   _resumeFile = File(result.files.single.path!);
    //   notifyListeners();

    // }
    if (result != null && result.files.single.path != null) {
      final path = result.files.single.path!;
      final extension = path.split('.').last.toLowerCase();

      if (extension == 'pdf') {
        _resumeFile = File(path);
        notifyListeners();
      } else {
        // Show message if not a PDF (fallback check)
        Get.snackbar(
          'Invalid File',
          'Only PDF files are allowed.',
          snackPosition: SnackPosition.BOTTOM,
          backgroundColor: Colors.redAccent,
          colorText: Colors.white,
        );
      }
    }
  }

  /// Clears the current PDF (if you want a "re-upload" flow)
  void clearResume() {
    _resumeFile = null;
    notifyListeners();
  }
}
