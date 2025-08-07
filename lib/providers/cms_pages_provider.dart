import 'package:flutter/material.dart';

import '../apiServices/apiApi.dart';
import '../components/loaders/shimmer_loading.dart';

class CmsPagesProvider extends ChangeNotifier {
  CmsPagesProvider.privacyPolicy() {
    GetAppContentBasedOnType("privacy_policy");
  }

  CmsPagesProvider.aboutUs() {
    GetAppContentBasedOnType("about_us");
  }

  CmsPagesProvider.contactUS() {
    GetAppContentBasedOnType("contact_us");
  }

   CmsPagesProvider.feedBack() {
    GetAppContentBasedOnType("feedback");
  }

  bool _isLoading = false;
  bool get isLoading => _isLoading;

//content
  String _content = '';
  String get content => _content;

  //user
  String _user = '';
  String get user => _user;

  //email
  String _email = '';
  String get email => _email;
  //phone
  String _contactNumber = '';
  String get contactNumber => _contactNumber;

  Future<void> GetAppContentBasedOnType(String? typeBase) async {
    _isLoading = true;
    notifyListeners();
    try {
      final params = {
        'type': typeBase ?? '',
      };
      final response = await apiApi().GetAppContentBasedOnType(params);

      if (response['status'] == "OK") {
        // print("Cms Pages details >>>>> ${response['details']}");
        _content = response['details'][0]['content'];
        _user = response['details'][0]['user_name'];
        _email = response['details'][0]['user_email'];
        _contactNumber = response['details'][0]['contact_no'].toString();
        _isLoading = false;
        notifyListeners();
      } else if (response['status'] == "N0K") {
        print("NOKK");
        CustomSnackbar(
          title: 'Error',
          message: response['error'],
          backgroundColor: Colors.red,
          colorText: Colors.white,
        );
        _isLoading = false;
        notifyListeners();
      }

      print(response);
    } catch (e) {
      print('Error: $e');
    }
  }
}
