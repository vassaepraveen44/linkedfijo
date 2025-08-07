import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../../apiServices/apiApi.dart';
import '../../../providers/profile_provider.dart';
import '../../../utils/helpers/twl.dart';

class LocationProvider extends ChangeNotifier {
  bool isLocation = false;

  void setLocater() {
    isLocation = !isLocation;
    notifyListeners();
  }

  String _area = '';
  String get area => _area;
  set areaFun(String value) {
    _area = value;
    print("area");
    notifyListeners();
  }

  String _city = '';
  String get city => _city;
  set cityFun(String value) {
    _city = value;
    print("city : $_city");
    notifyListeners();
  }

  String _fullAddressName = "";
  String get fullAddressName => _fullAddressName;
  set fullAddressNameData(String value) {
    _fullAddressName = value;
    print("Address : $_fullAddressName");
    notifyListeners();
  }

  String _zipCodeName = "";
  String get zipCodeName => _zipCodeName;
  set zipNameDataFUn(String value) {
    _zipCodeName = value;
    print("zipcode : $_zipCodeName");

    notifyListeners();
  }

  String _stateName = "";
  String get stateName => _stateName;
  set stateNameData(String value) {
    _stateName = value;
    print("state : $_stateName");

    notifyListeners();
  }

  String _countryName = "";
  String get countryName => _countryName;
  set countryNameData(String value) {
    _countryName = value;
    print("state : $_countryName");

    notifyListeners();
  }
// save location

  bool _isloading = false;
  bool get getisloading => _isloading;

  Future<void> SaveLocation(BuildContext context) async {
    print("_countryName : $_countryName");
    print("State : $_stateName");
    print("zip :$_zipCodeName");
    print("city : $_city");
    print("adress : $_fullAddressName");

    _isloading = true;
    notifyListeners();
    try {
      final params = {
        'country': _countryName,
        'state': _stateName,
        'city': _city,
        'zip': _zipCodeName,
        'full_address': _fullAddressName,
      };
      final response = await apiApi().SaveLocation(params);
      print(response);
      if (response["status"] == "OK") {
        print(response);
        Twl.navigateBack();

        context.read<ProfileProvider>().ViewJobseekerProfile();
        _isloading = false;
        notifyListeners();
      }
      if (response["status"] == "NOK") {
        _isloading = false;
        notifyListeners();
        Twl.showErrorSnackbar(response['error']);
      }
    } catch (e) {
      print('Error: $e');
    }
  }

// get location
  var _getlocationList;
  get getlocationList => _getlocationList;

  Future<void> GetLocation(BuildContext context) async {
    _isloading = true;
    notifyListeners();
    try {
      Map<String, dynamic> params = {};
      final response = await apiApi().GetLocation(params);

      print(response);

      if (response["status"] == "OK") {
        print("location GET $response");
        _getlocationList = response['location'];

        await context.read<ProfileProvider>().ViewJobseekerProfile();
        notifyListeners();

        _isloading = false;
        notifyListeners();
      }
      if (response["status"] == "NOK") {
        _isloading = false;
        notifyListeners();
        Twl.showErrorSnackbar(response['error']);
      }
    } catch (e) {
      print('Error: $e');
    }
  }
}
