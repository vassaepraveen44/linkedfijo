import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:flutter_starter_kit/components/text/custom_app_bar.dart';
import 'package:flutter_starter_kit/providers/Register_Map_provider.dart';
import 'package:get/get.dart';
import 'package:provider/provider.dart';

import '../apiServices/apiApi.dart';
import '../components/loaders/shimmer_loading.dart';
import '../screens/RegisterQucikServiceScreen/components/form_submit_success.dart';
import '../utils/helpers/twl.dart';
import 'all_skill_provider.dart';

class RegisterQuickServiceProvider extends ChangeNotifier {
  RegisterQuickServiceProvider() {
    AvailabilityDays();
  }
  bool _isLoading = false;
  bool get getLoading => _isLoading;
  // Specify the type for the list
  // List<Map<String, dynamic>> _availblityList = [];

  // // Add proper return type
  // List<Map<String, dynamic>> get getavailblityList => _availblityList;
  var _availblityList;

  get getavailblityList => _availblityList;

  Future<void> AvailabilityDays() async {
    _isLoading = true;
    notifyListeners();
    try {
      final response = await apiApi().AvailabilityDays();
      if (response['status'] == "OK") {
        _availblityList = response['details'];
        print("response >> $response");
        _isLoading = false;
        notifyListeners();
      } else if (response['status'] == "NOK") {
        _availblityList = [];
        print("response days >> $response");
        print("NOKKK");
        Get.snackbar(
          'Error', // title
          response['error'], // message
          backgroundColor: Colors.red, // background color
          colorText: Colors.white, // text color
          snackPosition: SnackPosition.BOTTOM,
          margin: EdgeInsets.all(16),
          borderRadius: 8,
          duration: Duration(seconds: 3),
        );
        _isLoading = false;
        notifyListeners();
      }
    } catch (e) {
      print('Error: $e');
      _isLoading = false;
      notifyListeners();
    }
  }

  // register quick service api

  final List<String> _selectedPaymentModes = [];

  /// Read‑only view
  List<String> get selectedPaymentModes =>
      List.unmodifiable(_selectedPaymentModes);

  /// Toggle a payment mode on/off
  void togglePaymentMode(String mode) {
    if (_selectedPaymentModes.contains(mode)) {
      _selectedPaymentModes.remove(mode);
    } else {
      _selectedPaymentModes.add(mode);
    }
    print("payment mode : $_selectedPaymentModes");
    notifyListeners();
  }

  String _languages = '';
  String get languages => _languages;
  set languages(String value) {
    _languages = value;
    notifyListeners();
  }

  String _optionalSkills = '';
  String get optionalSkills => _optionalSkills;
  set optionalSkills(String value) {
    _optionalSkills = value;
    notifyListeners();
  }

  String _skills = '';
  String get skills => _skills;
  set skills(String value) {
    _skills = value;
    notifyListeners();
  }

  String _serviceId = '';
  String get serviceId => _serviceId;
  set serviceId(String value) {
    _serviceId = value;
    notifyListeners();
  }

  String _endTime = '';
  String get endTime => _endTime;
  set endTimeFun(String value) {
    _endTime = value;
    print("end time : $_endTime");
    notifyListeners();
  }

  String _startTime = '';
  String get startTime => _startTime;
  set startTime(String value) {
    _startTime = value;
    print("startttime : $_startTime");
    notifyListeners();
  }

  // For initialization from API
  void setInitialTimes({required String start, required String end}) {
    _startTime = start;
    _endTime = end;
    notifyListeners();
  }

  String _availabilityDays = '';
  String get availabilityDays => _availabilityDays;
  set availabilityDays(String value) {
    _availabilityDays = value;
    notifyListeners();
  }

  String _area = '';
  String get area => _area;
  set areaFun(String value) {
    _area = value;
    notifyListeners();
  }

  String _city = '';
  String get city => _city;
  set cityFun(String value) {
    _city = value;
    notifyListeners();
  }

  String _experience = '';
  String get experience => _experience;
  set experienceFun(String value) {
    _experience = value;
    print("expreinece : $_experience");
    notifyListeners();
  }

  String _education = '';
  String get education => _education;
  set educationFun(String value) {
    _education = value;
    print("Education : $_education");
    notifyListeners();
  }

  String _longitude = '';
  String get longitude => _longitude;
  set longitude(String value) {
    _longitude = value;
    notifyListeners();
  }

  String _latitude = '';
  String get latitude => _latitude;
  set latitude(String value) {
    _latitude = value;
    notifyListeners();
  }

  String _quickServiceList = "";
  String get getquickServiceList => _quickServiceList;
  set quickSetFun(String value) {
    _quickServiceList = value;
    notifyListeners();
  }

   List<String> _selectedLanguages = [];

  List<String> get selectedLanguages => _selectedLanguages;

  void setSelectedLanguages(List<String> value) {
    _selectedLanguages
      ..clear()
      ..addAll(value);
    notifyListeners();
  }

//---------------------------------
  final List<int> _selectedDayIds = [];

  /// Read‑only access
  List<int> get selectedDayIds => List.unmodifiable(_selectedDayIds);

  /// Replace entire selection
  void setSelectedDayIds(List<int> ids) {
    _selectedDayIds
      ..clear()
      ..addAll(ids);
    print("Selected days ID >>>>>>>>>$_selectedDayIds");
    notifyListeners();
  }

  /// Add one (if not already present)
  void addDayId(int id) {
    if (!_selectedDayIds.contains(id)) {
      _selectedDayIds.add(id);
      notifyListeners();
    }
  }

  /// Remove one (if present)
  void removeDayId(int id) {
    if (_selectedDayIds.remove(id)) {
      notifyListeners();
    }
  }

  Future<void> RegisterServiceProvider(BuildContext context) async {
    final servicesid = context.read<AllSkillProvider>().getserviceid;
    final selectskills = context.read<AllSkillProvider>().selectedSkillIds;
    final optionalskills = context.read<AllSkillProvider>().selectedSkills;
    final cityName = context.read<RegisterMapProvider>().city;
    final areaName = context.read<RegisterMapProvider>().area;
    final latitude = context.read<RegisterMapProvider>().latitude;
    final longitude = context.read<RegisterMapProvider>().longitude;

    _isLoading = true;
    notifyListeners();
    try {
      final params = {
        'education': _education.toString(),
        'experience': _experience.toString(),
        'city': cityName,
        'area': areaName,
        'latitude': latitude,
        'longitude': longitude,
        'start_time': _startTime,
        'end_time': _endTime,
        'service_id': servicesid.toString(),
        'skills': jsonEncode(selectskills),
        'optional_skills': jsonEncode(optionalskills),
        'languages': jsonEncode(selectedLanguages),
        'payment_modes': jsonEncode(selectedPaymentModes),
        'availability_days': jsonEncode(selectedDayIds),
      };
      final response = await apiApi().RegisterServiceProvider(params);
      print(response['status']);
      if (response['status'] == "OK") {
        // _quickServiceList = response['details'].toString();
        Twl.navigateToScreenAnimated(const FormSubmitSucces(),
            context: context);
        // print("response >> $response");
      } else if (response['status'] == "NOK") {
        // print("response >> $response['']");
        print("NOKKK");

        Twl.showErrorSnackbar("${response['error']}");
      }
    } catch (e) {
      print('Error: $e');
    }
  }
}
