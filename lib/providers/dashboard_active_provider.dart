import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:provider/provider.dart';

import '../apiServices/apiApi.dart';
import '../apiServices/fijoApi.dart';
import '../components/loaders/shimmer_loading.dart';
import '../screens/BottomNavigaionbarScreen/main_bottom_navigation_bar.dart';
import '../utils/helpers/twl.dart';
import 'all_skill_provider.dart';
import 'register_quick_service_provider.dart';

class DashboardActiveProvider extends ChangeNotifier {
  bool isloading = false;

  bool get getloading => isloading;

  List<dynamic> dashBoardActiveList = [];
  List<dynamic> get getDashboardActiveList => dashBoardActiveList;
  List<dynamic> timeandDayActiveList = [];
  List<dynamic> get gettimeandDayActiveList => timeandDayActiveList;

  Future<void> Dashboard() async {
    isloading = true;
    notifyListeners();
    try {
      final params = {
        "status": "active",
      };
      final response = await apiApi().Dashboard(params);
      if (response['status'] == "OK") {
        dashBoardActiveList = response['details']['active_listings'];
        print("active reponse: $response");

        isloading = false;
        notifyListeners();
      } else if (response['status'] == "N0K") {
        dashBoardActiveList = [];
        print("NOKK");
        isloading = false;
        notifyListeners();
      }
      print(response);
    } catch (e) {
      print('Error: $e');
    }
  }

//dashboard Deactive
  List<dynamic> dashBoarddeActiveList = [];
  List<dynamic> get getDashboarddeActiveList => dashBoarddeActiveList;
  Future<void> DashboardDeactive() async {
    isloading = true;
    notifyListeners();
    try {
      final params = {
        "status": "inactive",
      };
      dashBoarddeActiveList = [];
      final response = await apiApi().Dashboard(params);
      if (response['status'] == "OK") {
        dashBoarddeActiveList = response['details']['active_listings'];
        isloading = false;
        notifyListeners();
      } else if (response['status'] == "N0K") {
        dashBoarddeActiveList = [];
        print("NOKK");
        CustomSnackbar(
          title: 'Error',
          message: response['error'],
          backgroundColor: Colors.red,
          colorText: Colors.white,
        );
        isloading = false;
        notifyListeners();
      }
      print(response);
    } catch (e) {
      print('Error: $e');
    }
  }

// toggle

  String _providerServiceId = "";
  String get getproviderServiceId => _providerServiceId;

  set setProviderFun(String value) {
    _providerServiceId = value;
    print("providers id : $_providerServiceId");
    notifyListeners();
  }

  bool isactivecheck = false;
  Future<bool> ToggleProviderStatus() async {
    try {
      final params = {
        'provider_service_id': _providerServiceId,
      };
      final response = await apiApi().ToggleProviderStatus(params);

      if (response['status'] == "OK") {
        print(response);
        final isAvailable = response['details']['is_available'];
        isactivecheck = isAvailable == 1;
        notifyListeners(); // convert int -> bool
        print("status $isactivecheck");

        return true;
      } else {
        Twl.showErrorSnackbar("${response['error']}");
        return false;
      }
    } catch (e) {
      print('Error: $e');
      return false;
    }
  }

// edit details Id set
  String _editDetailsId = "";
  String get getEditDetailsId => _editDetailsId;

  set setEditDetailsId(String value) {
    _editDetailsId = value;
    print("edit details id : $_editDetailsId");
    notifyListeners();
  }

  String _educationName = "";
  String get getEducationName => _educationName;
  set setEducationName(String value) {
    _educationName = value;
    print("education name : $_educationName");
    notifyListeners();
  }

  String _experienceName = "";
  String get getExperienceName => _experienceName;
  set setExperienceName(String value) {
    _experienceName = value;
    print("experience name : $_experienceName");
    notifyListeners();
  }

  String _cityName = "";
  String get getCityName => _cityName;
  set setCityName(String value) {
    _cityName = value;
    print("city name : $_cityName");
    notifyListeners();
  }

  String _areaName = "";
  String get getAreaName => _areaName;
  set setAreaName(String value) {
    _areaName = value;
    print("area name : $_areaName");
    notifyListeners();
  }

  String latitiudeValue = "";
  String get getLatitiudeValue => latitiudeValue;
  set setLatitiudeValue(String value) {
    latitiudeValue = value;
    print("latitiude name : $latitiudeValue");
    notifyListeners();
  }

  String longitudeValue = "";
  String get getLongitudeValue => longitudeValue;
  set setLongitudeValue(String value) {
    longitudeValue = value;
    print("longitude name : $longitudeValue");
    notifyListeners();
  }

  String _serviceName = "";
  String get getServiceName => _serviceName;
  set setServiceName(String value) {
    _serviceName = value;
    print("service name : $_serviceName");
    notifyListeners();
  }

  String _serviceId = "";
  String get getserviceId => _serviceId;
  set setserviceId(String value) {
    _serviceId = value;
    print("service ID : $_serviceId");
    notifyListeners();
  }

  var availbleDaysList;
  get getAvailbleDaysList => availbleDaysList;

  set AvailableDays(value) {
    availbleDaysList = value;
    print("available days list: $availbleDaysList");
    print("available days list length: ${availbleDaysList.length}");
    print(availbleDaysList.runtimeType);
    notifyListeners();
  }

  var AvailableLangaugeList;
  get getAvailableLangaugeList => AvailableLangaugeList;
  set AvailableLanguages(value) {
    AvailableLangaugeList = value;
    print("available languages list: $AvailableLangaugeList");
    print("available languages list length: ${AvailableLangaugeList.length}");
    print(AvailableLangaugeList.runtimeType);
    notifyListeners();
  }

  // var skillsList = [];
  // get getSkillsList => skillsList;

  //payment mode
  List<String> selectedPaymentModes = [];

  void togglePaymentMode(String mode) {
    if (selectedPaymentModes.contains(mode)) {
      selectedPaymentModes.remove(mode);
    } else {
      selectedPaymentModes.add(mode);
    }
    print("payment modes: ${selectedPaymentModes}");
    notifyListeners();
  }

  void setSelectedPaymentModes(List<String> modes) {
    selectedPaymentModes = modes;
    notifyListeners();
  }

  // select skills
  // var selectedSkills = [];
  // get getSelectedSkills => selectedSkills;

  List<dynamic> selectedSkills = []; // from API response
  List<int> selectedSkillIds = []; // store selected skill IDs
  Future<void> GetServiceProviderDetails(BuildContext context) async {
    print("_editDetailsId: ${_editDetailsId.toString()}");
    isloading = true;
    notifyListeners();
    try {
      final params = {
        'provider_service_id': _editDetailsId.toString(),
      };
      final response = await apiApi().GetServiceProviderDetails(params);
      if (response['status'] == "OK") {
        print("gettttresponse: $response");
        _educationName = response['details']['education'] ?? "";
        _experienceName = response['details']['experience'] ?? "";
        _serviceName = response['details']['service'] ?? "";
        _serviceId = response['details']['service_id']?.toString() ?? "";
        selectedSkills = response['details']['skills'] ?? [];
        print("education name: $_educationName");
        print("experience name: $_experienceName");
        print("service name: $selectedSkills");
        _cityName = response['details']['city'] ?? "";
        _areaName = response['details']['area'] ?? "";
        AvailableDays = response['details']['availability_days'] ?? [];

        // selectedSkills = response['details']['skills'] ?? [];

        isloading = false;
        notifyListeners();
        if (availbleDaysList.isNotEmpty) {
          // Use the first day's times for example
          final firstDay = availbleDaysList[0];
          context.read<RegisterQuickServiceProvider>().setInitialTimes(
                start: firstDay['start_time'],
                end: firstDay['end_time'],
              );
          isloading = false;
          notifyListeners();
        }
        AvailableLangaugeList = response['details']['languages'] ?? [];

        isloading = false;
        notifyListeners();

        final paymentModes = response['details']['payment_modes'] ?? [];
        context
            .read<DashboardActiveProvider>()
            .setSelectedPaymentModes(paymentModes.cast<String>());
        isloading = false;
        notifyListeners();

        // selectedSkills = response['details']['skills'] ?? [];

        print("get service provider>>> $response");
      } else if (response['status'] == "N0K") {
        print("NOKK");
        _educationName = "";
        _experienceName = "";
        _cityName = "";

        _areaName = "";
        AvailableDays = [];
        // skillsList = [];
        AvailableLangaugeList = [];
        print("Error: ${response['error']}");

        Twl.showErrorSnackbar("${response['error']}");
        dashBoardActiveList = [];
        isloading = false;
        notifyListeners();
      }
    } catch (e) {
      print('Error: $e');
    }
  }

  // update service provider

  String _availabilityDays = '';
  String get availabilityDays => _availabilityDays;
  set availabilityDays(String value) {
    _availabilityDays = value;
    notifyListeners();
  }

  String _startTime = '';
  String get startTime => _startTime;
  set startTime(String value) {
    _startTime = value;
    notifyListeners();
  }

  String _endTime = '';
  String get endTime => _endTime;
  set endTime(String value) {
    _endTime = value;
    notifyListeners();
  }

  String _skills = '';
  String get skills => _skills;
  set skills(String value) {
    _skills = value;
    notifyListeners();
  }

  String _optionalSkills = '';
  String get optionalSkills => _optionalSkills;
  set optionalSkills(String value) {
    _optionalSkills = value;
    notifyListeners();
  }

  String _languages = '';
  String get languages => _languages;
  set languages(String value) {
    _languages = value;
    notifyListeners();
  }

  String _paymentModes = '';
  String get paymentModes => _paymentModes;
  set paymentModes(String value) {
    _paymentModes = value;
    notifyListeners();
  }

  // String daysId ="";
  // String get getDaysId => daysId;
  // set setDaysIdFun(String value) {
  //   daysId = value;
  //   print("days id : $daysId");
  //   notifyListeners();
  // }
  List<int> _daysIds = [];

  List<int> get daysIds => _daysIds;

  set setDaysIdFun(List<int> ids) {
    _daysIds = ids;
    notifyListeners();
  }

  // List<String> _selectedLanguages = [];

  // List<String> get selectedLanguages => _selectedLanguages;

  // void setSelectedLanguages(List<String> langs) {
  //   _selectedLanguages = langs;
  //   print("Selected set languages: $_selectedLanguages");
  //   notifyListeners();
  // }
  List<String> selectedLanguages = [];

  void setSelectedLanguages(List<String> langs) {
    selectedLanguages
      ..clear()
      ..addAll(langs);
    // selectedLanguages = langs;
    print("Selected set languages: $selectedLanguages");
    notifyListeners();
  }

  bool _isLoading = true; // Set this to true initially
  bool get isLoading => _isLoading;

  final TextEditingController nameController = TextEditingController();
  final TextEditingController ageController = TextEditingController();
  final TextEditingController genderController = TextEditingController();
  final TextEditingController eduactionController = TextEditingController();
  final TextEditingController experienceController = TextEditingController();
  final TextEditingController serviceController = TextEditingController();
  final TextEditingController locationcontroller = TextEditingController();
  final TextEditingController arealoactionController = TextEditingController();
  final TextEditingController idSetController = TextEditingController();
  // List<Map<String, dynamic>> _selectedLanguages = [];

  // List<Map<String, dynamic>> _selectedLanguages = [];

  // List<Map<String, dynamic>> get selectedLanguages => _selectedLanguages;

  // void setSelectedLanguages(List<Map<String, dynamic>> langs) {
  //   _selectedLanguages = langs;
  //   print("Selected set languages: $_selectedLanguages");
  //   notifyListeners();
  // }

//optional skills
  final List<String> _optionalskills = [];

  List<String> get optionalGetskills => _optionalskills;

  void addSkill(String skill) {
    if (skill.isNotEmpty && !_optionalskills.contains(skill)) {
      _optionalskills.add(skill);
      print("optional skills: $_optionalskills");
      notifyListeners();
    }
  }

  void removeSkill(String skill) {
    _optionalskills.remove(skill);
    notifyListeners();
  }

  Future<void> UpdateServiceProvider(BuildContext context) async {
    var _startTime = context.read<RegisterQuickServiceProvider>().startTime;
    var _endTime = context.read<RegisterQuickServiceProvider>().endTime;
    // final selectedLanguages =
    //     context.read<RegisterQuickServiceProvider>().selectedLanguages;
    print("update provider details id: ${_editDetailsId.toString()}");
    print("cityName :- ${locationcontroller.text.toString()}");
    print("areaName :- ${arealoactionController.text.toString()}");
    print("_startTime :- ${_startTime.toString()}");
    print("_endTime :- ${_endTime.toString()}");
    print("ServiceId :- ${idSetController.text.toString()}");
    print("daysId :- ${_daysIds.toString()}");
    print("langauges :- ${selectedLanguages}");
    print("skills ids :- ${selectedSkillIds}");
    print("optional skills :- ${_optionalskills}");

    _isLoading = true;
    notifyListeners();
    try {
      final params = {
        'provider_service_id': _editDetailsId.toString(),
        'experience': experienceController.text.toString(),
        'city': locationcontroller.text.toString(),
        'area': arealoactionController.text.toString(),
        'latitude': latitiudeValue.toString(),
        'longitude': longitudeValue.toString(),
        'availability_days': _daysIds.toString(),
        'start_time': _startTime.toString(),
        'end_time': _endTime.toString(),
        'service_id': idSetController.text.toString(),
        'skills': jsonEncode(selectedSkillIds),
        'optional_skills': jsonEncode(_optionalskills),
        'languages': jsonEncode(selectedLanguages),
        'payment_modes': jsonEncode(selectedPaymentModes),
      };
      final response = await apiApi().UpdateServiceProvider(params);
      if (response['status'] == "OK") {
        print("update provider details response: $response");
        GetServiceProviderDetails(context);
        notifyListeners();
        // Close the current screen
        Navigator.of(context).pop();
        // Optionally, navigate to another screen
        // Twl.navigateToScreenAnimated(
        //     MainBottomNavigation(
        //       selectedIndex: 1,
        //     ),=
        //     context: context);

        _cityName = "";
        _areaName = "";
        selectedLanguages.clear();
        selectedSkills.clear();
        _optionalskills.clear();
        _startTime = "";
        _endTime = "";
        _isLoading = false;
        notifyListeners();
      } else if (response['status'] == "N0K") {
        _isLoading = false;
        notifyListeners();
        print("NOKK");
        Twl.showErrorSnackbar("${response['error']}");
      }
    } catch (e) {
      print('Error: $e');
    }
  }
}
