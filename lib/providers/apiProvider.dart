import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter/material.dart';
import 'package:flutter_starter_kit/screens/BottomNavigaionbarScreen/main_bottom_navigation_bar.dart';
import 'package:flutter_starter_kit/screens/LoginScreen/login_screen.dart';
import 'package:flutter_starter_kit/screens/LoginScreen/select_language.dart';
import 'package:flutter_starter_kit/screens/OtpScreen/otp_verification_screen.dart';
import 'package:flutter_starter_kit/services/storage_service.dart';
import 'package:flutter_starter_kit/utils/helpers/twl.dart';
import 'package:provider/provider.dart';

import 'package:shared_preferences/shared_preferences.dart';
import '../apiServices/apiApi.dart';
import '../screens/CreateProfileScreen/creatre_profile.dart';
import 'profile_provider.dart';

class apiProvider with ChangeNotifier {
  
  
  




  String _resume = '';
  String get resume => _resume;
  set resume(String value) {
    _resume = value;
    notifyListeners();
  }
String _yearOfCompletion = '';
  String get yearOfCompletion => _yearOfCompletion;
  set yearOfCompletion(String value) {
    _yearOfCompletion = value;
    notifyListeners();
  }
String _issuingOrganization = '';
  String get issuingOrganization => _issuingOrganization;
  set issuingOrganization(String value) {
    _issuingOrganization = value;
    notifyListeners();
  }
String _certificateTitle = '';
  String get certificateTitle => _certificateTitle;
  set certificateTitle(String value) {
    _certificateTitle = value;
    notifyListeners();
  }
String _educationId = '';
  String get educationId => _educationId;
  set educationId(String value) {
    _educationId = value;
    notifyListeners();
  }

  String _jobId = '';
  String get jobId => _jobId;
  set jobId(String value) {
    _jobId = value;
    notifyListeners();
  }

  String _paymentModes = '';
  String get paymentModes => _paymentModes;
  set paymentModes(String value) {
    _paymentModes = value;
    notifyListeners();
  }

  String _languages = '';
  String get languages => _languages;
  set languages(String value) {
    _languages = value;
    notifyListeners();
  }

  String _endTime = '';
  String get endTime => _endTime;
  set endTime(String value) {
    _endTime = value;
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
  set area(String value) {
    _area = value;
    notifyListeners();
  }

  String _city = '';
  String get city => _city;
  set city(String value) {
    _city = value;
    notifyListeners();
  }

  String _vote = '';
  String get vote => _vote;
  set vote(String value) {
    _vote = value;
    notifyListeners();
  }

  String _reviewId = '';
  String get reviewId => _reviewId;
  set reviewId(String value) {
    _reviewId = value;
    notifyListeners();
  }

  String _providerServiceId = '';
  String get providerServiceId => _providerServiceId;
  set providerServiceId(String value) {
    _providerServiceId = value;
    notifyListeners();
  }

  String _review = '';
  String get review => _review;
  set review(String value) {
    _review = value;
    notifyListeners();
  }

  String _rating = '';
  String get rating => _rating;
  set rating(String value) {
    _rating = value;
    notifyListeners();
  }

  String _serviceId = '';
  String get serviceId => _serviceId;
  set serviceId(String value) {
    _serviceId = value;
    notifyListeners();
  }

  String _jobType = '';
  String get jobType => _jobType;
  set jobType(String value) {
    _jobType = value;
    notifyListeners();
  }

  String _authCode = '';
  String get authCode => _authCode;
  set authCode(String value) {
    _authCode = value;
    notifyListeners();
  }

  String _providerId = '';
  String get providerId => _providerId;
  set providerId(String value) {
    _providerId = value;
    notifyListeners();
  }

  String _hrContact = '';
  String get hrContact => _hrContact;
  set hrContact(String value) {
    _hrContact = value;
    notifyListeners();
  }

  String _modeOfApply = '';
  String get modeOfApply => _modeOfApply;
  set modeOfApply(String value) {
    _modeOfApply = value;
    notifyListeners();
  }

  String _perks = '';
  String get perks => _perks;
  set perks(String value) {
    _perks = value;
    notifyListeners();
  }

  String _jobDescription = '';
  String get jobDescription => _jobDescription;
  set jobDescription(String value) {
    _jobDescription = value;
    notifyListeners();
  }

  String _requiredSkills = '';
  String get requiredSkills => _requiredSkills;
  set requiredSkills(String value) {
    _requiredSkills = value;
    notifyListeners();
  }

  String _salary = '';
  String get salary => _salary;
  set salary(String value) {
    _salary = value;
    notifyListeners();
  }

  String _startTime = '';
  String get startTime => _startTime;
  set startTime(String value) {
    _startTime = value;
    notifyListeners();
  }

  String _jobDuration = '';
  String get jobDuration => _jobDuration;
  set jobDuration(String value) {
    _jobDuration = value;
    notifyListeners();
  }

  String _vacancies = '';
  String get vacancies => _vacancies;
  set vacancies(String value) {
    _vacancies = value;
    notifyListeners();
  }

  String _experience = '';
  String get experience => _experience;
  set experience(String value) {
    _experience = value;
    notifyListeners();
  }

  String _jobLocations = '';
  String get jobLocations => _jobLocations;
  set jobLocations(String value) {
    _jobLocations = value;
    notifyListeners();
  }

  String _jobTitle = '';
  String get jobTitle => _jobTitle;
  set jobTitle(String value) {
    _jobTitle = value;
    notifyListeners();
  }

  String _jobCategory = '';
  String get jobCategory => _jobCategory;
  set jobCategory(String value) {
    _jobCategory = value;
    notifyListeners();
  }

  String _contactNumber = '';
  String get contactNumber => _contactNumber;
  set contactNumber(String value) {
    _contactNumber = value;
    notifyListeners();
  }

  String _contactPerson = '';
  String get contactPerson => _contactPerson;
  set contactPerson(String value) {
    _contactPerson = value;
    notifyListeners();
  }

  String _companyAddress = '';
  String get companyAddress => _companyAddress;
  set companyAddress(String value) {
    _companyAddress = value;
    notifyListeners();
  }

  String _companySize = '';
  String get companySize => _companySize;
  set companySize(String value) {
    _companySize = value;
    notifyListeners();
  }

  String _companyName = '';
  String get companyName => _companyName;
  set companyName(String value) {
    _companyName = value;
    notifyListeners();
  }

  String _interviewLocation = '';
  String get interviewLocation => _interviewLocation;
  set interviewLocation(String value) {
    _interviewLocation = value;
    notifyListeners();
  }

  String _preferredLanguages = '';
  String get preferredLanguages => _preferredLanguages;
  set preferredLanguages(String value) {
    _preferredLanguages = value;
    notifyListeners();
  }

  String _top = '';
  String get top => _top;
  set top(String value) {
    _top = value;
    notifyListeners();
  }

// Add new property for profile image URL
  String _profileImageUrl = '';
  String get profileImageUrl => _profileImageUrl;
  set profileImageUrl(String value) {
    _profileImageUrl = value;
    notifyListeners();
  }

  String _longitude = '';
  String get longitude => _longitude;
  set longitude(String value) {
    _longitude = value;
    print("lontitude value : $_longitude");

    notifyListeners();
  }

  String _latitude = '';
  String get latitude => _latitude;
  set latitude(String value) {
    _latitude = value;
    print("latitude value : $_latitude");
    notifyListeners();
  }

  String _gender = '';
  String get gender => _gender;
  set gender(String value) {
    _gender = value;
    notifyListeners();
  }

  String _lastName = '';
  String get lastName => _lastName;
  set lastName(String value) {
    _lastName = value;
    notifyListeners();
  }

  String _fullName = '';
  String get fullName => _fullName;
  set fullName(String value) {
    _fullName = value;
    notifyListeners();
  }

  String _deviceType = '';
  String get deviceType => _deviceType;
  set deviceType(String value) {
    _deviceType = value;
    notifyListeners();
  }

  String _deviceToken = '';
  String get deviceToken => _deviceToken;
  set deviceToken(String value) {
    _deviceToken = value;
    notifyListeners();
  }

  //date of birth

//date of birth
  String _dateOfBirth = '';
  String get dateOfBirth => _dateOfBirth;
  set dateOfBirthFun(String value) {
    _dateOfBirth = value;
    print("date of birth >>>>>>>>$_dateOfBirth");
    notifyListeners();
  }

  String _otpCode = '';
  String get otpCode => _otpCode;
  set otpCode(String value) {
    _otpCode = value;
    notifyListeners();
  }

  String _sessionCode = '';
  String get sessionCode => _sessionCode;
  set sessionCode(String value) {
    _sessionCode = value;
    print("session code >> $_sessionCode");
    notifyListeners();
  }

  String _contactNo = '';
  String get contactNo => _contactNo;
  set contactNo(String value) {
    _contactNo = value;
    print("contact no >>>>>>>>$_contactNo");
    notifyListeners();
  }

  String _age = '';
  String get age => _age;
  set age(String value) {
    _age = value;
    notifyListeners();
  }

  // ignore: non_constant_identifier_names
  Future<void> SendOtp(BuildContext context) async {
    try {
      final params = {
        'contact_no': contactNo,
      };
      final response = await apiApi().SendOtp(params);
      if (response["status"] == "OK") {
        sessionCode = response["details"]["Details"];
        // ignore: use_build_context_synchronously
        Twl.navigateToScreenAnimated(
            OtpVerifyScreen(
              contactNumber: contactNo,
            ),
            context: context);
      }
      if (response["status"] == "NOK") {
        Twl.navigateToScreenAnimated(
            const MainBottomNavigation(
              selectedIndex: 0,
            ),
            context: context);
        ScaffoldMessenger.of(context).showSnackBar(SnackBar(
          content: Text(response['error']),
          backgroundColor: Colors.red,
        ));
      }
      print(response);
    } catch (e) {
      print('Error: $e');
    }
  }

// ignore: non_constant_identifier_names
  Future<void> Resendotp(BuildContext context) async {
    try {
      final params = {
        'contact_no': contactNo,
      };
      final response = await apiApi().SendOtp(params);
      if (response["status"] == "OK") {
        sessionCode = response["details"]["Details"];
        ScaffoldMessenger.of(context).showSnackBar(const SnackBar(
          content: Text("OTP resent successfully"),
          backgroundColor: Colors.green,
        ));
      }
      if (response["status"] == "NOK") {
        ScaffoldMessenger.of(context).showSnackBar(SnackBar(
          content: Text(response['error']),
          backgroundColor: Colors.red,
        ));
      }
      print(response);
    } catch (e) {
      print('Error: $e');
    }
  }

  // ignore: non_constant_identifier_names
  // Change the type to List<String> to properly store roles

  Future<void> VerifyOtp(BuildContext context) async {
    // Get the token for this device
    String? token = await FirebaseMessaging.instance.getToken();
    print('FCM Token: $token');

    try {
      final params = {
        'contact_no': contactNo,
        'session_code': sessionCode,
        'otp_code': otpCode.toString(),
        'device_token': token ?? '',
        'device_type': "1",
      };
      final response = await apiApi().VerifyOtp(params);
      if (response["status"] == "OK") {
        StorageService.setString("authCode", response['auth_code']);
        StorageService.setBool("isLoggedIn", true);
        // Store roles as List<String>

        // ignore: use_build_context_synchronously
        Twl.navigateToScreenAnimated(const LanguageSelectionScreen(),
            context: context);
      }
      if (response["status"] == "NOK") {
        ScaffoldMessenger.of(context).showSnackBar(SnackBar(
          content: Text(response['error']),
          backgroundColor: Colors.red,
        ));
      }
      print(response);
    } catch (e) {
      print('Error: $e');
    }
  }

  List<dynamic> _checkResponseDetails = [];
  List<dynamic> get getcheckresposneDetails => _checkResponseDetails;

  void setcheckresposneDetails(List<dynamic> value) {
    _checkResponseDetails = value;
    notifyListeners();
  }

  Future<void> check(BuildContext context) async {
    // Twl.navigateToScreenAnimated(CreateProfileScreen(), context: context);
    try {
      final response = await apiApi().Check();
      print(response);
      if (response['status'] == "OK") {
        _checkResponseDetails = response['details']['roles'];
        notifyListeners(); // 🔥 This tells Consumer to rebuild
        print(_checkResponseDetails);
        print(_checkResponseDetails.runtimeType);

        if (response['details']['name'].toString() == "" ||
            response['details']['name'] == null) {
          Twl.navigateToScreenAnimated(CreateProfileScreen(), context: context);
        } else {
          Twl.navigateToScreenAnimated(
              const MainBottomNavigation(
                selectedIndex: 0,
              ),
              context: context);
        }
      } else {
        ScaffoldMessenger.of(context).showSnackBar(SnackBar(
          content: Text(response['error']),
          backgroundColor: Colors.red,
        ));
      }
    } catch (e) {
      print('Error: $e');
    }
  }

  //another check for bottom provider
  List<dynamic> _providerDetails = [];

  List<dynamic> get getproviderDetails => _providerDetails;

  set providerDetails(String value) {
    _providerDetails = value as List;
    print('Updated providerDetails: $_providerDetails');
    notifyListeners(); // This is crucial for UI updates
  }

  Future<void> providerCheck(BuildContext context) async {
    // Twl.navigateToScreenAnimated(CreateProfileScreen(), context: context);
    try {
      final response = await apiApi().providerCheck();
      print(response);
      if (response['status'] == "OK") {
        _providerDetails = response['details']['roles'];
        notifyListeners(); // 🔥 This tells Consumer to rebuild
        print(_providerDetails);
        print(_providerDetails.runtimeType);

        if (response['details']['name'].toString() == "" ||
            response['details']['name'] == null) {
          Twl.navigateToScreenAnimated(CreateProfileScreen(), context: context);
        } else {}
      } else {
        ScaffoldMessenger.of(context).showSnackBar(SnackBar(
          content: Text(response['error']),
          backgroundColor: Colors.red,
        ));
      }
    } catch (e) {
      print('Error: $e');
    }
  }

  Future<void> UpdateProfile(BuildContext context) async {
    // Twl.navigateToScreenAnimated(const BottomNavigation(), context: context);
    // Twl.navigateToScreenAnimated(CreateProfileScreen(), context: context);
    final emailtext = context.read<ProfileProvider>().emailcontroller.text;
    print("DOB >>>>>>>>$dateOfBirth");
    print("latitude >> $_latitude");
    print("longtutide >> $_longitude");
    print("email : ${emailtext}");

    try {
      final params = {
        'name': fullName.toString(),
        'gender': _gender.toLowerCase(),
        'email': emailtext,
        'lat': _latitude.toString(),
        'lng': _longitude.toString(),
        'dob': dateOfBirth,
        'profile_image': _profileImageUrl.toString()
        // "https://images.unsplash.com/photo-1438761681033-6461ffad8d80?q=80&w=2070&auto=format&fit=crop&ixlib=rb-4.0.3&ixid=M3wxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8fA%3D%3D"
        //  _profileImageUrl, // Add profile image URL to params
      };
      final response = await apiApi().UpdateProfile(params);
      print(response);
      if (response['status'] == "OK") {
        context.read<ProfileProvider>().MyProfile();
        print("edit profile > $response");
        Twl.navigateToScreenAnimated(
            const MainBottomNavigation(
              selectedIndex: 0,
            ),
            context: context);
      } else if (response['status'] == "N0K") {
        print("NOKK");
        ScaffoldMessenger.of(context).showSnackBar(SnackBar(
          content: Text(response['error']),
          backgroundColor: Colors.red,
        ));
      }
    } catch (e) {
      print('Error: $e');
    }
  }

  Future<void> Logout(BuildContext context) async {
    try {
      final logoutresponse = await apiApi().Logout();
      print(logoutresponse);
      if (logoutresponse['status'] == "OK") {
        StorageService.setBool("isLoggedIn", false);
        StorageService.remove("authCode");
        Twl.navigateToScreenAnimated(const LoginScreen(), context: context);
      }
      if (logoutresponse['status'] == "N0K") {
        print("NOKKK1");
        Twl.navigateToScreenAnimated(const LoginScreen(), context: context);
        print("NOKK");
        ScaffoldMessenger.of(context).showSnackBar(SnackBar(
          content: Text(logoutresponse['error']),
          backgroundColor: Colors.red,
        ));
      }
    } catch (e) {
      print('Error: $e');
    }
  }

  Future<void> MyProfile(BuildContext context) async {
    try {
      final response = await apiApi().MyProfile();

      print(response);
      if (response['status'] == "OK") {
        // Assuming the response contains a URL for the profile image
        profileImageUrl =
            response['details']['user_details']['profile_image'] ?? '';
        fullName = response['details']['user_details']['name'] ?? "";
      } else if (response['status'] == "N0K") {
        print("NOKKK1");
        Twl.showErrorSnackbar("${response['error']}");
      }
    } catch (e) {
      print('Error: $e');
    }
  }

  // Future<void> ViewServiceProviderProfile() async {
  //   try {
  //     final params = {
  //       'provider_id': _providerId,
  //       'service_id': _serviceId,
  //       'rating': _rating,
  //       'review': _review,
  //     };
  //     final response = await apiApi().ViewServiceProviderProfile(params);
  //     print(response);
  //   } catch (e) {
  //     print('Error: $e');
  //   }
  // }

  Future<void> ListAppliedJobs() async {
    try {
      Map<String, dynamic> params = {};
      final response = await apiApi().ListAppliedJobs(params);
      print(response);
    } catch (e) {
      print('Error: $e');
    }
  }



 


 






}