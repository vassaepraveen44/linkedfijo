import 'package:flutter/material.dart';

class JobPrefrenceProvider extends ChangeNotifier {
  final GlobalKey<FormState> jobScrollKey = GlobalKey<FormState>();
  bool isJobprefered = false;
  void setJobPrefred() {
    isJobprefered = !isJobprefered;
    notifyListeners();
  }

//--- job role
  String _preferJobRole = "";
  String get preferJobRole => _preferJobRole;
  set preferJobRoleFun(String value) {
    _preferJobRole = value;
    notifyListeners();
  }

//--- jobType
  String _jobtypeName = "";

  String get jobtypeName => _jobtypeName;
  set jobtypeFun(String value) {
    _jobtypeName = value;
    notifyListeners();
  }

  //---- expected salary
  String _expectSalary = "";
  String get expectSalary => _expectSalary;
  set expectedFun(String value) {
    _expectSalary = value;
    notifyListeners();
  }

//---- notice period
  String _noticePeriod = "";
  String get noticePeriod => _noticePeriod;
  set noticePeriodFun(String value) {
    _noticePeriod = value;
    notifyListeners();
  }

// scroll

  void scrollToRefer() {
    Future.delayed(const Duration(milliseconds: 100), () {
      final context = jobScrollKey.currentContext;
      if (context != null) {
        Scrollable.ensureVisible(
          context,
          duration: Duration(milliseconds: 300),
          curve: Curves.easeInOut,
        );
      }
    });
  }
}
