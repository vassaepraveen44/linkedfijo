import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../../apiServices/apiApi.dart';
import '../../../providers/profile_provider.dart';
import '../../../utils/helpers/twl.dart';

class KnownLangaugesProvider extends ChangeNotifier {
  final GlobalKey<FormState> knownKey = GlobalKey<FormState>();
  bool isLanguages = false;
  void setLanguage() {
    isLanguages = !isLanguages;
    notifyListeners();
  }

  bool canRead = false;
  bool canWrite = false;
  bool canSpeak = false;

  void toggleCanRead(bool value) {
    canRead = value;
    print("canread :$canRead");
    notifyListeners();
  }

  void toggleCanWrite(bool value) {
    canWrite = value;
    print("canread :$canWrite");

    notifyListeners();
  }

  void toggleCanSpeak(bool value) {
    canSpeak = value;
    print("canread :$canSpeak");

    notifyListeners();
  }

//== set the value
  String _languageName = "";
  String get getlanguageName => _languageName;

  set languageFun(String value) {
    _languageName = value;
    print("language : $_languageName");
    notifyListeners();
  }

  // scroll
  // scroll

  void scrollToKnown() {
    Future.delayed(const Duration(milliseconds: 100), () {
      final context = knownKey.currentContext;
      if (context != null) {
        Scrollable.ensureVisible(
          context,
          duration: Duration(milliseconds: 300),
          curve: Curves.easeInOut,
        );
      }
    });
  }

  bool isloading = false;
  bool get getisloading => isloading;
  // save api
  Future<void> SaveLanguages(BuildContext context) async {
    print("_languageName $_languageName");
    print("canRead $canRead");
    print("canWrite $canWrite");
    print("canSpeak $canSpeak");
    isloading = true;
    notifyListeners();
    try {
      final params = {
        'language_name': _languageName,
        'can_read': canRead ? 1 : 0,
        'can_write': canWrite ? 1 : 0,
        'can_speak': canSpeak ? 1 : 0,
      };
      final response = await apiApi().SaveLanguages(params);
      print(response);
      if (response["status"] == "OK") {
        Twl.navigateBack();
        print("know languages : $response");
        await context.read<ProfileProvider>().ViewJobseekerProfile();
        Twl.showErrorSnackbar(response['message']);
        isloading = false;
        notifyListeners();
      }
      if (response["status"] == "NOK") {
        _languageName = "";
        notifyListeners();
        isloading = false;
        notifyListeners();
        Twl.showErrorSnackbar(response['error']);
      }
    } catch (e) {
      print('Error: $e');
    }
  }

// delete lanaguage
  String _languageId = '';
  String get languageId => _languageId;
  set languageIdFun(String value) {
    _languageId = value;
    print("_languageId : $_languageId");
    notifyListeners();
  }

  Future<void> DeleteLanguageById(BuildContext context) async {
    isloading = true;
    notifyListeners();
    try {
      final params = {
        'language_id': _languageId.toString(),
      };
      final response = await apiApi().DeleteLanguageById(params);
      if (response["status"] == "OK") {
        print("know languages delete : $response");
        await context.read<ProfileProvider>().ViewJobseekerProfile();
        notifyListeners();
        Twl.showErrorSnackbar(response['message']);
        isloading = false;
        notifyListeners();
      }
      if (response["status"] == "NOK") {
        isloading = false;
        notifyListeners();
        Twl.showErrorSnackbar(response['error']);
      }
    } catch (e) {
      print('Error: $e');
    }
  }
}
