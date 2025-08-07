import 'package:diamond_node_slider/diamond_node_slider.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'package:sizer/sizer.dart';

import '../../../apiServices/apiApi.dart';
import '../../../components/text/text_widget.dart';
import '../../../constants/image_constants.dart';
import '../../../constants/theme_constants.dart';
import '../../../utils/helpers/twl.dart';

class FindJobSearchProvider extends ChangeNotifier {
  String selectedCategory = 'Freshers';
  String selectedOption = '';
  Map<String, List<String>> filterOptions = {
    'Freshers': [
      'All',
      'Last 24 hours',
      'Last 3 days',
      'Last 5 days',
      'Last 1 week',
    ],
    'Location': [],
    'Skills': [],
    'Work mode': ['Remote', 'On-site', 'Hybrid', 'Field Work', 'Flexible'],
    'Work type': [
      'Full-time',
      'Part-time',
      'Contract',
      'Internship',
      'Freelance',
      'Temporary',
      'Volunteer',
      'Project-based',
    ],
    //gender

    // Add more categories here
  };

  // Add this to store selected skills
  List<String> selectedSkills = [];

  // 🟦 Add this to update a filter category (e.g., Skills, Location, etc.)
  void updateFilter(String key, String value) {
    selectedFilters[key] = value;
    notifyListeners();
  }

  // 🟦 Add this to track selected skill IDs
  void setSelectedSkills(List<String> skillIds) {
    selectedSkills = skillIds;
    updateFilter('Skills', skillIds.join(', ')); // Optional: update filters map
    notifyListeners();
  }

  // Optional: remove a specific filter

  // Optional getter for UI
  Map<String, String> get getSelectedFilters => selectedFilters;

  // Getters
  void selectOption(String option) {
    selectedOption = option;
    // Update selected filters when an option is selected
    if (selectedCategory != 'Salary') {
      selectedFilters[selectedCategory] = option;
    } else {
      selectedFilters[selectedCategory] = '₹$_minSalary - ₹$_maxSalary';
    }
    notifyListeners();
  }

  void clearFilters() {
    selectedFilters.clear();
    selectedOption = "";
    notifyListeners();
  }

  // Add method to remove filter
  final Map<String, String> selectedFilters = {};

  // Add a List to maintain category order
  final List<String> categoryOrder = [
    'Freshers',
    'Location',
    'Skills',
    'Work mode',
    'Work type',
  ];
  void removeFilter(String category) {
    selectedFilters.remove(category);
    if (category == selectedCategory) {
      selectedOption = '';
      selectedFilters.remove(category);
      if (category == 'Skills') selectedFilters.clear();
    }
    notifyListeners();
  }

  void selectCategory(String category) {
    selectedCategory = category;
    selectedOption = ''; // Reset selection on category change
    notifyListeners();
  }

  // void selectOption(String option) {
  //   selectedOption = option;
  //   notifyListeners();
  // }

  List<String> get currentOptions => filterOptions[selectedCategory] ?? [];

//slider  side
  double _minSalary = 23000;
  double _maxSalary = 100000;

  double get minSalary => _minSalary;
  double get maxSalary => _maxSalary;

  void setMinSalary(double value) {
    _minSalary = value;
    notifyListeners();
  }

  void setMaxSalary(double value) {
    _maxSalary = value;
    notifyListeners();
  }

// filter api
  bool _isLoading = false;
  bool get getloading => _isLoading;

  String _freshness = '';
  String get freshness => _freshness;
  set freshnessFun(String value) {
    _freshness = value;
    print('Freshness set to: $_freshness');
    notifyListeners();
  }

  String _workType = '';
  String get workType => _workType;
  set workTypeFun(String value) {
    _workType = value;
    print('Work Type set to: $_workType');
    notifyListeners();
  }

  String _workMode = '';
  String get workMode => _workMode;
  set workModeFun(String value) {
    _workMode = value;
    print('Work Mode set to: $_workMode');
    notifyListeners();
  }

  String _location = '';
  String get location => _location;
  set locationFun(String value) {
    _location = value;
    print('Location set to: $_location');
    notifyListeners();
  }

  var _jobServiceproviders;
  get getjobServiceproviders => _jobServiceproviders;

  set serviceproviderFun(value) {
    _jobServiceproviders = value;
    notifyListeners();
  }

  Future<void> HomeJobListingsFilter() async {
    print("loaction >>> $_location");
    print("workmode>> $_freshness");
    print("worktype : >> $_workType");
    print("work mode >> : $_workMode");
    _isLoading = true;
    notifyListeners();

    try {
      final params = {
        'location': _location,
        'work_mode': _workMode,
        'work_type': _workType,
        'freshness': _freshness,
      };
      final response = await apiApi().HomeJobListingsFilter(params);
      print(response);
      if (response['status'] == "OK") {
        _jobServiceproviders = await response['jobs'];
        _isLoading = false;
        notifyListeners();
      } else if (response['status'] == "NOK") {
        _jobServiceproviders = await [];
        Twl.showErrorSnackbar("${response['error']}");
        _isLoading = false;
        notifyListeners();
      }
    } catch (e) {
      print('Error: $e');
    }
  }
}
