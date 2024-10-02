import 'package:fd_transaction/base/base_provider.dart';
import 'package:fd_transaction/ui/fdtrans/validate_product_page.dart';
import 'package:fd_transaction/utils/constants/app_messages.dart';
import 'package:flutter/cupertino.dart';
import 'package:get/get.dart';
import '../ui/fdtrans/fd_payment_page.dart';

class FDTransactionProvider extends BaseProvider {
  String panNo = '';
  String issuerCode = '';
  String productName = '';
  String interestType = '';
  String interestFreq = '';
  TextEditingController interestRate = TextEditingController();
  TextEditingController tenureMonth = TextEditingController();
  String apiName = '';
  String apiInput = '';
  String apiOutput = '';
  bool enableErrorView = false;

  void checkInitTransaction() {
    if (panNo.isEmpty) {
      errorToast('Choose pan no');
    } else if (issuerCode.isEmpty) {
      errorToast('Choose issuer type');
    } else if (productName.isEmpty) {
      errorToast('Choose product name');
    } else if (interestType.isEmpty) {
      errorToast('Choose interest type');
    } else if (interestFreq.isEmpty) {
      errorToast('Choose interest frequency');
    } else if (interestRate.text.isEmpty) {
      errorToast('Enter interest rate');
    } else if (tenureMonth.text.isEmpty) {
      errorToast('Enter investment tenure month');
    } else {
      getToken().then((value) {
        initTransaction();
      });
    }
  }

  // Init Fd Transaction
  Future<void> initTransaction() async {
    Map<String, dynamic> input = {
      "panNo": panNo,
      "issuerCode": issuerCode,
      "productName": productName,
      "interestType": interestType,
      "interestFrequency": interestFreq,
      "interestRate": interestRate.text,
      "investmentAmount": 50000,
      "investmentTenureInMonths": tenureMonth.text,
      "autoRenewal": true,
      "renewalTypeOption": "PrincipalWithInterestAmount",
      "bankAccountNo": "00041050053341",
      "paymentMode": "UPI",
      "source": "M",
      "declarationConsent": true,
      "callbackURL": "https://localhost:5001",
      "customerLatitude": 28.7041,
      "customerLongitude": 77.1025,
      "customerIPAddress": "192.168.1.1",
      "customerGEOLocation": "Delhi, India",
      "device": "Mobile"
    };

    showLoading();
    final response = await super.authRepo.transactionInit(input);
    hideLoading();

    response.fold((l)  {
      errorToast(l.toString());
      enableErrorView = true;
      apiName = 'InitiateFDTransaction';
      apiInput = input.toString();
      apiOutput = l.toString();

    }, (r) {
      if (r.success == true) {
        errorToast(r.message ?? "Successfully Initiated");
        enableErrorView = false;

        if(issuerCode == "PNBHFLFD")  {
          Get.toNamed(ValidateProductPage.id, arguments: {
            "PanNo": panNo,
            "TransactionNo": r.fdRegistrationNo ?? '',
          });
        } else {
          getToken().then((value){
            transactionDetails(r.fdRegistrationNo ?? '');
          });
        }

      } else {

        errorToast(r.message ?? "Try Again");
        enableErrorView = true;
        apiName = 'InitiateFDTransaction';
        apiInput = input.toString();
        apiOutput = r.message ?? "Try Again";
      }
    });

    notifyListeners();
  }

  // Transaction Details
  Future<void> transactionDetails(String transactionNo) async {
    Map<String, String> input = {
      "panNo": panNo,
      "fdRegistrationNo": transactionNo
    };

    showLoading();
    final response = await super.authRepo.transactionDetails(input);
    hideLoading();

    response.fold((l) {
      errorToast(l.toString());
      enableErrorView = true;
      apiName = 'GetFDTransactionDetailsWithStatus';
      apiInput = input.toString();
      apiOutput = l.toString();

    }, (r) {
      if (r.success == true) {
        enableErrorView = false;
        Get.toNamed(FdPaymentPage.id, arguments: {
          "Url": r.eventStatus?.redirectWebURLLink ?? '',
          "Product": issuerCode,
        });

      } else {

        errorToast(r.message ?? "Try Again");
        enableErrorView = true;
        apiName = 'GetFDTransactionDetailsWithStatus';
        apiInput = input.toString();
        apiOutput = r.message ?? "Try Again";
      }
    });

    notifyListeners();
  }
}
