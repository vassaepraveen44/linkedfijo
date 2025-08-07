import 'package:flutter_starter_kit/services/storage_service.dart';
import 'package:quickapi/quickapi.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../apiConstants.dart';

class apiApi {
  final QuickApi _api = QuickApi(baseUrl: ApiConstants.baseUrl);

  Future<dynamic> SendOtp(Map<String, String> params) async {
    try {
      final result = await _api
          .typePostMultipart(ApiConstants.SEND_OTP, params, headers: {}, []);
      print("URL is >>>${ApiConstants.baseUrl}${ApiConstants.SEND_OTP}");
      print("params >>>$params");
      return result;
    } catch (e) {
      throw Exception('Error: \function(){i.e(t,r,s,arguments)}');
    }
  }

  Future<dynamic> VerifyOtp(Map<String, String> params) async {
    try {
      final result = await _api
          .typePostMultipart(ApiConstants.VERIFY_OTP, params, headers: {}, []);
      print("URL is >>>${ApiConstants.baseUrl}${ApiConstants.VERIFY_OTP}");
      print("params >>>$params");
      return result;
    } catch (e) {
      print("URL is >>>${ApiConstants.baseUrl}${ApiConstants.VERIFY_OTP}");
      print("params >>>$params");
      throw Exception('Error: \function(){i.e(t,r,s,arguments)}');
    }
  }

  Future<dynamic> Check() async {
    final SharedPreferences prefs = await SharedPreferences.getInstance();
    final authCode = prefs.get("authCode") ?? "1";
    try {
      final result =
          await _api.typeGet(ApiConstants.CHECK + authCode.toString());
      print(
          "URL Check is >>>${ApiConstants.baseUrl}${ApiConstants.CHECK + authCode.toString()}");
      return result;
    } catch (e) {
      throw Exception('Error: \function(){i.e(t,r,s,arguments)}');
    }
  }

  Future<dynamic> providerCheck() async {
    final SharedPreferences prefs = await SharedPreferences.getInstance();
    final authCode = prefs.get("authCode") ?? "1";
    try {
      final result =
          await _api.typeGet(ApiConstants.CHECK + authCode.toString());
      print(
          "URL providerrrCheck is >>>${ApiConstants.baseUrl}${ApiConstants.CHECK + authCode.toString()}");
      return result;
    } catch (e) {
      throw Exception('Error: \function(){i.e(t,r,s,arguments)}');
    }
  }

  Future<dynamic> UpdateProfile(Map<String, String> params) async {
    final SharedPreferences prefs = await SharedPreferences.getInstance();
    final authCode = prefs.get("authCode") ?? "1";
    print(
        "URL is >>>${ApiConstants.baseUrl}${ApiConstants.UPDATE_PROFILE}${authCode}");
    print("update profile params : $params");
    try {
      final result = await _api.typePostMultipart(
          ApiConstants.UPDATE_PROFILE + authCode.toString(),
          params,
          headers: {},
          []);
      print(
          "URL is >>>${ApiConstants.baseUrl}${ApiConstants.UPDATE_PROFILE + authCode.toString()}");
      print("params >>>$params");
      return result;
    } catch (e) {
      throw Exception('Error: \function(){i.e(t,r,s,arguments)}');
    }
  }

  Future<dynamic> Logout() async {
    final SharedPreferences prefs = await SharedPreferences.getInstance();
    final authCode = prefs.get("authCode") ?? "1";
    try {
      final result =
          await _api.typeGet(ApiConstants.LOGOUT + authCode.toString());
      print(
          "URL is >>>${ApiConstants.baseUrl}${ApiConstants.LOGOUT + authCode.toString()}");
      return result;
    } catch (e) {
      print(
          "URL is >>>${ApiConstants.baseUrl}${ApiConstants.LOGOUT + authCode.toString()}");
      throw Exception('Error: \function(){i.e(t,r,s,arguments)}');
    }
  }

  Future<dynamic> GetAllServiceCategories(Map<String, String> params) async {
    final SharedPreferences prefs = await SharedPreferences.getInstance();
    final authCode = prefs.get("authCode") ?? "1";
    print(
        "URL is >>>${ApiConstants.baseUrl}${ApiConstants.GET_ALL_FIND_JOB_CATEGORIES}${authCode}");
    print("search param :$params");
    try {
      final result = await _api.typePostMultipart(
          ApiConstants.GET_ALL_SERVICE_CATEGORIES + authCode.toString(),
          params.map((key, value) => MapEntry(key, value.toString())),
          headers: {},
          []);
      print(
          "URL is >>>${ApiConstants.baseUrl}${ApiConstants.GET_ALL_SERVICE_CATEGORIES + authCode.toString()}");

      return result;
    } catch (e) {
      throw Exception('Error: \function(){i.e(t,r,s,arguments)}');
    }
  }

  Future<dynamic> GetAllFindJobCategories(
      {required String page, required String search}) async {
    final SharedPreferences prefs = await SharedPreferences.getInstance();
    final authCode = prefs.get("authCode") ?? "1";
    print(
        "URL is >>>${ApiConstants.baseUrl}${ApiConstants.GET_ALL_FIND_JOB_CATEGORIES}${authCode}&page=${page}&search=$search");
    try {
      final result = await _api.typeGet(
          "${ApiConstants.GET_ALL_FIND_JOB_CATEGORIES}${authCode}&page=${page}&search=$search");
      return result;
    } catch (e) {
      throw Exception('Error: Failed to fetch job categories');
    }
  }

//------------ job categories -------
  Future<dynamic> GetJobCategories({required String search}) async {
    final SharedPreferences prefs = await SharedPreferences.getInstance();
    final authCode = prefs.get("authCode") ?? "1";
    print(
        "URL is >>>${ApiConstants.baseUrl}${ApiConstants.GET_ALL_FIND_JOB_CATEGORIES}${authCode}&search=$search");
    try {
      final result = await _api.typeGet(
          "${ApiConstants.GET_ALL_FIND_JOB_CATEGORIES}${authCode}&search=$search");
      return result;
    } catch (e) {
      throw Exception('Error: Failed to fetch job categories');
    }
  }

  Future<dynamic> MyProfile() async {
    // final SharedPreferences prefs = await SharedPreferences.getInstance();
    final authCode = StorageService.getString("authCode");
    print(
        "URL is >>>${ApiConstants.baseUrl}${ApiConstants.MY_PROFILE}${authCode}");

    try {
      final result =
          await _api.typeGet(ApiConstants.MY_PROFILE + authCode.toString());
      return result;
    } catch (e) {
      throw Exception('Error: \function(){i.e(t,r,s,arguments)}');
    }
  }

  Future<dynamic> AvailabilityDays() async {
    final authCode = StorageService.getString("authCode");
    try {
      final result = await _api
          .typeGet(ApiConstants.AVAILABILITY_DAYS + authCode.toString());
      return result;
    } catch (e) {
      throw Exception('Error: \function(){i.e(t,r,s,arguments)}');
    }
  }

  Future<dynamic> GetAppContentBasedOnType(Map<String, String> params) async {
    final authCode = StorageService.getString("authCode") ?? "1";
    print(
        "URL is >>>${ApiConstants.baseUrl}${ApiConstants.GET_BANNERS_BASED_ON_TYPE}${authCode}");
    print("respnse >> $params");

    try {
      final result = await _api.typePostMultipart(
          ApiConstants.GET_APP_CONTENT_BASED_ON_TYPE + authCode.toString(),
          params.map((key, value) => MapEntry(key, value.toString())),
          headers: {},
          []);

      return result;
    } catch (e) {
      throw Exception('Error: \function(){i.e(t,r,s,arguments)}');
    }
  }

  Future<dynamic> GetBannersBasedOnType(Map<String, String> params) async {
    final authCode = StorageService.getString("authCode") ?? "1";
    print(
        "URL is >>>${ApiConstants.baseUrl}${ApiConstants.GET_BANNERS_BASED_ON_TYPE}${authCode}");
    try {
      final result = await _api.typePostMultipart(
          ApiConstants.GET_BANNERS_BASED_ON_TYPE + authCode.toString(),
          params,
          headers: {},
          []);
      return result;
    } catch (e) {
      throw Exception('Error: \function(){r.e(t,i,s,arguments)}');
    }
  }

  //domestic
  Future<dynamic> GetAllFindJobGroupCategories(
      {required String page,
      required String search,
      required String domesticGroup}) async {
    final SharedPreferences prefs = await SharedPreferences.getInstance();
    final authCode = prefs.get("authCode") ?? "1";
    print(
        "URL is >>>${ApiConstants.baseUrl}${ApiConstants.GET_ALL_FIND_JOB_CATEGORIES}${authCode}&page=${page}&search=$search&group=$domesticGroup");
    try {
      final result = await _api.typeGet(
          "${ApiConstants.GET_ALL_FIND_JOB_CATEGORIES}${authCode}&page=${page}&search=$search&group=$domesticGroup");
      return result;
    } catch (e) {
      throw Exception('Error: Failed to fetch job categories');
    }
  }

  Future<dynamic> GetSkillsByServiceCategory(Map<String, String> params) async {
    final authCode = StorageService.getString("authCode") ?? "1";
    print(
        "URL is >>>${ApiConstants.baseUrl}${ApiConstants.GET_SKILLS_BY_SERVICE_CATEGORY}${authCode.toString()}");
    print("params Service Skills >>>$params");
    try {
      final result = await _api.typePostMultipart(
          ApiConstants.GET_SKILLS_BY_SERVICE_CATEGORY + authCode.toString(),
          params,
          headers: {},
          []);
      return result;
    } catch (e) {
      throw Exception('Error: \function(){r.e(t,i,s,arguments)}');
    }
  }

  Future<dynamic> RegisterServiceProvider(Map<String, dynamic> params) async {
    final authCode = StorageService.getString("authCode") ?? "1";
    print(
        "URL is >>>${ApiConstants.baseUrl}${ApiConstants.REGISTER_SERVICE_PROVIDER}${authCode}");
    print("params>>>>>>>>>>>>> $params");
    try {
      final result = await _api.typePostMultipart(
          ApiConstants.REGISTER_SERVICE_PROVIDER + authCode.toString(),
          params.map((key, value) => MapEntry(key, value.toString())),
          headers: {},
          []);
      return result;
    } catch (e) {
      throw Exception('Error: \function(){r.e(t,i,s,arguments)}');
    }
  }

  Future<dynamic> UpdateLocation(Map<String, dynamic> params) async {
    final authCode = StorageService.getString("authCode") ?? "1";
    print(
        "URL is >>>${ApiConstants.baseUrl}${ApiConstants.UPDATE_LOCATION}${authCode}");
    print("params>>>>>>>>>>>>> $params");
    try {
      final result = await _api.typePostMultipart(
          ApiConstants.UPDATE_LOCATION + authCode,
          params.map((key, value) => MapEntry(key, value.toString())),
          headers: {},
          []);
      return result;
    } catch (e) {
      throw Exception('Error: \function(){r.e(t,i,s,arguments)}');
    }
  }

  Future<dynamic> GetNearbyServiceProviders(Map<String, dynamic> params) async {
    final authCode = StorageService.getString("authCode") ?? "1";
    print(
        "URL is >>>${ApiConstants.baseUrl}${ApiConstants.GET_NEARBY_SERVICE_PROVIDERS}${authCode}");
    print("params>>>>>>>>>>>>> $params");
    try {
      final result = await _api.typePostMultipart(
          ApiConstants.GET_NEARBY_SERVICE_PROVIDERS + authCode,
          params.map((key, value) => MapEntry(key, value.toString())),
          headers: {},
          []);
      return result;
    } catch (e) {
      throw Exception('Error: \function(){r.e(t,i,s,arguments)}');
    }
  }

  Future<dynamic> ViewServiceProviderProfile(
      Map<String, dynamic> params) async {
    final authCode = StorageService.getString("authCode") ?? "1";
    print(
        "URL is >>>${ApiConstants.baseUrl}${ApiConstants.VIEW_SERVICE_PROVIDER_PROFILE}${authCode}");
    print("params>>>>>>>>>>>>> $params");
    try {
      final result = await _api.typePostMultipart(
          ApiConstants.VIEW_SERVICE_PROVIDER_PROFILE + authCode,
          params.map((key, value) => MapEntry(key, value.toString())),
          headers: {},
          []);
      return result;
    } catch (e) {
      throw Exception('Error: \function(){r.e(t,i,s,arguments)}');
    }
  }

// top services
  Future<dynamic> GetTopServiceCategories(Map<String, dynamic> params) async {
    final SharedPreferences prefs = await SharedPreferences.getInstance();
    final authCode = prefs.get("authCode") ?? "1";
    print(
        "URL is >>>${ApiConstants.baseUrl}${ApiConstants.GET_ALL_SERVICE_CATEGORIES + authCode.toString()}");
    print("params>>>>>>>>>>>>> $params");
    try {
      final result = await _api.typePostMultipart(
          ApiConstants.GET_ALL_SERVICE_CATEGORIES + authCode.toString(),
          params.map((key, value) => MapEntry(key, value.toString())),
          headers: {},
          []);
      print(
          "URL is >>>${ApiConstants.baseUrl}${ApiConstants.GET_ALL_SERVICE_CATEGORIES + authCode.toString()}");

      return result;
    } catch (e) {
      throw Exception('Error: \function(){i.e(t,r,s,arguments)}');
    }
  }

  // most used services
  Future<dynamic> GetMostUsedServiceCategories(
      Map<String, dynamic> params) async {
    final SharedPreferences prefs = await SharedPreferences.getInstance();
    final authCode = prefs.get("authCode") ?? "1";
    print(
        "URL MOst Used services is >>>${ApiConstants.baseUrl}${ApiConstants.GET_ALL_SERVICE_CATEGORIES + authCode.toString()}");
    print("params>>>>>>>>>>>>> $params");
    try {
      final result = await _api.typePostMultipart(
          ApiConstants.GET_ALL_SERVICE_CATEGORIES + authCode.toString(),
          params.map((key, value) => MapEntry(key, value.toString())),
          headers: {},
          []);
      print(
          "URL is >>>${ApiConstants.baseUrl}${ApiConstants.GET_ALL_SERVICE_CATEGORIES + authCode.toString()}");

      return result;
    } catch (e) {
      throw Exception('Error: \function(){i.e(t,r,s,arguments)}');
    }
  }

  Future<dynamic> RegisterEmployer(Map<String, dynamic> params) async {
    final authCode = StorageService.getString("authCode") ?? "1";
    print(
        "URL is >>>${ApiConstants.baseUrl}${ApiConstants.GET_ALL_SERVICE_CATEGORIES + authCode.toString()}");
    print(" register employer params>>>>>>>>>>>>> $params");
    try {
      final result = await _api.typePostMultipart(
          ApiConstants.REGISTER_EMPLOYER + authCode.toString(),
          params.map((key, value) => MapEntry(key, value.toString())),
          headers: {},
          []);
      return result;
    } catch (e) {
      throw Exception('Error: \function(){r.e(t,i,s,arguments)}');
    }
  }

  Future<dynamic> HireNow(Map<String, dynamic> params) async {
    final authCode = StorageService.getString("authCode") ?? "1";
    print(
        "URL is >>>${ApiConstants.baseUrl}${ApiConstants.HIRE_NOW + authCode.toString()}");
    print(" Hire profile params>>>>>>>>>>>>> $params");
    try {
      final result = await _api.typePostMultipart(
          ApiConstants.HIRE_NOW + authCode.toString(),
          params.map((key, value) => MapEntry(key, value.toString())),
          headers: {},
          []);
      return result;
    } catch (e) {
      throw Exception('Error: \function(){r.e(t,i,s,arguments)}');
    }
  }

  Future<dynamic> ViewProviderReviews(Map<String, dynamic> params) async {
    final authCode = StorageService.getString("authCode") ?? "1";
    print(
        "URL is >>>${ApiConstants.baseUrl}${ApiConstants.VIEW_PROVIDER_REVIEWS + authCode.toString()}");
    print("  review rating params>>>>>>>>>>>>> $params");
    try {
      final result = await _api.typePostMultipart(
          ApiConstants.VIEW_PROVIDER_REVIEWS + authCode.toString(),
          params.map((key, value) => MapEntry(key, value.toString())),
          headers: {},
          []);
      return result;
    } catch (e) {
      throw Exception('Error: \function(){r.e(t,i,s,arguments)}');
    }
  }

  Future<dynamic> HomeSearch(Map<String, dynamic> params) async {
    final authCode = StorageService.getString("authCode") ?? "1";
    print(
        "URL is >>>${ApiConstants.baseUrl}${ApiConstants.VIEW_PROVIDER_REVIEWS + authCode.toString()}");
    print("  Home search params>>>>>>>>>>>>> $params");
    try {
      final result = await _api.typePostMultipart(
          ApiConstants.HOME_SEARCH + authCode.toString(),
          params.map((key, value) => MapEntry(key, value.toString())),
          headers: {},
          []);
      return result;
    } catch (e) {
      throw Exception('Error: \function(){r.e(t,i,s,arguments)}');
    }
  }

  Future<dynamic> GetFavoriteCategories() async {
    final authCode = StorageService.getString("authCode") ?? "1";
    print(
        "URL is >>>${ApiConstants.baseUrl}${ApiConstants.GET_FAVORITE_CATEGORIES + authCode.toString()}");

    try {
      final result = await _api
          .typeGet(ApiConstants.GET_FAVORITE_CATEGORIES + authCode.toString());
      return result;
    } catch (e) {
      throw Exception('Error: \function(){r.e(t,i,s,arguments)}');
    }
  }

  Future<dynamic> ToggleFavoriteCategory(Map<String, dynamic> params) async {
    final authCode = StorageService.getString("authCode") ?? "1";
    print(
        "URL is >>>${ApiConstants.baseUrl}${ApiConstants.TOGGLE_FAVORITE_CATEGORY + authCode.toString()}");
    print("toggle params : $params");
    try {
      final result = await _api.typePostMultipart(
          ApiConstants.TOGGLE_FAVORITE_CATEGORY + authCode.toString(),
          params.map((key, value) => MapEntry(key, value.toString())),
          headers: {},
          []);
      return result;
    } catch (e) {
      throw Exception('Error: \function(){r.e(t,i,s,arguments)}');
    }
  }

  Future<dynamic> ManageJobs(Map<String, dynamic> params) async {
    final authCode = StorageService.getString("authCode") ?? "1";
    print(
        "URL is >>>${ApiConstants.baseUrl}${ApiConstants.MANAGE_JOBS + authCode.toString()}");
    print("active jobs >> params : $params");
    try {
      final result = await _api.typePostMultipart(
          ApiConstants.MANAGE_JOBS + authCode.toString(),
          params.map((key, value) => MapEntry(key, value.toString())),
          headers: {},
          []);
      return result;
    } catch (e) {
      throw Exception('Error: \function(){r.e(t,i,s,arguments)}');
    }
  }

  Future<dynamic> GroupedServiceCategories() async {
    final authCode = StorageService.getString("authCode") ?? "1";
    print(
        "URL is >>>${ApiConstants.baseUrl}${ApiConstants.GROUPED_SERVICE_CATEGORIES + authCode.toString()}");
    try {
      final result = await _api.typeGet(
          ApiConstants.GROUPED_SERVICE_CATEGORIES + authCode.toString());
      return result;
    } catch (e) {
      throw Exception('Error: \function(){r.e(t,i,s,arguments)}');
    }
  }

  Future<dynamic> UpdateJobStatus(Map<String, dynamic> params) async {
    final authCode = StorageService.getString("authCode") ?? "1";
    print(
        "URL is >>>${ApiConstants.baseUrl}${ApiConstants.UPDATE_JOB_STATUS + authCode.toString()}");
    try {
      final result = await _api.typePostMultipart(
          ApiConstants.UPDATE_JOB_STATUS + authCode.toString(),
          params.map((key, value) => MapEntry(key, value.toString())),
          headers: {},
          []);
      return result;
    } catch (e) {
      throw Exception('Error: \function(){r.e(t,i,s,arguments)}');
    }
  }

  Future<dynamic> HiredHistory(Map<String, dynamic> params) async {
    final authCode = StorageService.getString("authCode") ?? "1";
    print(
        "URL is >>>${ApiConstants.baseUrl}${ApiConstants.HIRED_HISTORY + authCode.toString()}");
    print("Search >> params : $params");
    try {
      final result = await _api.typePostMultipart(
          ApiConstants.HIRED_HISTORY + authCode.toString(),
          params.map((key, value) => MapEntry(key, value.toString())),
          headers: {},
          []);
      return result;
    } catch (e) {
      throw Exception('Error: \function(){r.e(t,i,s,arguments)}');
    }
  }

  Future<dynamic> SubmitProviderReview(Map<String, dynamic> params) async {
    final authCode = StorageService.getString("authCode") ?? "1";
    print(
        "URL is >>>${ApiConstants.baseUrl}${ApiConstants.SUBMIT_PROVIDER_REVIEW + authCode.toString()}");
    print("Search >> params : $params");
    try {
      final result = await _api.typePostMultipart(
          ApiConstants.SUBMIT_PROVIDER_REVIEW + authCode.toString(),
          params.map((key, value) => MapEntry(key, value.toString())),
          headers: {},
          []);
      return result;
    } catch (e) {
      throw Exception('Error: \function(){r.e(t,i,s,arguments)}');
    }
  }

  Future<dynamic> Dashboard(Map<String, dynamic> params) async {
    final authCode = StorageService.getString("authCode") ?? "1";
    print(
        "URL is >>>${ApiConstants.baseUrl}${ApiConstants.DASHBOARD + authCode.toString()}");
    print("Dashboard Active or Inactive >> params : $params");
    try {
      final authCode = StorageService.getString("authCode") ?? "1";
      final result = await _api.typePostMultipart(
          ApiConstants.DASHBOARD + authCode.toString(),
          params.map((key, value) => MapEntry(key, value.toString())),
          headers: {},
          []);
      return result;
    } catch (e) {
      throw Exception('Error: \function(){r.e(t,i,s,arguments)}');
    }
  }

  Future<dynamic> ToggleProviderStatus(Map<String, dynamic> params) async {
    final authCode = StorageService.getString("authCode") ?? "1";
    print(
        "URL is >>>${ApiConstants.baseUrl}${ApiConstants.TOGGLE_PROVIDER_STATUS + authCode.toString()}");
    print("Dashboard Toggle >> params : $params");
    try {
      final result = await _api.typePostMultipart(
          ApiConstants.TOGGLE_PROVIDER_STATUS + authCode.toString(),
          params.map((key, value) => MapEntry(key, value.toString())),
          headers: {},
          []);
      return result;
    } catch (e) {
      throw Exception('Error: \function(){r.e(t,i,s,arguments)}');
    }
  }

  Future<dynamic> GetServiceProviderDetails(Map<String, dynamic> params) async {
    final authCode = StorageService.getString("authCode") ?? "1";
    print(
        "URL is >>>${ApiConstants.baseUrl}${ApiConstants.GET_SERVICE_PROVIDER_DETAILS + authCode.toString()}");
    print("Get provider Details >> params : $params");
    try {
      final result = await _api.typePostMultipart(
          ApiConstants.GET_SERVICE_PROVIDER_DETAILS + authCode.toString(),
          params.map((key, value) => MapEntry(key, value.toString())),
          headers: {},
          []);
      return result;
    } catch (e) {
      throw Exception('Error: \function(){r.e(t,i,s,arguments)}');
    }
  }

  Future<dynamic> VoteHelpful(Map<String, dynamic> params) async {
    final authCode = StorageService.getString("authCode") ?? "1";
    print(
        "URL is >>>${ApiConstants.baseUrl}${ApiConstants.VOTE_HELPFUL + authCode.toString()}");
    print("Vote Details >> params : $params");
    try {
      final result = await _api.typePostMultipart(
          ApiConstants.VOTE_HELPFUL + authCode.toString(),
          params.map((key, value) => MapEntry(key, value.toString())),
          headers: {},
          []);
      return result;
    } catch (e) {
      throw Exception('Error: \function(){r.e(t,i,s,arguments)}');
    }
  }

  Future<dynamic> UpdateServiceProvider(Map<String, dynamic> params) async {
    final authCode = StorageService.getString("authCode") ?? "1";
    print(
        " URL is UPDATE SERVICE PROVIDER >>>${ApiConstants.baseUrl}${ApiConstants.UPDATE_SERVICE_PROVIDER + authCode.toString()}");
    print("UPdate service Details >> params : $params");
    try {
      final result = await _api.typePostMultipart(
          ApiConstants.UPDATE_SERVICE_PROVIDER + authCode.toString(),
          params.map((key, value) => MapEntry(key, value.toString())),
          headers: {},
          []);
      return result;
    } catch (e) {
      throw Exception('Error: \function(){r.e(t,i,s,arguments)}');
    }
  }

  Future<dynamic> GetSkillsByFindJobCategory(
      Map<String, dynamic> params) async {
    final authCode = StorageService.getString("authCode") ?? "1";
    print(
        " URL is Employer required skill >>>${ApiConstants.baseUrl}${ApiConstants.GET_SKILLS_BY_FIND_JOB_CATEGORY + authCode.toString()}");
    print("Employer required skill Details >> params : $params");
    try {
      final result = await _api.typePostMultipart(
          ApiConstants.GET_SKILLS_BY_FIND_JOB_CATEGORY + authCode.toString(),
          params.map((key, value) => MapEntry(key, value.toString())),
          headers: {},
          []);
      return result;
    } catch (e) {
      throw Exception('Error: \function(){r.e(t,i,s,arguments)}');
    }
  }

  Future<dynamic> HomeJobListings(
      {required String page, required String search}) async {
    final authCode = StorageService.getString("authCode") ?? "1";
    print(
        "URL is HomeJobListings >>>${ApiConstants.baseUrl}${ApiConstants.HOME_JOB_LISTINGS}${authCode}&page=${page}&search=$search");
    try {
      final result = await _api.typeGet(
          "${ApiConstants.HOME_JOB_LISTINGS}${authCode}&page=${page}&search=$search");
      return result;
    } catch (e) {
      throw Exception('Error: \function(){r.e(t,i,s,arguments)}');
    }
  }

  Future<dynamic> HomeJobListingsFilter(Map<String, dynamic> params) async {
    final authCode = StorageService.getString("authCode") ?? "1";
    print(
        "URL is HomeJobListings filter >>>${ApiConstants.baseUrl}${ApiConstants.HOME_JOB_LISTINGS}${authCode.toString()}");
    try {
      final result = await _api.typePostMultipart(
          ApiConstants.HOME_JOB_LISTINGS + authCode.toString(),
          params.map((key, value) => MapEntry(key, value.toString())),
          headers: {},
          []);
      return result;
    } catch (e) {
      throw Exception('Error: \function(){r.e(t,i,s,arguments)}');
    }
  }

  Future<dynamic> ToggleBookmarkJob(Map<String, dynamic> params) async {
    final authCode = StorageService.getString("authCode") ?? "1";
    print(
        " URL is bookmark >>>${ApiConstants.baseUrl}${ApiConstants.TOGGLE_BOOKMARK_JOB + authCode.toString()}");
    print(" book mark > params : $params");
    try {
      final result = await _api.typePostMultipart(
          ApiConstants.TOGGLE_BOOKMARK_JOB + authCode.toString(),
          params.map((key, value) => MapEntry(key, value.toString())),
          headers: {},
          []);
      return result;
    } catch (e) {
      throw Exception('Error: \function(){r.e(t,i,s,arguments)}');
    }
  }

  Future<dynamic> ViewJobPost(Map<String, dynamic> params) async {
    final authCode = StorageService.getString("authCode") ?? "1";
    print(
        " URL is Job view details >>>${ApiConstants.baseUrl}${ApiConstants.VIEW_JOB_POST + authCode.toString()}");
    print("Job view details >> params : $params");
    try {
      final result = await _api.typePostMultipart(
          ApiConstants.VIEW_JOB_POST + authCode.toString(),
          params.map((key, value) => MapEntry(key, value.toString())),
          headers: {},
          []);
      return result;
    } catch (e) {
      throw Exception('Error: \function(){r.e(t,i,s,arguments)}');
    }
  }

  Future<dynamic> ListBookmarkedJobs(Map<String, dynamic> params) async {
    final authCode = StorageService.getString("authCode") ?? "1";
    print(
        " URL is Saved jobs >>>${ApiConstants.baseUrl}${ApiConstants.LIST_BOOKMARKED_JOBS + authCode.toString()}");
    print("Saved jobs >> params : $params");
    try {
      final result = await _api.typePostMultipart(
          ApiConstants.LIST_BOOKMARKED_JOBS + authCode.toString(),
          params.map((key, value) => MapEntry(key, value.toString())),
          headers: {},
          []);
      return result;
    } catch (e) {
      throw Exception('Error: \function(){r.e(t,i,s,arguments)}');
    }
  }

  // job categories view
  Future<dynamic> HomeJobViewListings(Map<String, dynamic> params) async {
    final authCode = StorageService.getString("authCode") ?? "1";
    print(
        "URL is HomeJobViewListings >>>${ApiConstants.baseUrl}${ApiConstants.HOME_JOB_LISTINGS}${authCode.toString()}");
    try {
      final result = await _api.typePostMultipart(
          ApiConstants.HOME_JOB_LISTINGS + authCode.toString(),
          params.map((key, value) => MapEntry(key, value.toString())),
          headers: {},
          []);
      return result;
    } catch (e) {
      throw Exception('Error: \function(){r.e(t,i,s,arguments)}');
    }
  }

  Future<dynamic> ViewJobseekerProfile(Map<String, dynamic> params) async {
    final authCode = StorageService.getString("authCode") ?? "1";
    print(
        "URL is jobseeker profile >>>${ApiConstants.baseUrl}${ApiConstants.VIEW_JOBSEEKER_PROFILE}${authCode.toString()}");
    try {
      final result = await _api.typePostMultipart(
          ApiConstants.VIEW_JOBSEEKER_PROFILE + authCode.toString(),
          params.map((key, value) => MapEntry(key, value.toString())),
          headers: {},
          []);
      return result;
    } catch (e) {
      throw Exception('Error: \function(){r.e(t,i,s,arguments)}');
    }
  }

  Future<dynamic> SaveWorkExperience(Map<String, dynamic> params) async {
    final authCode = StorageService.getString("authCode") ?? "1";
    print(
        "URL is save work experience >>>${ApiConstants.baseUrl}${ApiConstants.SAVE_WORK_EXPERIENCE}${authCode.toString()}");
    print("save work experience  : $params");
    try {
      final result = await _api.typePostMultipart(
          ApiConstants.SAVE_WORK_EXPERIENCE + authCode.toString(),
          params.map((key, value) => MapEntry(key, value.toString())),
          headers: {},
          []);
      return result;
    } catch (e) {
      throw Exception('Error: \function(){r.e(t,i,s,arguments)}');
    }
  }

  Future<dynamic> GetWorkExperienceById(Map<String, dynamic> params) async {
    final authCode = StorageService.getString("authCode") ?? "1";
    print(
        "URL is GET work experience >>>${ApiConstants.baseUrl}${ApiConstants.SAVE_WORK_EXPERIENCE}${authCode.toString()}");
    print("GET work experience  : $params");
    try {
      final result = await _api.typePostMultipart(
          ApiConstants.GET_WORK_EXPERIENCE_BY_ID + authCode.toString(),
          params.map((key, value) => MapEntry(key, value.toString())),
          headers: {},
          []);
      return result;
    } catch (e) {
      throw Exception('Error: \function(){r.e(t,i,s,arguments)}');
    }
  }

  Future<dynamic> SaveEducation(Map<String, dynamic> params) async {
    final authCode = StorageService.getString("authCode") ?? "1";
    print(
        "URL is Education >>>${ApiConstants.baseUrl}${ApiConstants.SAVE_EDUCATION}${authCode.toString()}");
    print("Education Save params  : $params");
    try {
      final result = await _api.typePostMultipart(
          ApiConstants.SAVE_EDUCATION + authCode.toString(),
          params.map((key, value) => MapEntry(key, value.toString())),
          headers: {},
          []);
      return result;
    } catch (e) {
      throw Exception('Error: \function(){r.e(t,i,s,arguments)}');
    }
  }

  Future<dynamic> GetEducationById(Map<String, dynamic> params) async {
    final authCode = StorageService.getString("authCode") ?? "1";
    print(
        "URL is Education >>>${ApiConstants.baseUrl}${ApiConstants.GET_EDUCATION_BY_ID}${authCode.toString()}");
    print("Education Get params  : $params");
    try {
      final result = await _api.typePostMultipart(
          ApiConstants.GET_EDUCATION_BY_ID + authCode.toString(),
          params.map((key, value) => MapEntry(key, value.toString())),
          headers: {},
          []);
      return result;
    } catch (e) {
      throw Exception('Error: \function(){r.e(t,i,s,arguments)}');
    }
  }

  Future<dynamic> DeleteEducationById(Map<String, dynamic> params) async {
    final authCode = StorageService.getString("authCode") ?? "1";
    print(
        "URL delete Education >>>${ApiConstants.baseUrl}${ApiConstants.GET_EDUCATION_BY_ID}${authCode.toString()}");
    print("Education delete params  : $params");
    try {
      final result = await _api.typePostMultipart(
          ApiConstants.DELETE_EDUCATION_BY_ID + authCode.toString(),
          params.map((key, value) => MapEntry(key, value.toString())),
          headers: {},
          []);
      return result;
    } catch (e) {
      throw Exception('Error: \function(){r.e(t,i,s,arguments)}');
    }
  }

  Future<dynamic> DeleteWorkExperienceById(Map<String, dynamic> params) async {
    final authCode = StorageService.getString("authCode") ?? "1";
    print(
        "URL work experience >>>${ApiConstants.baseUrl}${ApiConstants.DELETE_WORK_EXPERIENCE_BY_ID}${authCode.toString()}");
    print("Workspace delete params  : $params");
    try {
      final result = await _api.typePostMultipart(
          ApiConstants.DELETE_WORK_EXPERIENCE_BY_ID + authCode.toString(),
          params.map((key, value) => MapEntry(key, value.toString())),
          headers: {},
          []);
      return result;
    } catch (e) {
      throw Exception('Error: \function(){r.e(t,i,s,arguments)}');
    }
  }

  Future<dynamic> ListAppliedJobs(Map<String, dynamic> params) async {
    final authCode = StorageService.getString("authCode") ?? "1";
    print(
        "URL Appiled jobs >>>${ApiConstants.baseUrl}${ApiConstants.LIST_APPLIED_JOBS}${authCode.toString()}");
    print("applided  : $params");
    try {
      final result = await _api.typePostMultipart(
          ApiConstants.LIST_APPLIED_JOBS + authCode.toString(),
          params.map((key, value) => MapEntry(key, value.toString())),
          headers: {},
          []);
      return result;
    } catch (e) {
      throw Exception('Error: \function(){r.e(t,i,s,arguments)}');
    }
  }

  Future<dynamic> SaveSkills(Map<String, dynamic> params) async {
    final authCode = StorageService.getString("authCode") ?? "1";
    print(
        "URL Skills jobs >>>${ApiConstants.baseUrl}${ApiConstants.SAVE_SKILLS}${authCode.toString()}");
    print("skills  : $params");
    try {
      final result = await _api.typePostMultipart(
          ApiConstants.SAVE_SKILLS + authCode.toString(),
          params.map((key, value) => MapEntry(key, value.toString())),
          headers: {},
          []);
      return result;
    } catch (e) {
      throw Exception('Error: \function(){r.e(t,i,s,arguments)}');
    }
  }

  Future<dynamic> SaveLocation(Map<String, dynamic> params) async {
    final authCode = StorageService.getString("authCode") ?? "1";
    print(
        "Loaction URL >>>${ApiConstants.baseUrl}${ApiConstants.SAVE_LOCATION}${authCode.toString()}");
    print("loaction  : $params");
    try {
      final result = await _api.typePostMultipart(
          ApiConstants.SAVE_LOCATION + authCode.toString(),
          params.map((key, value) => MapEntry(key, value.toString())),
          headers: {},
          []);
      return result;
    } catch (e) {
      throw Exception('Error: \function(){r.e(t,i,s,arguments)}');
    }
  }

  Future<dynamic> GetLocation(Map<String, dynamic> params) async {
    final authCode = StorageService.getString("authCode") ?? "1";
    print(
        "Loaction URL >>>${ApiConstants.baseUrl}${ApiConstants.GET_LOCATION}${authCode.toString()}");
    print(" GET loaction  : $params");
    try {
      final result = await _api.typePostMultipart(
          ApiConstants.GET_LOCATION + authCode.toString(),
          params.map((key, value) => MapEntry(key, value.toString())),
          headers: {},
          []);
      return result;
    } catch (e) {
      throw Exception('Error: \function(){r.e(t,i,s,arguments)}');
    }
  }

  Future<dynamic> SaveLanguages(Map<String, dynamic> params) async {
    final authCode = StorageService.getString("authCode") ?? "1";
    print(
        "Loaction URL >>>${ApiConstants.baseUrl}${ApiConstants.SAVE_LANGUAGES}${authCode.toString()}");
    print(" Save Langaues  : $params");
    try {
      final result = await _api.typePostMultipart(
          ApiConstants.SAVE_LANGUAGES + authCode.toString(),
          params.map((key, value) => MapEntry(key, value.toString())),
          headers: {},
          []);
      return result;
    } catch (e) {
      throw Exception('Error: \function(){r.e(t,i,s,arguments)}');
    }
  }

  Future<dynamic> ListInvitedJobs(Map<String, dynamic> params) async {
    final authCode = StorageService.getString("authCode") ?? "1";
    print(
        "Invites URL >>>${ApiConstants.baseUrl}${ApiConstants.LIST_INVITED_JOBS}${authCode.toString()}");
    print(" List invited  : $params");
    try {
      final result = await _api.typePostMultipart(
          ApiConstants.LIST_INVITED_JOBS + authCode.toString(),
          params.map((key, value) => MapEntry(key, value.toString())),
          headers: {},
          []);
      return result;
    } catch (e) {
      throw Exception('Error: \function(){r.e(t,i,s,arguments)}');
    }
  }

  Future<dynamic> SaveCertificate(Map<String, dynamic> params) async {
    final authCode = StorageService.getString("authCode") ?? "1";
    print(
        "Invites URL >>>${ApiConstants.baseUrl}${ApiConstants.SAVE_CERTIFICATE}${authCode.toString()}");
    print(" certificate  invited  : $params");
    try {
      final result = await _api.typePostMultipart(
          ApiConstants.SAVE_CERTIFICATE + authCode.toString(),
          params.map((key, value) => MapEntry(key, value.toString())),
          headers: {},
          []);
      return result;
    } catch (e) {
      throw Exception('Error: \function(){r.e(t,i,s,arguments)}');
    }
  }

  Future<dynamic> DeleteCertificateById(Map<String, dynamic> params) async {
    final authCode = StorageService.getString("authCode") ?? "1";
    print(
        "certificate  Delete URL >>>${ApiConstants.baseUrl}${ApiConstants.DELETE_CERTIFICATE_BY_ID}${authCode.toString()}");
    print(" certificate  Delete  : $params");
    try {
      final result = await _api.typePostMultipart(
          ApiConstants.DELETE_CERTIFICATE_BY_ID + authCode.toString(),
          params.map((key, value) => MapEntry(key, value.toString())),
          headers: {},
          []);
      return result;
    } catch (e) {
      throw Exception('Error: \function(){r.e(t,i,s,arguments)}');
    }
  }

  Future<dynamic> DeleteLanguageById(Map<String, dynamic> params) async {
    final authCode = StorageService.getString("authCode") ?? "1";
    print(
        "Langauge  Delete URL >>>${ApiConstants.baseUrl}${ApiConstants.DELETE_LANGUAGE_BY_ID}${authCode.toString()}");
    print(" Language  Delete  : $params");
    try {
      final result = await _api.typePostMultipart(
          ApiConstants.DELETE_LANGUAGE_BY_ID + authCode.toString(),
          params.map((key, value) => MapEntry(key, value.toString())),
          headers: {},
          []);
      return result;
    } catch (e) {
      throw Exception('Error: \function(){r.e(t,i,s,arguments)}');
    }
  }

  Future<dynamic> UploadResume(Map<String, dynamic> params) async {
    final authCode = StorageService.getString("authCode") ?? "1";
    print(
        "Resume Upload URL >>>${ApiConstants.baseUrl}${ApiConstants.DELETE_LANGUAGE_BY_ID}${authCode.toString()}");
    print(" Resume params  : $params");
    try {
      final result = await _api.typePostMultipart(
          ApiConstants.UPLOAD_RESUME + authCode.toString(),
          params.map((key, value) => MapEntry(key, value.toString())),
          headers: {},
          []);
      return result;
    } catch (e) {
      throw Exception('Error: \function(){r.e(t,i,s,arguments)}');
    }
  }
}
