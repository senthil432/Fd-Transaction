import 'package:flutter/material.dart';
import '../services/api_client.dart';
import '../services/auth_repo.dart';
import '../utils/constants/app_helper.dart';
import '../utils/constants/app_loader.dart';
import '../utils/constants/app_messages.dart';
import '../utils/di/app_di.dart';
import '../utils/storage/app_preference.dart';

class BaseProvider extends ChangeNotifier {
  AppSharedPref pref = getIt<AppSharedPref>();
  ApiClient api = getIt<ApiClient>();
  AuthRepo authRepo = getIt<AuthRepo>();
  AppHelper appHelper = getIt<AppHelper>();

  // Get Token
  Future<void> getToken() async {

    Map<String, String> input = {
      "partnerCode": "SANDBOXFD",
      "entityCode": "FDUAT",
      "productCode": "FD",
      "partnerUserName": "3975169382",
      "partnerPassword": "bH1Ys3\$tXd8(wq@Y"
    };

    showLoading();
    final response = await authRepo.getToken(input);
    hideLoading();

    response.fold((l) => {errorToast(l.toString())}, (r) {
      if (r.success == true) {
        pref.token = r.accessToken ?? '';
      } else {
        errorToast(r.message ?? "Try Again");
      }
    });

    notifyListeners();
  }

  showLoading() {
    showLoader();
  }

  hideLoading() {
    hideLoader();
  }

  String? getMonth(String month) {
    switch (month) {
      case "1":
        return "Jan";
      case "2":
        return "Feb";
      case "3":
        return "Mar";
      case "4":
        return "Apr";
      case "5":
        return "May";
      case "6":
        return "Jun";
      case "7":
        return "Jul";
      case "8":
        return "Aug";
      case "9":
        return "Sep";
      case "10":
        return "Oct";
      case "11":
        return "Nov";
      default:
        return "Dec";
    }
  }
}