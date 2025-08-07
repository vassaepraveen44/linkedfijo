import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../apiServices/apiApi.dart';
import '../components/loaders/shimmer_loading.dart';

class MainHomeProvider extends ChangeNotifier {
  MainHomeProvider.middleBanner() {
    GetBannersMiddle();
  }

  MainHomeProvider.topBanner() {
    GetBannersTop();
  }

   MainHomeProvider.bottomBanner() {
    GetBannersBottom();
  }

  bool _isLoading = false;
  bool get isLoading => _isLoading;

  String _position = '';
  String get position => _position;
  set position(String value) {
    _position = value;
    notifyListeners();
  }

  String _type = 'home';
  String get type => _type;
  set type(String value) {
    _type = value;
    notifyListeners();
  }

  var overAllBannersList;

  get getoverAllBannersList => overAllBannersList;

  var overAllBannersTOPList;

  get getoverAllBannersTOPList => overAllBannersTOPList;
  Future<void> GetBannersMiddle() async {
    if (overAllBannersList != null && overAllBannersList!.isNotEmpty) {
      return;
    }
    _isLoading = true;
    notifyListeners();
    try {
      final params = {
        'type': "home",
        'position': "middle",
      };
      final response = await apiApi().GetBannersBasedOnType(params);

      print(response);
      if (response['status'] == "OK") {
        // Assuming the response contains a URL for the profile image
        overAllBannersList = response['details'];
        print("response >> $overAllBannersList");
        _isLoading = false;
        notifyListeners();
      } else if (response['status'] == "N0K") {
        print("NOKKK1");
        CustomSnackbar(
          title: 'Error',
          message: response['error'],
          backgroundColor: Colors.red,
          colorText: Colors.white,
        );
        _isLoading = false;
        notifyListeners();
      }
    } catch (e) {
      print('Error: $e');
    }
  }

  Future<void> GetBannersTop() async {
    if (overAllBannersTOPList != null && overAllBannersTOPList!.isNotEmpty) {
      return;
    }
    _isLoading = true;
    notifyListeners();
    try {
      final params = {'type': "home", 'position': "top"};
      final response = await apiApi().GetBannersBasedOnType(params);

      print(response);
      if (response['status'] == "OK") {
        // Assuming the response contains a URL for the profile image
        overAllBannersTOPList = response['details'];
        print("response >> $overAllBannersTOPList");
        _isLoading = false;
        notifyListeners();
      } else if (response['status'] == "N0K") {
        print("NOKKK1");
        CustomSnackbar(
          title: 'Error',
          message: response['error'],
          backgroundColor: Colors.red,
          colorText: Colors.white,
        );
        _isLoading = false;
        notifyListeners();
      }
    } catch (e) {
      print('Error: $e');
    }
  }

  var overAllBannersBottomList;

  get getoverAllBannersBottomList => overAllBannersBottomList;
  Future<void> GetBannersBottom() async {
    if (overAllBannersBottomList != null &&
        overAllBannersBottomList!.isNotEmpty) {
      return;
    }
    _isLoading = true;
    notifyListeners();
    try {
      final params = {'type': "home", 'position': "bottom"};
      final response = await apiApi().GetBannersBasedOnType(params);

      print(response);
      if (response['status'] == "OK") {
        // Assuming the response contains a URL for the profile image
        overAllBannersBottomList = response['details'];
        print("response >> $overAllBannersBottomList");
        _isLoading = false;
        notifyListeners();
      } else if (response['status'] == "N0K") {
        print("NOKKK1");
        CustomSnackbar(
          title: 'Error',
          message: response['error'],
          backgroundColor: Colors.red,
          colorText: Colors.white,
        );
        _isLoading = false;
        notifyListeners();
      }
    } catch (e) {
      print('Error: $e');
    }
  }
}
