import 'package:flutter/material.dart';

class JobSeekerProvider extends ChangeNotifier {
  int _selectedIndex = 0;
  bool _isPersonalInfoComplete = false;
  bool _isJobPreferencesComplete = false;
  bool _isWorkExperienceComplete = false;

  int get selectedIndex => _selectedIndex;
  bool get isPersonalInfoComplete => _isPersonalInfoComplete;
  bool get isJobPreferencesComplete => _isJobPreferencesComplete;
  bool get isWorkExperienceComplete => _isWorkExperienceComplete;

  void setSelectedIndex(int index) {
    _selectedIndex = index;
    notifyListeners();
  }

  void setPersonalInfoComplete(bool value) {
    _isPersonalInfoComplete = value;
    notifyListeners();
  }

  void setJobPreferencesComplete(bool value) {
    _isJobPreferencesComplete = value;
    notifyListeners();
  }

  void setWorkExperienceComplete(bool value) {
    _isWorkExperienceComplete = value;
    notifyListeners();
  }


//-----
//name
  String name = '';
  String get getName => name;
  set setName(String value) {
    name = value;
    notifyListeners();
  }

  //email
  String email = '';
  String get getEmail => email;
  set setEmail(String value) {
    email = value;

    notifyListeners();
  }

  //date of birth
  String dateOfBirth = '';
  String get getDateOfBirth => dateOfBirth;
  set setDateOfBirth(String value) {
    dateOfBirth = value;
    notifyListeners();
  }

//marital status
  String maritalStatus = '';
  String get getMaritalStatus => maritalStatus;
  set setMaritalStatus(String value) {
    maritalStatus = value;
    notifyListeners();
  }

  //languages known
  String languagesKnown = '';
  String get getLanguagesKnown => languagesKnown;
  set setLanguagesKnown(String value) {
    languagesKnown = value;
    notifyListeners();
  }

  //address
  String address = '';
  String get getAddress => address;
  set setAddress(String value) {
    address = value;
    notifyListeners();
  }

  //--- job prefrences
  String preferredLocation = '';
  String get getPreferredLocation => preferredLocation;
  set setPreferredLocation(String value) {
    preferredLocation = value;
    notifyListeners();
  }

//----job employemnet
  String preferredEmploymentType = '';
  String get getPreferredEmploymentType => preferredEmploymentType;
  set setPreferredEmploymentType(String value) {
    preferredEmploymentType = value;
    notifyListeners();
  }

  //preferred job type
  String preferredJobType = '';
  String get getPreferredJobType => preferredJobType;
  set setPreferredJobType(String value) {
    preferredJobType = value;
    notifyListeners();
  }

  //-- prefered shift
  String preferredShift = '';
  String get getPreferredShift => preferredShift;
  set setPreferredShift(String value) {
    preferredShift = value;
    notifyListeners();
  }

  //-- avaliability
  String availability = '';
  String get getAvailability => availability;

  set setAvailability(String value) {
    availability = value;
    notifyListeners();
  }


  //------------------ work experience ------------------//
  //Total Work Experience
  String totalWorkExperience = '';
  String get getTotalWorkExperience => totalWorkExperience;
  set setTotalWorkExperience(String value) {
    totalWorkExperience = value;
    notifyListeners();
  }

  //Skills
  String skills = '';
  String get getSkills => skills;
  set setSkills(String value) {
    skills = value;
    notifyListeners();
  }

  // eduacation background
  String educationBackground = '';
  String get getEducationBackground => educationBackground;
  set setEducationBackground(String value) {
    educationBackground = value;
    notifyListeners();
  }

  //gradution
  String graduation = '';
  String get getGraduation => graduation;
  set setGraduation(String value) {
    graduation = value;
    notifyListeners();
  }

  //College Name
  String collegeName = '';
  String get getCollegeName => collegeName;
  set setCollegeName(String value) {
    collegeName = value;
    notifyListeners();
  }

  //percentage
  String percentage = '';
  String get getPercentage => percentage;
  set setPercentage(String value) {
    percentage = value;
    notifyListeners();
  }

  //Year of Graduation
  String yearOfGraduation = '';
  String get getYearOfGraduation => yearOfGraduation;
  set setYearOfGraduation(String value) {
    yearOfGraduation = value;
    notifyListeners();
  }
  //Certification
  String certification = '';  
    String get getCertification => certification;
  set setCertification(String value) {
    certification = value;
    notifyListeners();
  }

  //expected salary
  String expectedSalary = '';
  String get getExpectedSalary => expectedSalary; 
  set setExpectedSalary(String value) {
    expectedSalary = value;
    notifyListeners();
  }

}



