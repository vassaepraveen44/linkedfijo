import 'package:flutter/material.dart';

import '../apiServices/apiApi.dart';
import '../components/loaders/shimmer_loading.dart';

class QuickServicesFavouritesProvider extends ChangeNotifier {
  bool _isLoading = false;
  bool get getLoading => _isLoading;
  List<dynamic> quickServiceFavsList = [];

  // Update getters to return empty list if null
  List<dynamic> get getquickServiceFavList => quickServiceFavsList ?? [];

  Future<void> GetFavoriteCategories() async {
    print("favortiessss>>>>");
    _isLoading = true;
    notifyListeners();
    try {
      final response = await apiApi().GetFavoriteCategories();
      print(response);
      if (response['status'] == "OK") {
        print(response);
        // Assuming the response contains a URL for the profile image
        quickServiceFavsList = response['details'];
        print("response favvv >> $quickServiceFavsList");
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
