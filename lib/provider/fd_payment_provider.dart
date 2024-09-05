import 'package:fd_transaction/base/base_provider.dart';
import '../utils/constants/app_messages.dart';

class FdPaymentProvider extends BaseProvider {
  dynamic jsonObject;
  bool visibleWebView = true;
  bool visibleStatus = false;

  // Transaction Details
  Future<String> transactionDetails() async {
    String url = '';

    Map<String, String> input = {
      "panNo": "ABPPV9687A",
      "fdRegistrationNo": "ARN-1666-20240730013163060"
    };

    showLoading();
    final response = await super.authRepo.transactionDetails(input);
    hideLoading();

    response.fold((l) {
      errorToast(l.toString());
    }, (r) {
      if (r.success == true) {
        url =  r.eventStatus?.redirectWebURLLink ?? '';
      } else {
        errorToast(r.message ?? "Try Again");
      }
    });

    notifyListeners();
    return url;
  }
}