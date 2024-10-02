import 'package:fd_transaction/base/base_provider.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../ui/fdtrans/fd_payment_page.dart';
import '../utils/constants/app_messages.dart';

class ValidateProductProvider extends BaseProvider {
  TextEditingController panNo = TextEditingController();
  String transactionNo = '';
  TextEditingController code = TextEditingController();

  void checkSubmit() {
    if(panNo.text.isEmpty) {
      errorToast('Enter pan no');
    } else if(code.text.isEmpty) {
      errorToast('Enter code');
    } else {
      getToken().then((value) {
        validateProduct();
      });
    }
  }

  // Validate Product
  Future<void> validateProduct() async {
    Map<String, String> input = {
      "panNo": panNo.text,
      "fdRegistrationNo": transactionNo
    };

    showLoading();
    final response = await super.authRepo.validateProduct(input);
    hideLoading();

    response.fold((l) {
      errorToast(l.toString());
    }, (r) {
      if (r.success == true) {
       getToken().then((value) {
         transactionDetails(transactionNo);
       });
      } else {
        errorToast(r.message ?? "Try Again");
      }
    });

    notifyListeners();
  }

  // Code
  Future<void> sendCode() async {
    Map<String, String> input = {
      "panNo": panNo.text,
      "fdRegistrationNo": transactionNo
    };

    showLoading();
    final response = await super.authRepo.sendCode(input);
    hideLoading();

    response.fold((l) {
      errorToast(l.toString());
    }, (r) {
      if (r.success == true) {
       errorToast(r.message ?? 'Code sent successfully');
      } else {
        errorToast(r.message ?? "Try Again");
      }
    });

    notifyListeners();
  }

  // Transaction Details
  Future<void> transactionDetails(String transactionNo) async {
    Map<String, String> input = {
      "panNo": panNo.text,
      "fdRegistrationNo": transactionNo
    };

    showLoading();
    final response = await super.authRepo.transactionDetails(input);
    hideLoading();

    response.fold((l) {
      errorToast(l.toString());
    }, (r) {
      if (r.success == true) {
        Get.toNamed(FdPaymentPage.id, arguments: {
          "Url": r.eventStatus?.redirectWebURLLink ?? '',
          "Product": 'PNBHFLFD',
        });
      } else {
        errorToast(r.message ?? "Try Again");
      }
    });

    notifyListeners();
  }
}