import 'package:flutter/material.dart';
import 'package:flutter_starter_kit/providers/find_job_catgories_provider.dart';
import 'package:flutter_starter_kit/screens/ServicesScreen/Providers/Top_location_provider.dart';
import 'package:provider/provider.dart';
import '../apiServices/apiApi.dart';
import '../utils/helpers/twl.dart';
import 'quick_services_categories_provider.dart';

class ServiceListProvider extends ChangeNotifier {
  bool _isLoading = false;
  bool get isLoading => _isLoading;

  var _serviceId = "";
  get getServiceId => _serviceId;

  set setServiceIdFun(id) {
    _serviceId = id;
    print("selected Service id>>>  $_serviceId");
    notifyListeners();
  }

  var _serviceproviders;
  get ServiceProviders => _serviceproviders;

  set serviceprovider(value) {
    _serviceproviders = value;
    notifyListeners();
  }

  String _skillsId = "";
  String get skillsid => _skillsId;
  set setskillId(String val) {
    _skillsId = val;
    print("selected skill id >>>>>> $_skillsId");
    notifyListeners();
  }

  String _language = "";
  String get language => _language;
  set setlanguage(String value) {
    _language = value;
    print("settting selected language >> $_language");
    notifyListeners();
  }

  String _rating = "";
  String get rating => _rating;
  set setrating(String value) {
    _rating = value;
    print("settting selected rating >> $_rating");
    notifyListeners();
  }

  String _paymentModes = "";
  String get paymentModes => _paymentModes;
  set setpaymentModes(String value) {
    _paymentModes = value;
    print("settting selected payment modes >> $_paymentModes");
    notifyListeners();
  }

  String _gender = "";
  String get gender => _gender;
  set setgender(String value) {
    _gender = value;
    print("settting selected gender >> $_gender");
    notifyListeners();
  }

  String _search = "";
  String get search => _search;
  set setsearch(String value) {
    _search = value;
    notifyListeners();
  }

  String _exp = "";
  String get exp => _exp;
  set setexp(String value) {
    _exp = value;
    print("settinng selected exp >>>>>$_exp");
    notifyListeners();
  }

  // service near by list
  Future<void> GetNearbyServiceProviders() async {
    var location = await Twl.getCurrentLocation();
    _isLoading = true;
    notifyListeners();
    try {
      final params = {
        'service_id': _serviceId.toString(),
        'latitude': location['latitude'].toString(),
        'longitude': location['longitude'].toString(),
        "search": _search.toString()
      };
      final response = await apiApi().GetNearbyServiceProviders(params);
      print(response);
      if (response['status'] == "OK") {
        serviceprovider = await response['providers'];
        _isLoading = false;
        notifyListeners();
      } else if (response['status'] == "NOK") {
        serviceprovider = await [];
        // Twl.showErrorSnackbar("${response['error']}");
        _isLoading = false;
        notifyListeners();
      }
    } catch (e) {
      print('Error: $e');
    }
  }

// service near by list
  Future<void> GetNearbyServiceProviderswithFilter(BuildContext context) async {
    final latLocation = context.read<TopLoactionProvider>().latitude;
    final longLocation = context.read<TopLoactionProvider>().longitude;
    print("latLocation : $latLocation");
    print("longLocation : $longLocation");

    _isLoading = true;
    notifyListeners();
    try {
      final params = {
        'service_id': _serviceId.toString(),
        'latitude': latLocation.toString(),
        'longitude': longLocation.toString(),
        "skills": _skillsId.toString(),
        "experience_range": _exp.toString(),
        "languages": _language.toLowerCase(),
        "payment_modes": _paymentModes.toLowerCase(),
        "gender": _gender.toString(),
        "rating": rating.toString()
      };
      final response = await apiApi().GetNearbyServiceProviders(params);
      print(response);
      if (response['status'] == "OK") {
        serviceprovider = await response['providers'];
        _isLoading = false;
        notifyListeners();
      } else if (response['status'] == "NOK") {
        serviceprovider = await [];
        Twl.showErrorSnackbar("${response['error']}");
        _isLoading = false;
        notifyListeners();
      }
    } catch (e) {
      print('Error: $e');
    }
  }

//---------- Home search -------------
  // String title = "";
  // String get getTitle => title;
  // void setTitle(String? val) {
  //   title = val ?? "";
  //   print("search service >> $title");
  //   // _currentPage = 1; // Reset to first page when searching

  // }
  // void homesearchFun(String value) {
  //   _homesearch = value;
  //   print("home search :>> $_homesearch");
  //    serviceCategoryList = []; // Clear existing list
  //   notifyListeners();
  // context.read<QuickServicesCategoriesProvider>().getAllServiceCategories();
  //   notifyListeners();
  // }
  String _homesearch = '';
  String get homesearch => _homesearch;

  // void homesearchFun(String value, BuildContext context) {
  //   _homesearch = value;
  //   print("home search :>> $_homesearch");
  //   Provider.of<QuickServicesCategoriesProvider>(context, listen: false)
  //       .serviceCategoryList = []; // Clear existing list
  //   Provider.of<FindJobCatgoriesProvider>(context, listen: false)
  //       .findJobCategoryList = [];
  //   print("home search :>> $_homesearch");
  //   notifyListeners();
  //   Provider.of<QuickServicesCategoriesProvider>(context, listen: false)
  //       .getAllServiceCategories();

  //   Provider.of<FindJobCatgoriesProvider>(context, listen: false)
  //       .fetchCategories(context: context);
  // }
  void homesearchFun(String value, BuildContext context) {
    _homesearch = value.trim(); // Optional: trim whitespace
    print("Home search: $_homesearch");

    // Clear previous data
    final quickServicesProvider =
        Provider.of<QuickServicesCategoriesProvider>(context, listen: false);
    final findJobProvider =
        Provider.of<FindJobCatgoriesProvider>(context, listen: false);

    quickServicesProvider.serviceCategoryList = [];
    findJobProvider.findJobCategoryList = [];

    notifyListeners();

    if (_homesearch.isNotEmpty) {
      // Call both if search is empty (default behavior)
      quickServicesProvider.getAllServiceCategories();
      findJobProvider.fetchCategories(context: context);
    } else if (_homesearch.toLowerCase().contains("job")) {
      // If search contains keyword 'job', fetch job-related categories
      findJobProvider.fetchCategories(context: context);
    } else {
      // Otherwise, assume it's a service-related search
      quickServicesProvider.getAllServiceCategories();
    }
  }

  Future<void> HomeSearch() async {
    _isLoading = true;
    notifyListeners();
    try {
      final params = {
        'latitude': "17.44167",
        'longitude': "78.39167",
        'search': _homesearch.toString(),
      };
      final response = await apiApi().HomeSearch(params);
      print(response);
      if (response['status'] == "OK") {
        _isLoading = false;
        notifyListeners();
      } else if (response['status'] == "NOK") {
        // Twl.showErrorSnackbar("${response['error']}");
        _isLoading = false;
        notifyListeners();
      }
    } catch (e) {
      print('Error: $e');
    }
  }

// toggle favourite api ---

  bool iswishlist = false;

  Future<void> ToggleFavoriteCategory() async {
    print("service&categoryId ${_serviceId.toString()}");
    _isLoading = true;
    notifyListeners();
    try {
      final params = {
        'category_id': _serviceId.toString(),
      };
      final response = await apiApi().ToggleFavoriteCategory(params);
      if (response['status'] == "OK") {
        iswishlist = response['wishlisted'];

        _isLoading = false;
        notifyListeners();
      } else if (response['status'] == "NOK") {
        // Twl.showErrorSnackbar("${response['error']}");
        _isLoading = false;
        notifyListeners();
      }

      print(response);
    } catch (e) {
      print('Error: $e');
    }
  }
}
