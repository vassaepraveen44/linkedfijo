import 'dart:io';

import 'package:file_picker/file_picker.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:provider/provider.dart';

import '../../../apiServices/apiApi.dart';
import '../../../providers/profile_provider.dart';

class ResumeDocumentUploadProvider extends ChangeNotifier {
  File? _resumeDocFile;
  File? get resumeDocFile => _resumeDocFile;

  /// Opens the file picker and loads a single PDF.
  Future<void> pickDocumentResume() async {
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
        _resumeDocFile = File(path);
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

// upoad resume api

  bool _resumeUploaded = false;
  bool get resumeUploaded => _resumeUploaded;

  void setResumeUploaded(bool value) {
    _resumeUploaded = value;
    notifyListeners();
  }

  bool _isLoading = false;
  bool get isloading => _isLoading;
  Future<void> UploadResume(BuildContext context) async {
    print("resumepath >> $_resumeDocFile");
    _isLoading = true;
    notifyListeners();
    try {
      final params = {
        'resume': _resumeDocFile,
      };
      final response = await apiApi().UploadResume(params);
      print(response);
      if (response['status'] == 'OK') {
        print('Resume  >>> $response');

        await context.read<ProfileProvider>().ViewJobseekerProfile();

        _isLoading = false;
        notifyListeners();
      } else if (response['status'] == 'NOK') {
        _isLoading = false;
        notifyListeners();
      }
    } catch (e) {
      print('Error: $e');
    }
  }

  /// Clears the current PDF (if you want a "re-upload" flow)
  void clearResume() {
    _resumeDocFile = null;
    notifyListeners();
  }
}
