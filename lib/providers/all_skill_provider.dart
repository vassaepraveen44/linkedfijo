import 'package:flutter/material.dart';
import '../apiServices/apiApi.dart';
import '../components/loaders/shimmer_loading.dart';

class AllSkillProvider extends ChangeNotifier {
  final List<int> _selectedSkillIds = [];

  /// Read‑only view of selected IDs
  List<int> get selectedSkillIds => List.unmodifiable(_selectedSkillIds);

  /// Replace entire selection
  void setSelectedSkillIds(List<int> ids) {
    final uniqueIds = ids.toSet().toList(); // remove duplicates
    _selectedSkillIds
      ..clear()
      ..addAll(uniqueIds);
    notifyListeners();
  }

  /// Toggle one ID on/off
  void toggleSkillId(int id) {
    if (_selectedSkillIds.contains(id)) {
      _selectedSkillIds.remove(id);
    } else {
      _selectedSkillIds.add(id);
    }
    print("skills ids == $_selectedSkillIds");
    notifyListeners();
  }

  String _id = '';
  String get getserviceid => _id;

  set serviceIdFun(String value) {
    _id = value;
    print("setting skill id>>>> $_id");
    notifyListeners();
  }

  // skill api
  bool _isLoading = false;
  bool get getLoading => _isLoading;
  set skillLoadFun(bool val) {
    _isLoading = val;
    notifyListeners();
  }

  var skillCategoryList;

  get getSkillCategoryList => skillCategoryList;
  Future<void> GetSkillsByServiceCategory() async {
    try {
      final params = {
        "service_id": _id,
      };
      final response = await apiApi().GetSkillsByServiceCategory(params);

      if (response['status'] == "OK") {
        skillCategoryList = response['details'];
        print("response >> $response");
      }
      if (response['status'] == "NOK") {
        skillCategoryList = [];
        print("response >> $response");
        print("NOKKK");
        CustomSnackbar(
          title: 'Error',
          message: response['error'],
          backgroundColor: Colors.red,
          colorText: Colors.white,
        );
      }
      _isLoading = false;
      notifyListeners();
    } catch (e) {
      print('Error: $e');
    }
  }

  //----------- optional

  /// All custom skills the user has added
  final List<String> _customSkills = [];

  /// Which of those custom skills (plus any pre‑loaded ones) are currently selected
  final List<String> _selectedSkills = [];

  List<String> get customSkills => List.unmodifiable(_customSkills);
  List<String> get selectedSkills => List.unmodifiable(_selectedSkills);

  /// User typed in a new skill and hit Add
  void addCustomSkill(String skill) {
    if (skill.trim().isEmpty) return;
    if (!_customSkills.contains(skill)) {
      _customSkills.add(skill);

      notifyListeners();
    }
    // auto‑select it when you add:
    toggleSkill(skill);
  }

  /// Toggles a skill in/out of the selected list
  void toggleSkill(String skill) {
    if (_selectedSkills.contains(skill)) {
      _selectedSkills.remove(skill);
    } else {
      _selectedSkills.add(skill);
    }
    print("other skills $_selectedSkills");
    notifyListeners();
  }

  /// “Submit” time: read out as a JSON array of strings
  List<String> getSkillsForApi() => List.from(_selectedSkills);
}
