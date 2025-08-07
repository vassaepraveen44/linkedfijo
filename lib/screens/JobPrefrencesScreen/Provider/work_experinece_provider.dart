import 'package:flutter/material.dart';
import 'package:sizer/sizer.dart';

import '../../../apiServices/apiApi.dart';
import '../../../components/text/text_widget.dart';
import '../../../constants/theme_constants.dart';
import '../../../utils/helpers/twl.dart';

class WorkExperineceProvider with ChangeNotifier {
  String _jobtitle = "";

  String get jobtitle => _jobtitle;

  set jobTitle(String value) {
    _jobtitle = value;
    print("setting job title>>>>$_jobtitle");
    notifyListeners();
  }

// jobrole
  String _jobrole = "";
  String get jobRoless => _jobrole;

  set jobRolesFun(String value) {
    _jobrole = value;
    print("Set JOB Role >>> $_jobrole ");
    notifyListeners();
  }

  //company Name
  String _companyName = "";
  String get companyName => _companyName;
  set compnayNameData(String value) {
    _companyName = value;
    notifyListeners();
  }

//== description
  String _jobDescrptionText = "";

  String get jobDescrptionText => _jobDescrptionText;

  set jobDescrptionTitle(String value) {
    _jobDescrptionText = value;
    print("setting job descriiii>>>>$_jobDescrptionText");
    notifyListeners();
  }

  //==== industry
  String _industryName = "";
  String get industryName => _industryName;
  set industryNameData(String value) {
    _industryName = value;
    notifyListeners();
  }

  //notice
  String noticeperiod = "";
  String get getNoicePeriod => noticeperiod;
  set NoticeperiodFun(String value) {
    noticeperiod = value;
    notifyListeners();
  }

  // experience
  String _experience = "";
  String get getExperience => _experience;
  set ExperienceFun(String value) {
    _experience = value;
    print("experience :$_experience");
    notifyListeners();
  }

  // current salary
  String _currentSalary = "";
  String get getcurrentSal => _currentSalary;
  set CurrentSalFun(String val) {
    _currentSalary = val;
    print("current sal : $_currentSalary");
    notifyListeners();
  }

  //=== comany selection
  bool _workingYes = false;
  bool get workingYes => _workingYes;
  set workingYesStatus(bool value) {
    _workingYes = value;
    print("workingYesStatus>>>>$_workingYes");
    notifyListeners();
  }

  //== employment type
  List<String> employeeTypeList = [
    'Full Time',
    'Part Time',
    'Intern',
    'Contract',
  ];

  String _selectedType = ''; // initial empty
  int _selectedIndex = -1; // initial empty

  String get selectedType => _selectedType;
  int get selectedIndex => _selectedIndex;

  void setSelectedType(String type) {
    _selectedType = type;
    _selectedIndex = employeeTypeList.indexOf(type);
    print("_selectedType>>>>$_selectedType");
    notifyListeners();
  }

  void resetSelection() {
    _selectedType = '';
    _selectedIndex = -1;
    notifyListeners();
  }

  //== start date and year
  String _startsMonth = "";
  String get startsMonth => _startsMonth;
  set startsMonthData(String value) {
    _startsMonth = value;
    notifyListeners();
  }

//end month
  String _endMonth = "";
  String get endsMonth => _endMonth;
  set endMonthData(String value) {
    _endMonth = value;
    notifyListeners();
  }

  String _startsYear = "";
  String get startsYear => _startsYear;
  set startsYearData(String value) {
    _startsYear = value;
    notifyListeners();
  }

  String _endYear = "";
  String get endsYear => _endYear;
  set endsYearDataFUn(String value) {
    _endYear = value;
    notifyListeners();
  }

//===== country set
  String _countryName = "";
  String get countryName => _countryName;
  set countryNameData(String value) {
    _countryName = value;
    notifyListeners();
  }

// state set
  String _stateName = "";
  String get stateName => _stateName;
  set stateNameData(String value) {
    _stateName = value;
    notifyListeners();
  }

//zip code
  String _zipCodeName = "";
  String get zipCodeName => _zipCodeName;
  set zipNameData(String value) {
    _zipCodeName = value;
    notifyListeners();
  }

  //full address
  String _fullAddressName = "";
  String get fullAddressName => _fullAddressName;
  set fullAddressNameData(String value) {
    _fullAddressName = value;
    notifyListeners();
  }

  int _currentlyWorking = -1; // -1 = not selected, 1 = yes, 0 = no

  int get currentlyWorking => _currentlyWorking;

  set currentlyWorking(int value) {
    _currentlyWorking = value;
    print("current working $_currentlyWorking");
    notifyListeners();
  }

// work experience create and save
  var workexperienceList;
  get getworkexperienceList => workexperienceList;

  bool _isLoading = false;
  bool get isloading => _isLoading;
  Future<void> SaveWorkExperience(BuildContext context) async {
    _isLoading = true;
    notifyListeners();
    try {
      final params = {
        "job_title": _jobtitle,
        "job_roles": _jobrole,
        "description": _jobDescrptionText,
        "company_name": _companyName,
        "industry": _industryName,
        "employment_type": _selectedType,
        "start_month": _startsMonth.toString(),
        "start_year": _startsYear,
        "end_year": _endYear,
        "end_month": _endMonth,
        "currently_working": _currentlyWorking,
        "notice_period": noticeperiod,
        "experience": _experience,
        "current_salary": _currentSalary,
      };
      final response = await apiApi().SaveWorkExperience(params);
      print(response);
      if (response['status'] == "OK") {
        workexperienceList = response['details'];
        // Assuming the response contains a URL for the profile image
        print("work experience save ${response}");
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
                  _jobtitle = "";
                  notifyListeners();
                  _jobrole = "";
                  notifyListeners();
                  _jobDescrptionText = "";
                  notifyListeners();
                  _companyName = "";
                  notifyListeners();
                  _industryName = "";
                  notifyListeners();
                  _selectedType = "";
                  notifyListeners();
                  _startsMonth = "";
                  notifyListeners();
                  _startsYear = "";
                  notifyListeners();
                  _endYear = "";
                  notifyListeners();
                  _endMonth = "";
                  notifyListeners();
                  _currentlyWorking = -1;

                  notifyListeners();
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

// get work experience

  String _experienceId = '';
  String get experienceId => _experienceId;
  set experienceIdFun(String value) {
    _experienceId = value;
    print("experience ID >>>> $_experienceId");
    notifyListeners();
  }

  var getWorkListData;
  get getDataWorkListExperience => getWorkListData;

  Future<void> GetWorkExperienceById() async {
    print("_experienceId : ${_experienceId.toString()}");
    try {
      final params = {
        'experience_id': _experienceId.toString(),
      };
      final response = await apiApi().GetWorkExperienceById(params);
      print(response);
      if (response['status'] == "OK") {
        getWorkListData = response['details'];
        // Assuming the response contains a URL for the profile image
        print("work experience GET $response");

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

// edit work experience
  var editworkexperienceList;
  get geteditworkexperienceList => editworkexperienceList;

  Future<void> SaveWorkExperienceEdit(BuildContext context) async {
    print("_experienceId : ${_experienceId.toString()}");
    _isLoading = true;
    notifyListeners();
    try {
      final params = {
        "experience_id": _experienceId.toString(),
        "job_title": _jobtitle,
        "job_roles": _jobrole,
        "description": _jobDescrptionText,
        "company_name": _companyName,
        "industry": _industryName,
        "employment_type": _selectedType,
        "start_month": _startsMonth.toString(),
        "start_year": _startsYear,
        "end_year": _endYear,
        "end_month": _endMonth,
        "currently_working": _currentlyWorking,
        "notice_period": noticeperiod,
        "experience": _experience,
        "current_salary": _currentSalary,
      };
      final response = await apiApi().SaveWorkExperience(params);
      print(response);
      if (response['status'] == "OK") {
        workexperienceList = [];
        GetWorkExperienceById();
        Navigator.of(context).pop();
        workexperienceList = response['details'];
        // Assuming the response contains a URL for the profile image
        print("work experience save ${response}");

        _isLoading = false;
        notifyListeners();
      } else if (response['status'] == "N0K") {
        Navigator.of(context).pop();
        _jobtitle = "";
        notifyListeners();
        _jobrole = "";
        notifyListeners();
        _jobDescrptionText = "";
        notifyListeners();
        _companyName = "";
        notifyListeners();
        _industryName = "";
        notifyListeners();
        _selectedType = "";
        notifyListeners();
        _startsMonth = "";
        notifyListeners();
        _startsYear = "";
        notifyListeners();
        _endYear = "";
        notifyListeners();
        _endMonth = "";
        notifyListeners();
        _currentlyWorking = -1;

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

// delete api
  Future<void> DeleteWorkExperienceById() async {
    print(" _experience : ${_experienceId.toString()}");
    try {
      final params = {
        "experience_id": _experienceId.toString(),
      };
      final response = await apiApi().DeleteWorkExperienceById(params);
      print(response);
      if (response['status'] == "OK") {
        getWorkListData = [];
        GetWorkExperienceById();
        // Assuming the response contains a URL for the profile image
        print("work experience delete $response");

        _isLoading = false;
        notifyListeners();
      } else if (response['status'] == "N0K") {
        getWorkListData = await [];
        workexperienceList = [];
        editworkexperienceList = [];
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
