import 'package:flutter/material.dart';
import 'package:flutter_starter_kit/apiServices/apiApi.dart';

import '../components/loaders/shimmer_loading.dart';
import '../utils/helpers/twl.dart';

class QuickServicesCategoriesProvider extends ChangeNotifier {
  TextEditingController searchFeildController = TextEditingController();
// search
  String title = "";
  String get getTitle => title;
  void setTitle(String? val) {
    title = val ?? "";
    print("search service >> $title");
    // _currentPage = 1; // Reset to first page when searching
    serviceCategoryList = []; // Clear existing list
    notifyListeners();
    getAllServiceCategories();
  }

  void clearSearchResults() {
    serviceCategoryList = []; // or however you're storing filtered results
    notifyListeners();
  }

  bool _isLoading = false;
  bool get getLoading => _isLoading;

  var serviceCategoryList;

  get getServiceCategoryList => serviceCategoryList;

  Future<void> getAllServiceCategories() async {
    print("search title name :$title");
    // Guard: only fetch if list is null or empty
    if (serviceCategoryList != null && serviceCategoryList!.isNotEmpty) {
      return;
    }
    _isLoading = true;
    notifyListeners();
    try {
      final params = {
        "search": title,
      };
      final response = await apiApi().GetAllServiceCategories(params);
      if (response['status'] == "OK") {
        serviceCategoryList = response['details'];
        print("response >> $response");
      }
      if (response['status'] == "NOK") {
        serviceCategoryList = [];
        print("response >> $response");
        print("NOKKK");
        // CustomSnackbar(
        //   title: 'Error',
        //   message: response['error'],
        //   backgroundColor: Colors.red,
        //   colorText: Colors.white,
        // );
      }
      _isLoading = false;
      notifyListeners();
    } catch (e) {
      _isLoading = false;
      notifyListeners();
      print('Error: $e');
    }
  }

  // banners
  List<dynamic> quickServiceBannersList = [];

  // Update getters to return empty list if null
  List<dynamic> get getquickServiceBannersList => quickServiceBannersList ?? [];
  Future<void> getBannersQuickService(BuildContext context) async {
    if (quickServiceBannersList != null && quickServiceBannersList.isNotEmpty) {
      return;
    }
    _isLoading = true;
    notifyListeners();
    try {
      final params = {
        'type': "quick_service",
      };
      final response = await apiApi().GetBannersBasedOnType(params);

      print(response);
      if (response['status'] == "OK") {
        // Assuming the response contains a URL for the profile image
        quickServiceBannersList = response['details'];
        print("response >> $quickServiceBannersList");
        _isLoading = false;
        notifyListeners();
      } else if (response['status'] == "N0K") {
        print("NOKKK1");
        // CustomSnackbar(
        //   title: 'Error',
        //   message: response['error'],
        //   backgroundColor: Colors.red,
        //   colorText: Colors.white,
        // );
        _isLoading = false;
        notifyListeners();
      }
    } catch (e) {
      print('Error: $e');
      CustomSnackbar(
        title: 'Error',
        message: "$e",
        backgroundColor: Colors.red,
        colorText: Colors.white,
      );
    }
  }

// top services api
  List<dynamic> topServicesList = [];

  // Update getters to return empty list if null
  List<dynamic> get gettopServicesList => topServicesList ?? [];

  Future<void> GetAllTopServiceCategories() async {
    _isLoading = true;
    notifyListeners();
    try {
      final params = {
        'type': "top",
      };
      final response = await apiApi().GetTopServiceCategories(params);
      // print(response);
      if (response['status'] == "OK") {
        // Assuming the response contains a URL for the profile image
        topServicesList = response['details'];
        // print(" top services response >> $topServicesList");
        _isLoading = false;
        notifyListeners();
      } else if (response['status'] == "N0K") {
        print("NOKKK1");
        Twl.showSnackbar(response['error']);
        _isLoading = false;
        notifyListeners();
      }
    } catch (e) {
      print('Error: $e');
    }
  }

//most used services
  List<dynamic> mostUsedServicesList = [];

  // Update getters to return empty list if null
  List<dynamic> get getMostUsedServicesList => mostUsedServicesList ?? [];

  Future<void> GetMostServiceCategories() async {
    _isLoading = true;
    notifyListeners();
    try {
      final params = {
        'type': "most_used",
      };
      final response = await apiApi().GetMostUsedServiceCategories(params);
      print(response);
      if (response['status'] == "OK") {
        // Assuming the response contains a URL for the profile image
        mostUsedServicesList = response['details'];
        print(" top services response >> $mostUsedServicesList");
        _isLoading = false;
        notifyListeners();
      } else if (response['status'] == "N0K") {
        print("NOKKK1");
        Twl.showSnackbar(response['error']);
        _isLoading = false;
        notifyListeners();
      }
    } catch (e) {
      print('Error: $e');
    }
  }

// most used and unleash beautuy & homefixes & home applinaces

  List<dynamic> groupedServicesList = [];

  // Update getters to return empty list if null
  List<dynamic> get getgroupedServicesList => groupedServicesList ?? [];

  Future<void> GroupedServiceCategories() async {
    print("GroupedServiceCategories called");
    _isLoading = true;
    notifyListeners();
    try {
      final response = await apiApi().GroupedServiceCategories();
      print(response);
      if (response['status'] == "OK") {
        groupedServicesList = response['details'];
        print(" Groupeddddd response >> $groupedServicesList");
        _isLoading = false;
        notifyListeners();
      } else if (response['status'] == "N0K") {
        print("NOKKK1");
        Twl.showSnackbar(response['error']);
        _isLoading = false;
        notifyListeners();
      }
    } catch (e) {
      print('Error: $e');
    }
  }
}
