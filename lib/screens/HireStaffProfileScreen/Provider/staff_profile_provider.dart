import 'package:flutter/material.dart';

class StaffProfileProvider extends ChangeNotifier {
  List<String> companyHireList = ['Company', 'Restaurant', 'Sports', 'College'];
  String companyHire = '';

  void setHireTypeRes(String type) {
    companyHire = type;
    notifyListeners();
  }

  //company name
  String _companyName = "";
  String get companyName => _companyName;
  set setCompanyName(String value) {
    _companyName = value;
    notifyListeners();
  }

  //industry type
  String _industrytype = "";
  String get industrytype => _industrytype;
  set setIndustrytype(String value) {
    _industrytype = value;
    notifyListeners();
  }

//loaction type
  String _locationName = "";
  String get locationName => _locationName;
  set setlocationName(String value) {
    _locationName = value;
    notifyListeners();
  }

  //year established
  String _yearEstablished = "";
  String get yearEstablished => _yearEstablished;
  set setYearEstablish(String value) {
    _yearEstablished = value;
    notifyListeners();
  }

  //company Size
  String _companySize = "";
  String get companySize => _companySize;
  set setCompanySize(String value) {
    _companySize = value;
    notifyListeners();
  }

  //about company
  String _companyAbout = "";
  String get companyAbout => _companyAbout;
  set setCompanyAbout(String value) {
    _companyAbout = value;
    notifyListeners();
  }

  //full name
  String _fullName = "";
  String get fullName => _fullName;
  set setFullName(String value) {
    _fullName = value;
    notifyListeners();
  }

// email
  String _emailName = "";
  String get emailName => _emailName;
  set setEmailName(String value) {
    _emailName = value;
    notifyListeners();
  }

// phone number
  String _phoneNumber = "";
  String get phoneNumber => _phoneNumber;
  set setphoneNumber(String value) {
    _phoneNumber = value;
    notifyListeners();
  }
}
