import 'package:flutter/material.dart';
import 'package:flutter_starter_kit/apiServices/apiApi.dart';
import 'package:get/get.dart';

import '../components/loaders/shimmer_loading.dart';
import '../services/storage_service.dart';
import '../utils/helpers/twl.dart';

class FindJobCatgoriesProvider extends ChangeNotifier {
  String title = "";
  String get getTitle => title;
  void setTitle(String? val) {
    title = val ?? "";
    _currentPage = 1; // Reset to first page when searching
    findJobCategoryList = []; // Clear existing list
    notifyListeners();
    fetchCategories(context: Get.context!);
  }

  bool _isLoading = false;
  bool _isLoadingMore = false;
  int _currentPage = 1;
  final int _pageSize = 10;
  bool _hasMore = true;

  // ← initialize non-null
  List<dynamic> findJobCategoryList = [];
  List<dynamic> get getFindJobCategoryList => findJobCategoryList;

  List<dynamic> findJobCategoryDomesticList = [];
  List<dynamic> get getJobCategoryDomesticList => findJobCategoryDomesticList;

  bool get isLoading => _isLoading;
  bool get isLoadingMore => _isLoadingMore;
  bool get hasMore => _hasMore;

  Future<void> fetchCategories({
    required BuildContext context,
    bool loadMore = false,
  }) async {
    // guard against unnecessary fetches
    if (loadMore && (!_hasMore || _isLoadingMore)) return;

    if (loadMore) {
      _isLoadingMore = true;
      _currentPage++;
    } else {
      _isLoading = true;
      _currentPage = 1;
      _hasMore = true;
    }
    notifyListeners();

    try {
      final response = await apiApi().GetAllFindJobCategories(
        page: _currentPage.toString(),
        search: title, // Add search parameter to API call
      );
      if (response['status'] == 'OK') {
        final fetched = response['details'] as List<dynamic>;
        print("response>>>>>>>>>$response");
        if (loadMore) {
          findJobCategoryList.addAll(fetched);
        } else {
          findJobCategoryList = fetched;
        }
        if (fetched.length < _pageSize) _hasMore = false;
      } else {
        if (!loadMore) findJobCategoryList = [];
        _hasMore = false;
        Twl.showErrorSnackbar(
          response['error'] ?? 'Load failed',
        );
      }
    } catch (e) {
      _hasMore = false;
      // ScaffoldMessenger.of(context).showSnackBar(
      //   SnackBar(content: Text('Error: $e'), backgroundColor: Colors.red),
      // );
    } finally {
      _isLoading = false;
      _isLoadingMore = false;
      notifyListeners();
    }
  }

  // domestic group
  Future<void> getAllDomesticJobCategories(
      {bool loadMore = false, required String groupType}) async {
    // guard against unnecessary fetches
    if (loadMore && (!_hasMore || _isLoadingMore)) return;

    if (loadMore) {
      _isLoadingMore = true;
      _currentPage++;
    } else {
      _isLoading = true;
      _currentPage = 1;
      _hasMore = true;
    }
    notifyListeners();
    try {
      final response = await apiApi().GetAllFindJobGroupCategories(
          page: _currentPage.toString(),
          search: title,
          domesticGroup: groupType);
      print(response);
      if (response['status'] == 'OK') {
        final fetched = response['details'] as List<dynamic>;
        print("response>>>>>>>>>$response");
        if (loadMore) {
          findJobCategoryDomesticList.addAll(fetched);
        } else {
          findJobCategoryDomesticList = fetched;
        }
        if (fetched.length < _pageSize) _hasMore = false;
        _isLoading = false;
        notifyListeners();
      } else {
        if (!loadMore) findJobCategoryDomesticList = [];
        _hasMore = false;
        CustomSnackbar(
          title: 'Error',
          message: response['error'],
          backgroundColor: Colors.red,
          colorText: Colors.white,
        );
        _isLoading = false;
        notifyListeners();
      }
    } catch (e) {
      print('Error: $e');
    }
  }

//searchable job categories
  // Add this getter to get category names

  String? categoryId; // Change to nullable String
  String? get getCategoryId => categoryId;
  void setCategoryId(String? id) {
    // Make parameter nullable
    categoryId = id;
    notifyListeners();
  }

  // List<String> get categoryNames {
  //   return findJobCategoryList
  //       .map<String>((category) => category['name'].toString())
  //       .toList();
  // }
  Map<String, String> _categoryNameToId = {};

  List<String> get categoryNames {
    _categoryNameToId.clear();
    return findJobCategoryList.map<String>((category) {
      String name = category['name'].toString();
      String id = category['id'].toString();
      _categoryNameToId[name] = id;
      return name;
    }).toList();
  }

  // Method to get ID from selected name
  String? getCategoryIdByName(String name) {
    return _categoryNameToId[name];
  }
//---------------------- job categories without pagenation loadmore ------

  List<dynamic> findCategoryList = [];
  List<dynamic> get getFindCategoryList => findCategoryList;

  Future<void> fetchFindJobCategories({
    required BuildContext context,
  }) async {
    _isLoading = true;
    notifyListeners();

    try {
      final response = await apiApi().GetJobCategories(
        search: title,
      );
      if (response['status'] == 'OK') {
        findCategoryList = response[
            'details']; // Update findCategoryList instead of findJobCategoryList
        notifyListeners();
      } else {
        findCategoryList = [];
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(response['error'] ?? 'Load failed'),
            backgroundColor: Colors.red,
          ),
        );
      }
    } catch (e) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Error: $e'), backgroundColor: Colors.red),
      );
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

// jobs active or not -----
  List<dynamic> manageJobList = [];
  List<dynamic> get getManageJobList => manageJobList;
  Future<void> ManageJobs() async {
    final authCode = StorageService.getString("authCode") ?? "1";
    print(authCode.toString());
    _isLoading = true;
    notifyListeners();
    try {
      final params = {
        'auth_code': authCode.toString(),
        'job_type': "active",
      };
      final response = await apiApi().ManageJobs(params);
      print(response);
      if (response['status'] == 'OK') {
        manageJobList = response['details'];
        _isLoading = false;
        notifyListeners();
      } else if (response['status'] == 'NOK') {
        manageJobList = [];
        _isLoading = false;
        notifyListeners();
      }
    } catch (e) {
      print('Error: $e');
    }
  }

  // closed jobs
  List<dynamic> closedJobList = [];
  List<dynamic> get getClosedJobList => closedJobList;
  Future<void> ManageClosedJobs() async {
    final authCode = StorageService.getString("authCode") ?? "1";
    print(authCode.toString());
    _isLoading = true;
    notifyListeners();
    try {
      final params = {
        'auth_code': authCode.toString(),
        'job_type': "closed",
      };
      final response = await apiApi().ManageJobs(params);
      print(response);
      if (response['status'] == 'OK') {
        closedJobList = response['details'];
        _isLoading = false;
        notifyListeners();
      } else if (response['status'] == 'NOK') {
        closedJobList = [];
        _isLoading = false;
        notifyListeners();
      }
    } catch (e) {
      print('Error: $e');
    }
  }

// job status api
  String _jobId = "";
  String get getJobId => _jobId;
  set setJobIdFun(String value) {
    _jobId = value;
    notifyListeners();
  }

  Future<void> UpdateJobStatus() async {
    print("Job ID: $_jobId");
    _isLoading = true;
    notifyListeners();
    try {
      final params = {
        'job_id': _jobId.toString(),
      };
      final response = await apiApi().UpdateJobStatus(params);
      print(response);
      if (response['status'] == 'OK') {
        ManageJobs();
        _isLoading = false;
        notifyListeners();
      } else if (response['status'] == 'NOK') {
        closedJobList = [];
        _isLoading = false;
        notifyListeners();
      }
    } catch (e) {
      print('Error: $e');
    }
  }

// category _ job view
  String _jobCategoryId = '';
  String get JobcategoryId => _jobCategoryId;
  set JobcategoryIdFun(String value) {
    _jobCategoryId = value;
    notifyListeners();
  }

  var jobCategoryLists;
  get getJobCategoryList => jobCategoryLists;

  Future<void> HomeJobViewListings() async {
    print("category id >> ${_jobCategoryId.toString()}");
    _isLoading = true;
    notifyListeners();
    try {
      final params = {
        'category_id': _jobCategoryId.toString(),
      };
      final response = await apiApi().HomeJobViewListings(params);
      print(response);
      if (response['status'] == 'OK') {
        print("job category Views list $response");
        jobCategoryLists = response['jobs'];

        _isLoading = false;
        notifyListeners();
      } else if (response['status'] == 'NOK') {
        jobCategoryLists = [];
        _isLoading = false;
        notifyListeners();
      }
    } catch (e) {
      print('Error: $e');
    }
  }

// bookmark api

  String _jobViewId = '';
  String get jobId => _jobViewId;
  set setjobViewIdFun(String value) {
    _jobViewId = value;
    notifyListeners();
  }

  Map<String, bool> _bookmarkStatus = {};
  bool isBookmarked(String jobId) => _bookmarkStatus[jobId] ?? false;

  Future<void> ToggleBookmarkJob() async {
    print("_jobId: ${_jobViewId.toString()}");
    _isLoading = true;
    notifyListeners();
    try {
      final params = {
        'job_id': _jobViewId.toString(),
      };
      final response = await apiApi().ToggleBookmarkJob(params);

      if (response['status'] == 'OK') {
        print(response);
        _isLoading = false;
        bool isBookmarked =
            response['action']?.toString().toLowerCase() == 'bookmarked';
        _bookmarkStatus[_jobViewId] =
            isBookmarked; // Update status for specific job
        notifyListeners();
        // Twl.showSuccessSnackbar('Bookmark updated successfully');
      } else if (response['status'] == 'NOK') {
        _isLoading = false;
        notifyListeners();
        // Twl.showErrorSnackbar(response['error'] ?? 'Failed to update bookmark');
      }
    } catch (e) {
      print('Error: $e');
    }
  }
}
