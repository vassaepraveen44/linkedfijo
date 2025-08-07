import 'package:flutter/material.dart';

import '../apiServices/apiApi.dart';
import '../services/storage_service.dart';
import '../utils/helpers/twl.dart';

class HireHistoryProvider extends ChangeNotifier {
  String searchTitle = "";
  String get getSearchTitle => searchTitle;
  void setSearchTitle(String? value) {
    searchTitle = value ?? "";
    hiredHistoryList = [];

    notifyListeners();
    HiredHistory();
  }

  String _feedback = "";
  String get feedback => _feedback;

  set feedbackFun(value) {
    _feedback = value;
    print("feedback : $_feedback");
    notifyListeners();
  }

  // String title = "";
  // String get getTitle => title;
  // void setTitle(String? val) {
  //   title = val ?? "";
  //   _currentPage = 1; // Reset to first page when searching
  //   findJobCategoryList = []; // Clear existing list
  //   notifyListeners();
  //   fetchCategories(context: Get.context!);
  // }

  bool isLoading = false;
  bool get getIsLoading => isLoading;

  List<dynamic> hiredHistoryList = [];
  List<dynamic> get getHiredHistoryList => hiredHistoryList;

  // Function to fetch hired history
  String provierId = "";
  String get getProviderId => provierId;
  set setProviderIdFun(String? value) {
    provierId = value ?? "";
    print("Provider ID >> $provierId");
    notifyListeners();
  }

  String serviceId = "";
  String get getServiceId => serviceId;
  set setServiceIdFun(String? value) {
    serviceId = value ?? "";
    print("Service ID >> $serviceId");
    notifyListeners();
  }

  Future<void> HiredHistory() async {
    final authCode = StorageService.getString("authCode") ?? "1";
    isLoading = true;
    notifyListeners();
    try {
      final params = {
        'auth_code': authCode.toString(),
        'search': searchTitle.toString(),
      };

      final response = await apiApi().HiredHistory(params);
      print(response);
      if (response['status'] == "OK") {
        hiredHistoryList = response['details'];

        print("Hired History List: $hiredHistoryList");
        isLoading = false;
        notifyListeners();
        // Assuming the response contains a URL for the profile image
      } else if (response['status'] == "N0K") {
        hiredHistoryList = [];
        isLoading = false;
        notifyListeners();
        print("NOKKK1");
        Twl.showErrorSnackbar("${response['error']}");
      }
    } catch (e) {
      print('Error: $e');
    }
  }

// review rating

  String ratingValue = "";
  String get getRating => ratingValue;
  set setRatingFun(String value) {
    ratingValue = value;
    print("object >> $ratingValue");
    notifyListeners();
  }

//rating api

  Future<void> SubmitProviderReview(BuildContext context) async {
    final authCode = StorageService.getString("authCode") ?? "1";
    print("proverId >> ${provierId.toString()}");
    print("serviceId >> ${serviceId.toString()}");
    print("rating >> ${ratingValue.toString()}");
    print("_feedback :${_feedback.toString()}");
    isLoading = true;
    notifyListeners();
    try {
      final params = {
        'provider_id': provierId.toString(),
        'service_id': serviceId.toString(),
        'rating': ratingValue.toString(),
        'review': _feedback.toString(),
      };
      final response = await apiApi().SubmitProviderReview(params);
      print(response);
      if (response['status'] == "OK") {
        Twl.navigateBack();
        _feedback = "";
        isLoading = false;
        notifyListeners();
        // Assuming the response contains a URL for the profile image
      }
      if (response['status'] == "NOK") {
        // Twl.showErrorSnackbar("${response['error']}");
        // isLoading = false;
        // notifyListeners();
        // Show error dialog
        showDialog(
            barrierDismissible: false,
            context: context, // Make sure you pass context correctly
            builder: (BuildContext context) {
              return AlertDialog(
                title: const Text('Alert'),
                content: Text(response['error'] ?? 'Something went wrong'),
                actions: [
                  TextButton(
                    child: const Text('OK'),
                    onPressed: () {
                      isLoading = false;
                      notifyListeners();
                      Navigator.of(context).pop(); // Close the dialog
                    },
                  ),
                ],
              );
            });
        isLoading = false;
        notifyListeners();
      }
    } catch (e) {
      print('Error: $e');
    }
  }
}
