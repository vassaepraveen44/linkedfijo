import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../apiServices/apiApi.dart';
import '../utils/helpers/twl.dart';

class HomeJobListingsProvider extends ChangeNotifier {
  TextEditingController searchFeildController = TextEditingController();
  bool _isLoading = false;
  bool get isLoading => _isLoading;
  bool _isLoadingMore = false;
  int _currentPage = 1;
  final int _pageSize = 10;
  bool _hasMore = true;
  String title = "";
  String get getTitle => title;
  void setTitle(String? val) {
    title = val ?? "";
    _currentPage = 1; // Reset to first page when searching
    findJobHomeList = []; // Clear existing list
    notifyListeners();
    HomeJobListings(context: Get.context!);
  }

  List<dynamic> findJobHomeList = [];
  List<dynamic> get getfindJobHomeList => findJobHomeList;

  Future<void> HomeJobListings({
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
      final response = await apiApi().HomeJobListings(
        page: _currentPage.toString(),
        search: title,
      );
      if (response['status'] == 'OK') {
        final fetched = response['jobs'] as List<dynamic>;
        print(" home find jobs response>>>>>>>>>$response");
        if (loadMore) {
          findJobHomeList.addAll(fetched);
        } else {
          findJobHomeList = fetched;
        }
        if (fetched.length < _pageSize) _hasMore = false;
      } else {
        if (!loadMore) findJobHomeList = [];
        _hasMore = false;

        // Twl.showErrorSnackbar(
        //   response['error'] ?? 'Load failed',
        // );
      }
    } catch (e) {
      print('Error: $e');
    } finally {
      _isLoading = false;
      _isLoadingMore = false;
      notifyListeners();
    }
  }

// bookmark api

  String _jobId = '';
  String get jobId => _jobId;
  set setjobIdFun(String value) {
    _jobId = value;
    notifyListeners();
  }

  Map<String, bool> _bookmarkStatus = {};
  bool isBookmarked(String jobId) => _bookmarkStatus[jobId] ?? false;

  Future<void> ToggleBookmarkJob() async {
    print("_jobId: ${_jobId.toString()}");
    _isLoading = true;
    notifyListeners();
    try {
      final params = {
        'job_id': _jobId.toString(),
      };
      final response = await apiApi().ToggleBookmarkJob(params);

      if (response['status'] == 'OK') {
        print("book mark response : $response");
        _isLoading = false;
        bool isBookmarked =
            response['action']?.toString().toLowerCase() == 'bookmarked';
        _bookmarkStatus[_jobId] =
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

//------------ view job details ----

  var viewJobdetails;
  get getViewJobDetails => viewJobdetails;
  Future<void> ViewJobPost() async {
    print("Job ID: ${_jobId.toString()}");
    _isLoading = true;
    notifyListeners();
    try {
      final params = {
        'job_id': _jobId,
      };
      final response = await apiApi().ViewJobPost(params);
      print(response);
      if (response['status'] == 'OK') {
        print('JOB VIEW >>> ${response}');
        viewJobdetails = response['job'];
        _isLoading = false;
        notifyListeners();
      } else if (response['status'] == 'NOK') {
        _isLoading = false;
        notifyListeners();
      }
    } catch (e) {
      print('Error: $e');
    }
  }

// saved jobs api
  var savedJobsList;
  get getSavedJobsList => savedJobsList;
  Future<void> ListBookmarkedJobs() async {
    _isLoading = true;
    notifyListeners();

    try {
      final Map<String, dynamic> params = {};
      final response = await apiApi().ListBookmarkedJobs(params);
      print(response);
      if (response['status'] == 'OK') {
        print('Saved Jobs >>> $response');
        savedJobsList = response['bookmarked_jobs'];
        _isLoading = false;
        notifyListeners();
      } else if (response['status'] == 'NOK') {
        _isLoading = false;
        notifyListeners();
      }
    } catch (e) {
      print('Error: $e');
    }
  }

// applied jobs api ------------------
  var appiledJobsList;
  get getappliedList => appiledJobsList;
  Future<void> ListAppliedJobs() async {
    _isLoading = true;
    notifyListeners();
    try {
      Map<String, dynamic> params = {};
      final response = await apiApi().ListAppliedJobs(params);
      print(response);
      if (response['status'] == 'OK') {
        print('applied Jobs >>> $response');
        appiledJobsList = response['applied_jobs'];
        _isLoading = false;
        notifyListeners();
      } else if (response['status'] == 'NOK') {
        appiledJobsList = [];
        _isLoading = false;
        notifyListeners();
      }
    } catch (e) {
      print('Error: $e');
    }
  }

// invites job
  var invitedJobsList;
  get getInvitedJobsList => invitedJobsList;
  Future<void> ListInvitedJobs() async {
    _isLoading = true;
    notifyListeners();
    try {
      Map<String, dynamic> params = {};
      final response = await apiApi().ListInvitedJobs(params);
      print(response);
      if (response['status'] == 'OK') {
        print('invites Jobs >>> $response');
        invitedJobsList = response['invited_jobs'];
        _isLoading = false;
        notifyListeners();
      } else if (response['status'] == 'NOK') {
        invitedJobsList = [];
        _isLoading = false;
        notifyListeners();
      }
    } catch (e) {
      print('Error: $e');
    }
  }
}
