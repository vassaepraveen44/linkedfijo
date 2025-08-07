import 'dart:io';

import 'package:file_picker/file_picker.dart';
import 'package:flutter/material.dart';
import 'package:flutter_starter_kit/providers/profile_provider.dart';
import 'package:get/get.dart';
import 'package:provider/provider.dart';

import '../../../apiServices/apiApi.dart';
import '../../../utils/helpers/twl.dart';

class CertificateSkillProvider extends ChangeNotifier {
  final GlobalKey certficateKey = GlobalKey();
  bool iscertified = false;
  void setCertified() {
    iscertified = !iscertified;
    notifyListeners();
  }

  void scrollToCerticates() {
    Future.delayed(const Duration(milliseconds: 100), () {
      final context = certficateKey.currentContext;
      if (context != null) {
        Scrollable.ensureVisible(
          context,
          duration: Duration(milliseconds: 300),
          curve: Curves.easeInOut,
        );
      }
    });
  }

//==========certificate title

  String _certificateName = "";
  String get certificateName => _certificateName;
  set certificateNameFun(String value) {
    _certificateName = value;
    notifyListeners();
  }

  // -- issue organization
  String _issueOragan = "";
  String get issueOragan => _issueOragan;
  set issueOraganFun(String value) {
    _issueOragan = value;
    notifyListeners();
  }

//==== year of completeion
  String _yearOfName = "";
  String get yearOfName => _yearOfName;
  set yearOfNameFun(String value) {
    _yearOfName = value;
    notifyListeners();
  }

  File? _resumeSkillFile;
  File? get resumeSkillFile => _resumeSkillFile;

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
        _resumeSkillFile = File(path);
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
    _resumeSkillFile = null;
    notifyListeners();
  }

  bool _isLoading = false;
  bool get getisloading => _isLoading;

  Future<void> SaveCertificate(BuildContext context) async {
    _isLoading = true;
    notifyListeners();

    try {
      final params = {
        'certificate_title': _certificateName,
        'issuing_organization': _issueOragan,
        'year_of_completion': _yearOfName,
      };
      final response = await apiApi().SaveCertificate(params);
      print(response);
      if (response['status'] == 'OK') {
        print('certificates  >>> $response');
        Twl.navigateBack();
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

  String _certificateId = '';
  String get certificateId => _certificateId;
  set certificateIdFun(String value) {
    _certificateId = value;
    print("certificate ID : $_certificateId");
    notifyListeners();
  }

  // delete certificates
  Future<void> DeleteCertificateById(BuildContext context) async {
    print("certificate ID : ${_certificateId.toString()}");
    try {
      final params = {
        'certificate_id': _certificateId.toString(),
      };
      final response = await apiApi().DeleteCertificateById(params);
      print(response);
      if (response['status'] == 'OK') {
        print('certificates  >>> $response');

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
}
