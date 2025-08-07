import 'package:flutter/material.dart';
import 'package:flutter_starter_kit/utils/helpers/twl.dart';
import '../../../apiServices/apiApi.dart';

class FilterProvider extends ChangeNotifier {
  // filter options for static categories
  Map<String, List<String>> filterOptions = {
    'Skills': [],
    'Experience': ['1-2 years', '2-3 years', '3-5 years', '5+ years'],
    'Languages': ['english', 'telugu', 'Hindi'],
    'Payment Modes': ['cash', 'upi', 'credit card'],
    'Gender': ['male', 'female', 'others'],
    'Distance': [],
    'Rating': ['2-3 Ratings', '3-4 Ratings', '4-5 Ratings'],
  };

  // separate map to store corresponding IDs for skills
  Map<String, List<dynamic>> filterOptionIds = {
    'Skills': [],
  }; // separate map to store corresponding IDs for skills

  // Map<String, String> filterOptionIds = {
  //   'Skills': "",
  // };

  String _skillsId = "";
  String get skillsid => _skillsId;
  set skillIdFun(String val) {
    _skillsId = val;
    print("service id >>>>>> $_skillsId");
    notifyListeners();
  }

  String? _selectedCategory;
  String? _selectedOption;
  final Map<String, String> _selectedFilters = {};

  // Add categoryOrder list
  final List<String> _categoryOrder = [
    'Skills',
    'Experience',
    'Languages',
    'Payment Modes',
    'Gender',
    'Distance',
    'Rating',
  ];

  // Getters
  String? get selectedCategory => _selectedCategory;
  String? get selectedOption => _selectedOption;
  List<String> get currentOptions =>
      _selectedCategory != null ? filterOptions[_selectedCategory]! : [];
  Map<String, String> get selectedFilters => _selectedFilters;
  List<String> get categoryOrder => _categoryOrder;

  void selectCategory(String category) {
    _selectedCategory = category;
    _selectedOption = _selectedFilters[category];
    notifyListeners();
  }

  void selectOption(String option) {
    if (_selectedCategory != null) {
      _selectedOption = option;
      _selectedFilters[_selectedCategory!] = option;
      // if selecting a skill, also store its corresponding ID
      if (_selectedCategory == 'Skills') {
        final idx = filterOptions['Skills']!.indexOf(option);
        if (idx != -1 && idx < filterOptionIds['Skills']!.length) {
          // update skillsId setter
          // skillIdFun(filterOptionIds['Skills']![idx]);
        }
      }
      notifyListeners();
    }
  }

  void removeFilter(String category) {
    _selectedFilters.remove(category);
    if (_selectedCategory == category) {
      _selectedOption = null;
    }
    notifyListeners();
  }

  void clearFilters() {
    _selectedFilters.clear();
    _selectedOption = null;
    notifyListeners();
  }

  bool _isLoading = false;
  bool get getLoading => _isLoading;
  set skillLoadFun(bool val) {
    _isLoading = val;
    notifyListeners();
  }

  // API response storage
  List<dynamic> skillCategoryList = [];

  Future<void> GetSkillsByServiceCategory() async {
    print("service ID : ${_skillsId.toString()}");
    skillLoadFun = true;
    try {
      final params = {
        "service_id": _skillsId.toString(),
      };
      final response = await apiApi().GetSkillsByServiceCategory(params);

      if (response['status'] == "OK") {
        skillCategoryList = response['details'];
        // populate the names and IDs into filterOptions
        filterOptions['Skills'] =
            skillCategoryList.map<String>((e) => e['name'].toString()).toList();
        filterOptionIds['Skills'] =
            skillCategoryList.map<String>((e) => e['id'].toString()).toList();
      } else {
        // handle NOK response
        skillCategoryList = [];
        filterOptions['Skills'] = [];
        filterOptionIds['Skills'] = [];
        Twl.showSnackbar(response['error']);
      }
    } catch (e) {
      print('Error: $e');
    } finally {
      skillLoadFun = false;
    }
  }

  //slider  side
  // start with, say, 0 km to 100 km range:
  double _minDistance = 0;
  double _maxDistance = 100;

  // getters
  double get minDistance => _minDistance;
  double get maxDistance => _maxDistance;

  // setters
  void setMinDistance(double value) {
    _minDistance = value;
    notifyListeners();
  }

  void setMaxDistance(double value) {
    _maxDistance = value;
    notifyListeners();
  }

// near by services
  var _serviceproviders;
  get ServiceProviders => _serviceproviders;

  set serviceprovider(value) {
    _serviceproviders = value;
    notifyListeners();
  }

// // service near by list
//   Future<void> GetNearbyServiceProviders() async {
//     _isLoading = true;
//     notifyListeners();
//     try {
//       final params = {
//         'service_id': _skillsId.toString(),
//         'latitude': "17.44167",
//         'longitude': "78.39167",
//         "skills": "Database Administrator",
//         "Service": "Electrian",
//         "experience_range": "1-2",
//         "languages": "telugu",
//         "payment_modes": "Cash",
//         "gender": "Male",
//         "search": "ac"
//       };
//       final response = await apiApi().GetNearbyServiceProviders(params);
//       print(response);
//       if (response['status'] == "OK") {
//         serviceprovider = await response['providers'];
//         _isLoading = false;
//         notifyListeners();
//       } else if (response['status'] == "NOK") {
//         serviceprovider = await [];
//         Twl.showErrorSnackbar("${response['error']}");
//         _isLoading = false;
//         notifyListeners();
//       }
//     } catch (e) {
//       print('Error: $e');
//     }
//   }
}
