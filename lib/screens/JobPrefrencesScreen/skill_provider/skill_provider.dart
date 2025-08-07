import 'package:flutter/material.dart';
import 'package:multi_dropdown/multi_dropdown.dart';

import '../../../apiServices/apiApi.dart';
import '../../../utils/helpers/twl.dart';
import '../components/skills_component.dart';

class SkillProvider with ChangeNotifier {
  bool isSkillReq = false;

  void setSkillReq() {
    isSkillReq = !isSkillReq;
    notifyListeners();
  }

  String _optionalSkills = "";
  String get getoptionalSkills => _optionalSkills;
  set OptionalSKillFun(String val) {
    _optionalSkills = val;
    print("optional skills = > $_optionalSkills");
    notifyListeners();
  }

  final int maxSkills = 10;

  final List<ValueItem> allSkills = [
    ValueItem(label: 'Telesales', value: 'Telesales'),
    ValueItem(
        label: 'Telesales/telemarketing', value: 'Telesales/telemarketing'),
    ValueItem(label: 'communication', value: 'communication'),
    ValueItem(label: 'Time management', value: 'Time management'),
    ValueItem(label: 'Teamwork', value: 'Teamwork'),
  ];

  List<ValueItem> _selected = [];

  List<ValueItem> get selected => _selected;

  void updateSelected(List<ValueItem> values) {
    if (values.length <= maxSkills) {
      _selected = values;
      notifyListeners();
    }
  }

  void toggleSuggested(ValueItem item) {
    if (_selected.contains(item)) {
      _selected.remove(item);
    } else {
      if (_selected.length < maxSkills) {
        _selected.add(item);
      }
    }
    notifyListeners();
  }

  bool isSelected(ValueItem item) => _selected.contains(item);

// master skills api
  bool _isloading = false;
  bool get getisloading => _isloading;

  // var _masterSkillsList;
  // get getMasterSkillsList => _masterSkillsList;

  // Future<void> GetSkillsByFindJobCategory() async {
  //   _isloading = true;
  //   notifyListeners();
  //   try {
  //     Map<String, dynamic> params = {};
  //     final response = await apiApi().GetSkillsByFindJobCategory(params);

  //     print(response);
  //     if (response['status'] == "OK") {
  //       _masterSkillsList = response['details'];

  //       print("Skills List: $_masterSkillsList");
  //       _isloading = false;
  //       notifyListeners();
  //       // Assuming the response contains a URL for the profile image
  //     } else if (response['status'] == "N0K") {
  //       _masterSkillsList = [];
  //       _isloading = false;
  //       notifyListeners();
  //       print("NOKKK1");
  //       Twl.showErrorSnackbar("${response['error']}");
  //     }
  //   } catch (e) {
  //     print('Error: $e');
  //   }
  // }

  List<DropdownItem<User>> _masterSkillsList = [];
  List<DropdownItem<User>> get getMasterSkillsList => _masterSkillsList;

  Future<void> GetSkillsByFindJobCategory() async {
    _isloading = true;
    notifyListeners();
    try {
      Map<String, dynamic> params = {};
      final response = await apiApi().GetSkillsByFindJobCategory(params);

      if (response['status'] == "OK") {
        // Convert API response to dropdown items
        print("response skills $response");
        _masterSkillsList = (response['details'] as List).map((item) {
          return DropdownItem<User>(
            label: item['name'] ?? '', // Adjust key name to your API
            value: User(name: item['name'] ?? '', id: item['id']),
          );
        }).toList();
      } else {
        _masterSkillsList = [];
        Twl.showErrorSnackbar("${response['error']}");
      }
    } catch (e) {
      print('Error: $e');
    } finally {
      _isloading = false;
      notifyListeners();
    }
  }

  String _skills = '';
  String get getskills => _skills;
  set skillsFun(String value) {
    _skills = value;
    print("skills idssss >> ${_skills.toString()}");
    notifyListeners();
  }

// skills get save
  Future<void> SaveSkills() async {
    try {
      final params = {
        'skills': _skills.toString(),
        'optional_skills': _optionalSkills,
      };
      final response = await apiApi().SaveSkills(params);
      print(response);
      if (response['status'] == "OK") {
        print(" skills $response");
        Twl.navigateBack();
        Twl.showErrorSnackbar("${response['message']}");
      } else if (response['status'] == "NOK") {
        Twl.showErrorSnackbar("${response['error']}");
      }
    } catch (e) {
      print('Error: $e');
    }
  }
}

class ValueItem {
  final String label;
  final dynamic value;

  ValueItem({required this.label, required this.value});

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is ValueItem &&
          runtimeType == other.runtimeType &&
          value == other.value;

  @override
  int get hashCode => value.hashCode;
}
