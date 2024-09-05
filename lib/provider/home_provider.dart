import 'package:fd_transaction/base/base_provider.dart';
import 'package:fd_transaction/utils/constants/app_messages.dart';
import '../model/kra_report_res.dart';

class HomeProvider extends BaseProvider {
  List<KRAReportDataRes> data = [];

  // KRA Record
  Future<void> getKRARecordDetails() async {
    Map<String, String> input = {};

    showLoading();
    final response = await super.authRepo.getKRARecord(input);
    hideLoading();

    response.fold((l) {
      errorToast(l);
    }, (r) {
      data.clear();
      data.addAll(r);
    });
    notifyListeners();
  }
}
