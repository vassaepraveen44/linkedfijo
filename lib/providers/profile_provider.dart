import 'package:flutter/material.dart';
import 'package:flutter_starter_kit/apiServices/apiApi.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';

import '../components/loaders/shimmer_loading.dart';
import '../utils/helpers/twl.dart';

class ProfileProvider extends ChangeNotifier {
  ProfileProvider() {
    MyProfile();
  }
  bool _isLoading = false;
  bool get isLoading => _isLoading;

  String _profileImageUrl = '';
  String get profileImageUrl => _profileImageUrl;
  set profileImageUrl(String value) {
    _profileImageUrl = value;
    notifyListeners();
  }

  String _fullName = '';
  String get fullName => _fullName;
  set fullName(String value) {
    _fullName = value;
    notifyListeners();
  }

  TextEditingController emailcontroller = TextEditingController();
  String _email = "";
  String get getemail => _email;
  set emailFun(String value) {
    _email = value;
    print("email $_email");
    notifyListeners();
  }

// gender
  String _gender = '';
  String get gender => _gender;
  set setGenderFun(String value) {
    _gender = value;
    notifyListeners();
  }

//date of birth
  String _dateOfBirth = '';
  String get dateOfBirth => _dateOfBirth;
  set dateOfBirth(String value) {
    _dateOfBirth = value;
    notifyListeners();
  }

  //loaction
  String _location = 'Madhapur, Hyderabad, Telangana, India';
  String get location => _location;
  set location(String value) {
    _location = value;
    notifyListeners();
  }

  var _currentloation;
  get currentlocation => _currentloation;

  getCurrentLocation() async {
    _currentloation = await Twl.getCurrentLocation();
    notifyListeners();
  }

  var summaryList;
  get getSummaryList => summaryList;
  Future<void> MyProfile() async {
    _isLoading = true;
    notifyListeners();
    try {
      final response = await apiApi().MyProfile();

      print(response);
      if (response['status'] == "OK") {
        // Assuming the response contains a URL for the profile image
        profileImageUrl =
            response['details']['user_details']['profile_image'] ?? '';
        fullName = response['details']['user_details']['name'] ?? "";
        _gender = response['details']['user_details']['gender'] ?? "";
        _email = response['details']['user_details']['email'] ?? "";
        dateOfBirth =
            response['details']['user_details']['date_of_birth'] ?? "";
        summaryList = response['details'] ?? "";
        _isLoading = false;
        notifyListeners();
      } else if (response['status'] == "N0K") {
        print("NOKKK1");

        _isLoading = false;
        notifyListeners();
      }
    } catch (e) {
      Twl.showErrorSnackbar("$e");
      print('Error: $e');
    }
  }

//update loaction
  String _lat = '';
  String get lat => _lat;
  set lat(String value) {
    _lat = value;
    notifyListeners();
  }

  String _lng = '';
  String get lng => _lng;
  set lng(String value) {
    _lng = value;
    notifyListeners();
  }

  Future<void> UpdateLocation() async {
    var location = await Twl.getCurrentLocation();
    _isLoading = true;
    notifyListeners();
    try {
      final params = {
        'lng': location['latitude'].toString(),
        'lat': location['longitude'].toString(),
      };
      final response = await apiApi().UpdateLocation(params);
      print(response);
      if (response['status'] == "OK") {
        _isLoading = false;
        notifyListeners();
      } else if (response['status'] == "N0K") {
        Twl.showErrorSnackbar("${response['error']}");
        _isLoading = false;
        notifyListeners();
      }
    } catch (e) {
      print('Error: $e');
    }
  }

  // job prefrence profile

  var jobseekerProfileList;
  get getjobseekerProfileList => jobseekerProfileList;

  // work experience list

  var workexperienceList;
  get getworkexperienceList => workexperienceList;

  // eduaction
  var eduactionDataList;
  get geteduactionDataList => eduactionDataList;
  //skills
  var skillprofileList;
  get getskillsProfieList => skillprofileList;

  //certification
  var _certificateList;
  get getcertificatesList => _certificateList;

  // lanaguage
  var _langaugeList;
  get getlanguageLists => _langaugeList;

  Future<void> ViewJobseekerProfile() async {
    _isLoading = true;
    notifyListeners();
    try {
      Map<String, dynamic> params = {};
      final response = await apiApi().ViewJobseekerProfile(params);
      jobseekerProfileList = [];
      print(response);
      if (response['status'] == "OK") {
        jobseekerProfileList = response['details'];
        workexperienceList = response['details']['work_experience'];
        _isLoading = false;
        notifyListeners();
        eduactionDataList = response['details']['education'];
        _isLoading = false;
        notifyListeners();
        skillprofileList = response['details']['skills_combined'];
        _isLoading = false;
        notifyListeners();
        _certificateList = response['details']['certificates'];

        notifyListeners();
        _langaugeList = response['details']['languages'];

        print("job seeker profile >> $response");
        _isLoading = false;
        notifyListeners();
      } else if (response['status'] == "N0K") {
        Twl.showErrorSnackbar("${response['error']}");
        _isLoading = false;
        notifyListeners();
      }
    } catch (e) {
      print('Error: $e');
    }
  }

  String _selectedStatus = 'Set your job search status';

  String get selectedStatus => _selectedStatus;

  void setStatus(String status) {
    _selectedStatus = status;
    notifyListeners();
  }
}
