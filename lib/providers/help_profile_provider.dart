import 'package:flutter/material.dart';
import 'package:flutter_starter_kit/components/text/text_widget.dart';
import 'package:flutter_starter_kit/providers/apiProvider.dart';
import 'package:provider/provider.dart';

import '../apiServices/apiApi.dart';
import '../utils/helpers/twl.dart';

class HelperProfileProvider extends ChangeNotifier {
  // int isYes = -1;
  Map<int, String> selectedVotes = {};
  void setVote(int index, String vote) {
    selectedVotes[index] = vote;
    notifyListeners();
  }

  void clearVotes() {
    selectedVotes.clear();
    notifyListeners();
  }

  bool _isLoading = true; // Set this to true initially
  bool get isLoading => _isLoading;
  String _providerId = '';
  String get providerId => _providerId;
  set providerIdFun(String value) {
    _providerId = value;
    print("profile ID >> $_providerId");
    notifyListeners();
  }

  String _providerServiceId = '';
  String get provideServicerId => _providerServiceId;
  set providerServiceIdFun(String value) {
    _providerServiceId = value;
    print("profile service ID >> $_providerServiceId");
    notifyListeners();
  }

//
  var _serviceProfileList;
  get serviceProfileList => _serviceProfileList;

  set _serviceProfileListFun(value) {
    _serviceProfileList = value;
    notifyListeners();
  }

  Future<void> ViewServiceProviderProfile(BuildContext context) async {
    // No need to set _isLoading = true here since it's already true
    try {
      var location = await Twl.getCurrentLocation();
      // final latLocation = context.read<apiProvider>().latitude;
      // final longLocation = context.read<apiProvider>().longitude;

      final params = {
        'provider_id': _providerId.toString(),
        'lng': location['longitude'].toString(),
        'lat': location['latitude'].toString(),
        'provider_service_id': _providerServiceId.toString()
      };
      final response = await apiApi().ViewServiceProviderProfile(params);
      print(response);
      if (response['status'] == "OK") {
        _serviceProfileList = await response['details'];
        _isLoading = false;
        notifyListeners();
      } else if (response['status'] == "NOK") {
        _serviceProfileList = await [];
        Twl.showErrorSnackbar("${response['error']}");
        _isLoading = false;
        notifyListeners();
      }
    } catch (e) {
      print('Error: $e');
      _isLoading = false;
      notifyListeners();
    }
  }

  //--------- hire profile api -----
  // String _serviceId = '';
  // String get serviceId => _serviceId;
  // set serviceIdFun(String value) {
  //   _serviceId = value;
  //   print("provider_service id :$_serviceId");
  //   notifyListeners();
  // }

  bool showChat = false;
  Future<bool> HireNow() async {
    try {
      _isLoading = true;
      notifyListeners();

      final params = {
        'provider_id': _providerId,
        'provider_service_id': _providerServiceId.toString(),
      };

      final response = await apiApi().HireNow(params);
      print(response);

      if (response['status'] == "OK") {
        _isLoading = false;
        notifyListeners();
        return true;
      } else if (response['status'] == "NOK") {
        Twl.showErrorSnackbar("${response['error']}");
        _isLoading = false;
        notifyListeners();
        return false;
      }

      _isLoading = false;
      notifyListeners();
      return false;
    } catch (e) {
      print('Error: $e');
      _isLoading = false;
      notifyListeners();
      return false;
    }
  }

  //----------- rating and review -------------------

  // // ignore: prefer_typing_uninitialized_variables
  // List<String> ratingReviewList = [];

  // // Update getters to return empty list if null
  // List<String> get getratingReviewListList => ratingReviewList ?? [];
  var _ratingProfileList;
  get ratingProfileList => _ratingProfileList;

  set serviceProfileListFun(value) {
    _ratingProfileList = value;
    notifyListeners();
  }

  Future<void> ViewProviderReviews() async {
    print("provider id >> ${_providerId.toString()}");
    _isLoading = true;
    notifyListeners();
    try {
      final params = {'provider_id': _providerId.toString()};
      final response = await apiApi().ViewProviderReviews(params);
      print(response);
      if (response['status'] == "OK") {
        _ratingProfileList = response['details'];
        _isLoading = false;
        notifyListeners();
      } else if (response['status'] == "NOK") {
        _ratingProfileList = [];
        Twl.showErrorSnackbar("${response['error']}");
        _isLoading = false;
        notifyListeners();
      }
    } catch (e) {
      print('Error: $e');
    }
  }

// voting api

  String _vote = '';
  String get vote => _vote;
  set vote(String value) {
    _vote = value;
    notifyListeners();
  }

  String _reviewId = '';
  String get reviewId => _reviewId;
  set setReviewId(String value) {
    _reviewId = value;
    print("ReviewwwwId >> ${_reviewId.toString()}");
    notifyListeners();
  }

  Future<void> VoteHelpful(BuildContext context, String vote) async {
    _isLoading = true; // Set loading state to true
    notifyListeners();
    try {
      final params = {
        'review_id': _reviewId.toString(),
        'vote': vote,
      };
      final response = await apiApi().VoteHelpful(params);
      print(" votting response >> $response");
      if (response['status'] == "OK") {
        // Twl.showSuccessSnackbar("${response['message']}");
        await showDialog(
          context: context,
          builder: (context) => AlertDialog(
            content: GlobalText(text: response['message']),
            actions: [
              TextButton(
                onPressed: () {
                  Navigator.pop(context); // Close dialog
                  Navigator.pop(context);
                  // Go back
                },
                child: Text("OK"),
              ),
            ],
          ),
        );
        _isLoading = false;
        notifyListeners();
      } else if (response['status'] == "NOK") {
        Twl.showErrorSnackbar("${response['error']}");
        _isLoading = false;
        notifyListeners();
      }
    } catch (e) {
      print('Error: $e');
    }
  }
}
