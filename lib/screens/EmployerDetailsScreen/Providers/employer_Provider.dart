import 'dart:convert';
import 'dart:io';

import 'package:file_picker/file_picker.dart';
import 'package:flutter/material.dart';
import 'package:flutter_starter_kit/providers/find_job_catgories_provider.dart';
import 'package:provider/provider.dart';

import '../../../apiServices/apiApi.dart';
import '../../../utils/helpers/twl.dart';
import '../../RegisterQucikServiceScreen/components/form_submit_success.dart';

class EmployerProvider extends ChangeNotifier {
  bool _isCompanyDetailsComplete = false;
  bool _isJobDetailsComplete = false;
  bool _isPerksComplete = false;
  int _selectedIndex = 0;

  bool get isCompanyDetailsComplete => _isCompanyDetailsComplete;
  bool get isJobDetailsComplete => _isJobDetailsComplete;
  bool get isPerksComplete => _isPerksComplete;
  int get selectedIndex => _selectedIndex;

  void setCompanyDetailsComplete(bool value) {
    _isCompanyDetailsComplete = value;
    notifyListeners();
  }

  void setJobDetailsComplete(bool value) {
    _isJobDetailsComplete = value;
    notifyListeners();
  }

  void setPerksComplete(bool value) {
    _isPerksComplete = value;
    notifyListeners();
  }

  void setSelectedIndex(int index) {
    _selectedIndex = index;
    notifyListeners();
  }

//job title
  String jobTitle = '';
  set setJobTitle(String title) {
    jobTitle = title;
    notifyListeners();
  }

//company name
  String companyName = '';
  set setCompanyName(String name) {
    companyName = name;
    notifyListeners();
  }

//optional skils
  String optionalSkills = "";
  set setOptionalSkillsFun(String val) {
    optionalSkills = val;
    print("optional skills : $optionalSkills");
    notifyListeners();
  }

//minimum experience
  String minimumExperience = '';
  set setMinimumExperience(String experience) {
    minimumExperience = experience;
    notifyListeners();
  }

  //number of vacancies
  String numberOfVacancies = '';
  set setNumberOfVacancies(String vacancies) {
    numberOfVacancies = vacancies;
    notifyListeners();
  }

  //job duration
  String jobDuration = '';
  set setJobDuration(String duration) {
    jobDuration = duration;
    notifyListeners();
  }

//expected starttime
  String expectedStartTime = '';
  set setExpectedStartTime(String startTime) {
    expectedStartTime = startTime;
    notifyListeners();
  }

  //expected salary
  String expectedSalary = '';
  set setExpectedSalary(String value) {
    expectedSalary = value;
    notifyListeners();
  }

//required skills
  String requiredSkills = '';
  set setRequiredSkills(String skills) {
    requiredSkills = skills;
    notifyListeners();
  }

  //job description
  String jobDescription = '';
  set setJobDescription(String description) {
    jobDescription = description;
    notifyListeners();
  }

  // job responsibilities
  String jobResponsibilities = '';
  String get getJobResponsibilities => jobResponsibilities;
  set setJobResponsibilitiesFun(String responsibilities) {
    jobResponsibilities = responsibilities;
    print("objectresponsbiltes: $jobResponsibilities");
    notifyListeners();
  }

  String qualifications = '';
  String get getqualifications => qualifications;
  set setqualificationsFun(String value) {
    qualifications = value;
    print("objectresponsbiltes: $qualifications");
    notifyListeners();
  }

  //------ Company details ------//
  //interview location
  String interviewLocation = '';
  set setInterviewLocation(String location) {
    interviewLocation = location;
    notifyListeners();
  }

  //company size
  String companySize = '';
  set setCompanySize(String size) {
    companySize = size;
    notifyListeners();
  }

  //industry type
  String industryType = '';
  set setIndustryType(String type) {
    industryType = type;
    notifyListeners();
  }

  //company address
  String companyAddress = '';
  set setCompanyAddress(String address) {
    companyAddress = address;
    notifyListeners();
  }

  //contact person name
  String contactPersonName = '';
  set setContactPersonName(String name) {
    contactPersonName = name;
    notifyListeners();
  }

  //contact person number
  String contactPersonNumber = '';
  set setContactPersonNumber(String number) {
    contactPersonNumber = number;
    notifyListeners();
  }

  //perks
  String perks = '';
  set setPerks(String value) {
    perks = value;
    notifyListeners();
  }

//prefred loaction
  String preferredLang = '';
  set setPreferredLang(String lang) {
    preferredLang = lang;
    print("Preferred Language: $preferredLang");
    notifyListeners();
  }

// multiple location
  String multipleLocation = '';
  set setmutipleLocation(String location) {
    multipleLocation = location;
    print("Multiple Location: $multipleLocation");
    notifyListeners();
  }
  // List<String> _multipleLocationList = [];

  // void setmutipleLocationList(List<String> locations) {
  //   _multipleLocationList = locations;
  //   print("Multiple Locations: $_multipleLocationList");
  //   notifyListeners();
  // }

  // List<String> get multipleLocationList => _multipleLocationList;

  // modes of apply
  List<String> modesofApplyList = [
    'Online Application Portal',
    "Walk-in/Application in Person",
    "Company Website",
    "Social Media",
  ];
  String modesapply = '';

  void setModeOfApplies(String type) {
    modesapply = type;
    notifyListeners();
  }

  //jobtypes
  List<String> jobTypesList = [
    'Full-time',
    'Part-time',
    'Contract',
    'Internship',
    'Temporary',
    'Freelance',
    'volunteer',
    'Project-based'
  ];
  String jobtypeSelect = '';

  void setJobTypeFun(String type) {
    jobtypeSelect = type;
    notifyListeners();
  }

//work mode
  List<String> workModeList = [
    'On-site',
    'Remote',
    'Hybrid',
    "Field-Work",
    "Flexible"
  ];
  String workModeSelect = '';

  void setWorkModeFun(String type) {
    workModeSelect = type;
    print("Work Mode Selected: $workModeSelect");
    notifyListeners();
  }

  //perks interview location

//interview loaction
  String perkInterviewLocation = '';
  set setPerkInterviewLocation(String location) {
    perkInterviewLocation = location;
    notifyListeners();
  }

//hr contact number
  String hrContactNumber = '';
  set setHrContactNumber(String number) {
    hrContactNumber = number;
    notifyListeners();
  }

  //job category
  String jobCategoryId = "";
  set setJobCatFun(String val) {
    jobCategoryId = val;
    notifyListeners();
  }

  final List<String> _selectedLanguages = [];

  List<String> get selectedLanguages => _selectedLanguages;

  void setSelectedLanguages(List<String> value) {
    _selectedLanguages
      ..clear()
      ..addAll(value);
    print("selected languages: $_selectedLanguages");
    notifyListeners();
  }

  // Available languages
  final List<String> availableLanguages = [
    'English',
    'Hindi',
    'Tamil',
    'Telugu',
    'Kannada',
    'Malayalam',
    'Bengali',
    'Marathi',
    'Gujarati',
    'Punjabi'
  ];
  String? skillcategoryId; // Change to nullable String
  String? get skillgetCategoryId => skillcategoryId;
  void setSkillsCategoryId(String? id) {
    // Make parameter nullable
    skillcategoryId = id;
    print("skill Require Id : $skillcategoryId");
    notifyListeners();
  }

  List<String> selectedSkillIds = [];

  void setSelectedSkills(List<String> ids) {
    selectedSkillIds = ids;
    print("skills idss :- $selectedSkillIds");
    notifyListeners();
  }

  List<String> get getSelectedSkillIds => selectedSkillIds;
  List<dynamic> findSkillsList = [];
  List<dynamic> get getfindSkillsList => findSkillsList;
  Future<void> GetSkillsByFindJobCategory() async {
    _isLoading = true;
    notifyListeners();
    try {
      final params = {
        'category_id': skillcategoryId.toString(),
      };
      final response = await apiApi().GetSkillsByFindJobCategory(params);
      if (response['status'] == "OK") {
        findSkillsList = response['details'];
        // Update findSkillsList instead of findJobSkillsList
        print("skills response: $findSkillsList");

        _isLoading = false;
        notifyListeners();
      } else if (response['status'] == "NOK") {
        findSkillsList = [];
        _isLoading = false;
        notifyListeners();
        // print("response >> $response['']");
        print("NOKKK");

        Twl.showErrorSnackbar("${response['error']}");
      }
    } catch (e) {
      print('Error: $e');
    }
  }

// without category id

  List<String> selectedfilterSkills = [];

  void setSelectedSkillsFun(List<String> ids) {
    selectedfilterSkills = ids;
    print("skills idss :- $selectedfilterSkills");
    notifyListeners();
  }

  List<String> get getselectedfilterSkills => selectedfilterSkills;
  List<dynamic> filterSkillsList = [];
  List<dynamic> get getfilterSkillsList => findSkillsList;
  Future<void> GetFilterSkillsByFindJobCategory() async {
    _isLoading = true;
    notifyListeners();
    try {
      final Map<String, dynamic> params = {};
      final response = await apiApi().GetSkillsByFindJobCategory(params);
      if (response['status'] == "OK") {
        findSkillsList = response['details'];
        // Update findSkillsList instead of findJobSkillsList
        print("skills response: $findSkillsList");

        _isLoading = false;
        notifyListeners();
      } else if (response['status'] == "NOK") {
        findSkillsList = [];
        _isLoading = false;
        notifyListeners();
        // print("response >> $response['']");
        print("NOKKK");

        Twl.showErrorSnackbar("${response['error']}");
      }
    } catch (e) {
      print('Error: $e');
    }
  }

//-------------- image uploader ------
  File? _logoFile;

  File? get getLogoFile => _logoFile;

  Future<void> pickResume() async {
    final result = await FilePicker.platform.pickFiles(
      type: FileType.custom,
      allowedExtensions: ['pdf', 'doc', 'docx'],
    );

    if (result != null && result.files.single.path != null) {
      _logoFile = File(result.files.single.path!);
      notifyListeners();
    }
  }

  void clearResume() {
    _logoFile = null;
    notifyListeners();
  }

//====================== employer api -----------------
  bool _isLoading = false;
  bool get getLoading => _isLoading;
  Future<void> RegisterEmployer(BuildContext context) async {
    print("Skills Names :-${selectedSkillIds}");
    print("multipleLocationList: $multipleLocation");
    print("image file: ${_logoFile?.path}");

    final jobCategoryId = context.read<FindJobCatgoriesProvider>().categoryId;

    _isLoading = true;
    notifyListeners();
    try {
      final params = {
        'preferred_languages': preferredLang.toString(),
        'interview_location': interviewLocation.toLowerCase(),
        'company_name': companyName.toLowerCase(),
        'company_size': companySize.toLowerCase(),
        'company_address': companyAddress.toLowerCase(),
        'contact_person': contactPersonName.toLowerCase(),
        'contact_number': contactPersonNumber.toString(),
        'job_category': jobCategoryId.toString(),
        'job_title': jobTitle.toLowerCase(),
        'job_locations': multipleLocation.toLowerCase(),
        'experience': minimumExperience.toLowerCase(),
        'vacancies': numberOfVacancies.toString(),
        'job_duration': jobDuration.toString(),
        'start_time': expectedStartTime.toString(),
        'salary': expectedSalary.toString(),
        'required_skills': selectedSkillIds,
        'job_description': jobDescription.toLowerCase(),
        'perks': perks.toLowerCase(),
        'mode_of_apply': modesapply.toString(),
        'hr_contact': hrContactNumber.toString(),
        "job_type": jobtypeSelect.toString(),
        "work_mode": workModeSelect.toString(),
        "logo": _logoFile.toString(),
        "responsibilities": jobResponsibilities.toLowerCase(),
        "qualification": qualifications.toLowerCase(),
        "optional_skills": optionalSkills

        // _logoFile != null
        //     ? base64Encode(_logoFile!.readAsBytesSync())
        //     : null,
      };
      final response = await apiApi().RegisterEmployer(params);
      print(response);
      if (response['status'] == "OK") {
        // _quickServiceList = response['details'].toString();
        Twl.navigateToScreenAnimated(const FormSubmitSucces(),
            context: context);
        _isLoading = false;
        notifyListeners();
      } else if (response['status'] == "NOK") {
        _isLoading = false;
        notifyListeners();
        // print("response >> $response['']");
        print("NOKKK");

        Twl.showErrorSnackbar("${response['error']}");
      }
    } catch (e) {
      print('Error: $e');
    }
  }
}
