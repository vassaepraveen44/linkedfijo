import 'package:flutter/material.dart';

class HomeTutorProvider extends ChangeNotifier {
//name enter
  String _enterName = "";
  String get enterName => _enterName;
  set enterNameFun(String value) {
    _enterName = value;
    notifyListeners();
  }

  //laoction
  String _enterlocation = "";
  String get enterlocation => _enterlocation;
  set enterlocationFun(String val) {
    _enterlocation = val;
    notifyListeners();
  }

  //subjects
  String _enterSubjects = "";
  String get enterSubjects => _enterSubjects;
  set enterSubjectsFun(String val) {
    _enterSubjects = val;
    notifyListeners();
  }

  //timngs
  String _enterTimings = "";
  String get enterTimings => _enterTimings;
  set enterTimingsFun(String val) {
    _enterTimings = val;
    notifyListeners();
  }

  //grade list
  List<String> gradeLevelList = ['1', '2', '3', '4'];
  String gradelevelType = '';

  void setgradeTypeRes(String type) {
    gradelevelType = type;
    notifyListeners();
  }

  //mode
  List<String> modesDataList = [
    'Home visits',
    'Online tutoring (based on preference'
  ];
  String modesType = '';

  void setModeTypeRes(String type) {
    modesType = type;
    notifyListeners();
  }
}
