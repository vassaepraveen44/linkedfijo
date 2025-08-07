import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:sizer/sizer.dart';

import '../../../apiServices/apiApi.dart';
import '../../../components/text/text_widget.dart';
import '../../../constants/theme_constants.dart';
import '../../../providers/profile_provider.dart';
import '../../../utils/helpers/twl.dart';

class EducateProvider with ChangeNotifier {
  bool isEducate = false;

  void setEducate() {
    isEducate = !isEducate;
    notifyListeners();
  }

//---------- degree ----
  String _degreeName = "";
  String get degreeName => _degreeName;
  set degreeNameFun(String value) {
    _degreeName = value;
    notifyListeners();
  }

  //--- feild of study
  String _feildOfStudy = "";
  String get feildOfStudy => _feildOfStudy;
  set feildOfFun(String value) {
    _feildOfStudy = value;
    notifyListeners();
  }

  // --- insistute
  String _institueName = "";
  String get institueName => _institueName;

  set institueFun(String value) {
    _institueName = value;
    print("inistute : $_institueName");
    notifyListeners();
  }

  //= year of graducation
  String _graduateText = "";
  String get graduateText => _graduateText;

  set graduateYearFun(String value) {
    _graduateText = value;
    print("graducate : $_graduateText");
    notifyListeners();
  }

  // --------- grade CDA
  String _gradeGpa = "";
  String get gradeGpa => _gradeGpa;

  set gradeGpaFun(String value) {
    _gradeGpa = value;
    notifyListeners();
  }

  bool _isLoading = false;
  bool get isLoading => _isLoading;

// save education api
  var saveEducationList;
  get getSaveEducateList => saveEducationList;
  Future<void> SaveEducation(BuildContext context) async {
    print("_degreeName$_degreeName");
    print("_feildOfStudy $_feildOfStudy");
    print("_institueName $_institueName");
    print("_graduateText : $_graduateText");
    print("_gradeGpa : $_gradeGpa");
    try {
      final params = {
        "degree": _degreeName,
        "field_of_study": _feildOfStudy,
        "college_name": _institueName,
        "year_of_graduation": _graduateText.toString(),
        "grade_cgpa": _gradeGpa.toString()
      };
      final response = await apiApi().SaveEducation(params);
      print(response);
      if (response['status'] == "OK") {
        saveEducationList = response['details'];
        // Assuming the response contains a URL for the profile image
        print("Education ${response}");
        showDialog(
          context: context,
          builder: (context) => AlertDialog(
            title: GlobalText(
              text: "message",
              fontSize: 9.sp,
              color: ThemeConstants.primary,
              fontWeight: FontWeight.w500,
            ),
            content: GlobalText(
              text: response['message'],
              fontSize: 9.sp,
              color: ThemeConstants.callcolor,
              fontWeight: FontWeight.w400,
            ),
            actions: [
              TextButton(
                onPressed: () async {
                  Navigator.of(context).pop();
                  Navigator.of(context).pop();
                  await context.read<ProfileProvider>().ViewJobseekerProfile();
                },
                child: GlobalText(
                  text: "ok",
                  color: ThemeConstants.primaryColorDark,
                  fontSize: 9.sp,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ],
          ),
        );
        _isLoading = false;
        notifyListeners();
      } else if (response['status'] == "N0K") {
        _degreeName = "";
        notifyListeners();
        _feildOfStudy = "";
        notifyListeners();
        _institueName = "";
        notifyListeners();
        _gradeGpa = "";
        notifyListeners();

        _graduateText = "";
        notifyListeners();
        _isLoading = false;
        notifyListeners();
        print("NOKKK1");
        Twl.showErrorSnackbar("${response['error']}");
        _isLoading = false;
        notifyListeners();
      }
    } catch (e) {
      print('Error: $e');
    }
  }

// get eduaction
  String _educationId = '';
  String get educationId => _educationId;
  set educationIdFun(String value) {
    _educationId = value;
    print("educationId : $educationId");
    notifyListeners();
  }

  var _getEducationList;
  get getEducationList => _getEducationList;

  Future<void> GetEducationById() async {
    print("_educationId : ${_educationId.toString()}");
    try {
      final params = {
        'education_id': _educationId.toString(),
      };
      final response = await apiApi().GetEducationById(params);
      print(response);
      if (response['status'] == "OK") {
        _getEducationList = response['details'];
        // Assuming the response contains a URL for the profile image
        print("Education get ${response}");

        _isLoading = false;
        notifyListeners();
      } else if (response['status'] == "N0K") {
        _isLoading = false;
        notifyListeners();
        print("NOKKK1");
        Twl.showErrorSnackbar("${response['error']}");
        _isLoading = false;
        notifyListeners();
      }
    } catch (e) {
      print('Error: $e');
    }
  }

// update eduaction api

  // var saveEducationList;
  // get getSaveEducateList => saveEducationList;
  Future<void> SaveEducationEdit(BuildContext context) async {
    print("_gradeGpa : $_gradeGpa");
    print("_degreeName$_degreeName");
    print("_feildOfStudy $_feildOfStudy");
    print("_institueName $_institueName");
    print("_graduateText : $_graduateText");
    print("_gradeGpa : $_gradeGpa");
    try {
      final params = {
        "education_id": _educationId.toString(),
        "degree": _degreeName,
        "field_of_study": _feildOfStudy,
        "college_name": _institueName,
        "year_of_graduation": _graduateText,
        "grade_cgpa": _gradeGpa
      };
      final response = await apiApi().SaveEducation(params);
      print(response);
      if (response['status'] == "OK") {
        saveEducationList = [];
        GetEducationById();
        // Assuming the response contains a URL for the profile image
        print("Education ${response}");
        showDialog(
          context: context,
          builder: (context) => AlertDialog(
            title: GlobalText(
              text: "message",
              fontSize: 9.sp,
              color: ThemeConstants.primary,
              fontWeight: FontWeight.w500,
            ),
            content: GlobalText(
              text: response['message'],
              fontSize: 9.sp,
              color: ThemeConstants.callcolor,
              fontWeight: FontWeight.w400,
            ),
            actions: [
              TextButton(
                onPressed: () {
                  Navigator.of(context).pop();
                  Navigator.of(context).pop();
                },
                child: GlobalText(
                  text: "ok",
                  color: ThemeConstants.primaryColorDark,
                  fontSize: 9.sp,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ],
          ),
        );
        _isLoading = false;
        notifyListeners();
      } else if (response['status'] == "N0K") {
        _degreeName = "";
        notifyListeners();
        _feildOfStudy = "";
        notifyListeners();
        _institueName = "";
        notifyListeners();
        _gradeGpa = "";
        notifyListeners();

        _graduateText = "";
        notifyListeners();
        _isLoading = false;
        notifyListeners();
        print("NOKKK1");
        Twl.showErrorSnackbar("${response['error']}");
        _isLoading = false;
        notifyListeners();
      }
    } catch (e) {
      print('Error: $e');
    }
  }

  //delete eduaction
  Future<void> DeleteEducationById() async {
    print("education_id :  $_educationId");
    try {
      final params = {
        'education_id': _educationId.toString(),
      };
      final response = await apiApi().DeleteEducationById(params);
      print(response);
      if (response['status'] == "OK") {
        _getEducationList = [];
        notifyListeners();
        GetEducationById();

        // Assuming the response contains a URL for the profile image
        print("Education delete ${response}");

        _isLoading = false;
        notifyListeners();
      } else if (response['status'] == "N0K") {
        _degreeName = "";
        notifyListeners();
        _feildOfStudy = "";
        notifyListeners();
        _institueName = "";
        notifyListeners();
        _gradeGpa = "";
        notifyListeners();

        _graduateText = "";
        notifyListeners();
        _getEducationList = [];
        GetEducationById();
        _isLoading = false;
        notifyListeners();
        print("NOKKK1");
        Twl.showErrorSnackbar("${response['error']}");
        _isLoading = false;
        notifyListeners();
      }
    } catch (e) {
      print('Error: $e');
    }
  }
}
