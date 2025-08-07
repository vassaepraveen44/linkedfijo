import 'package:flutter/material.dart';

class HireFilterProvider extends ChangeNotifier {
  String selectedCategory = 'Freshers';
  String selectedOption = '';
  Map<String, List<String>> filterOptions = {
    'Freshers': [
      'All',
      'Last 24 hours',
      'Last 3 days',
      'Last 5 days',
      'Last 7 days',
    ],
    'Distance / Location': [
      '0-5 km',
      '10-20 km',
      'Last 3 days',
      '50+ km',
      'custom'
    ],
    'Salary Expectation': [],
    'Work mode': [
      'Remote (Work from Home)',
      'On-site (Office-based)',
      'Hybrid (Mix of remote & on-site)',
      'Field Work (Travel-based)',
      'Flexible (optional)'
    ],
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
    'Work shift': [
      'Day Shift',
      'Night Shift',
      'Rotational Shift',
      'Flexible Hours',
      'Weekend Shift',
      'Split Shift (optional)'
    ],
    'Department/function': [
      'Human Resources',
      'Marketing',
      'Sales',
      'IT / Technical',
      'Finance',
      'Customer Service',
      'Operations',
      'Legal',
      'Product Management',
      'Project Management',
      'Research and Development',
      'Design / Creative',
      'Engineering',
      'Logistics',
      'Other '
    ],
    'Experience Level': [
      'Entry Level(0-1)',
      ' Mid Level(2-5)',
      'Senior Level(5-10)',
      'Expert / Leadership(10+)'
    ],
    'Education Level': [
      'No Formal Education',
      'High School / Intermediate',
      'Diploma / Vocational Training',
      'Undergraduate',
      'Postgraduate',
      'Doctorate / PhD'
    ],

    // Add more categories here
  };

  void selectCategory(String category) {
    selectedCategory = category;
    selectedOption = ''; // Reset selection on category change
    notifyListeners();
  }

  void selectOption(String option) {
    selectedOption = option;
    notifyListeners();
  }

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
}
