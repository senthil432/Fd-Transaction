import 'package:fd_transaction/base/base_provider.dart';
import 'package:fd_transaction/utils/constants/app_messages.dart';
import 'package:fd_transaction/utils/storage/app_preference.dart';
import 'package:intl/intl.dart';
import '../model/kra_report_res.dart';

class HomeProvider extends BaseProvider {
  List<Result> result = [];
  List<TransactionData> differData = [];
  List<ExistingReport> summaryReport = [];

  int notificationId = 0;

  // KRA Record
  Future<void> getKRARecordDetails() async {
    Map<String, String> input = {};

    showLoading();
    final response = await super.authRepo.getKRARecord(input);
    hideLoading();

    response.fold((l) {
      errorToast(l);
    }, (r) {
      result.clear();
      summaryReport.clear();

     // errorToast('ApiSuccess');

      result.addAll(r.result ?? []);

      pref.kycRecords = r.result?[0].kycrecordsinitiated ?? 0;
      pref.notificationId = 0;

      setValues(r.result ?? []);
      setSummaryReport(r.summaryReport ?? []);
    });
    notifyListeners();
  }

  void setValues(List<Result> res) {
   // errorToast('SetKycDetails');

    final now = DateTime.now();
    final String time = DateFormat('hh:mm a').format(now);
    final String date =
        "${now.day} ${getMonth(now.month.toString())} ${now.year}";

    if (pref.getTransData != null) {
      // Difference between old and new data...
      final int kycrecordsinitiated =
          res[0].kycrecordsinitiated! - pref.getTransData!.kycrecordsinitiated!;
      final int kycrecordscustomerapprovalpending =
          res[0].kycrecordscustomerapprovalpending! -
              pref.getTransData!.kycrecordscustomerapprovalpending!;
      final int kycrecordscustomeresigned = res[0].kycrecordscustomeresigned! -
          pref.getTransData!.kycrecordscustomeresigned!;
      final int kycrecordssubmittedtokra = res[0].kycrecordssubmittedtokra! -
          pref.getTransData!.kycrecordssubmittedtokra!;
      final int kycrecordskycverified = res[0].kycrecordskycverified! -
          pref.getTransData!.kycrecordskycverified!;
      final int kycrecordsinprogress = res[0].kycrecordsinprogress! -
          pref.getTransData!.kycrecordsinprogress!;
      final int kycrecordsadminsubmissionpending =
          res[0].kycrecordsadminsubmissionpending! -
              pref.getTransData!.kycrecordsadminsubmissionpending!;
      final int kycsftppending =
          res[0].kycsftppending! - pref.getTransData!.kycsftppending!;
      final int kycsftpfailed =
          res[0].kycsftpfailed! - pref.getTransData!.kycsftpfailed!;
      final int kycsftpsubmitted =
          res[0].kycsftpsubmitted! - pref.getTransData!.kycsftpsubmitted!;
      final int kycrecordscustomeresignpending =
          res[0].kycrecordscustomeresignpending! -
              pref.getTransData!.kycrecordscustomeresignpending!;
      final int kycholdcount =
          res[0].kycholdcount! - pref.getTransData!.kycholdcount!;
      final int kycrejectedcount =
          res[0].kycrejectedcount! - pref.getTransData!.kycrejectedcount!;

      final differValues = TransactionData(
          pref.getTransData!.date,
          pref.getTransData!.time,
          kycrecordsinitiated,
          kycrecordscustomerapprovalpending,
          kycrecordscustomeresigned,
          kycrecordssubmittedtokra,
          kycrecordskycverified,
          kycrecordsinprogress,
          kycrecordsadminsubmissionpending,
          kycsftppending,
          kycsftpfailed,
          kycsftpsubmitted,
          kycrecordscustomeresignpending,
          kycholdcount,
          kycrejectedcount);

      differData.clear();
      differData.add(differValues);

      // Update the local data..
      final data = TransactionData(
          date,
          time,
          res[0].kycrecordsinitiated,
          res[0].kycrecordscustomerapprovalpending,
          res[0].kycrecordscustomeresigned,
          res[0].kycrecordssubmittedtokra,
          res[0].kycrecordskycverified,
          res[0].kycrecordsinprogress,
          res[0].kycrecordsadminsubmissionpending,
          res[0].kycsftppending,
          res[0].kycsftpfailed,
          res[0].kycsftpsubmitted,
          res[0].kycrecordscustomeresignpending,
          res[0].kycholdcount,
          res[0].kycrejectedcount);

      pref.addTransData = data;
    } else {
      // Difference between old and new data...
      // initially it should be zero..
      final differValues =
          TransactionData(date, time, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0);
      differData.add(differValues);

      // Add Data to local
      final data = TransactionData(
          date,
          time,
          res[0].kycrecordsinitiated,
          res[0].kycrecordscustomerapprovalpending,
          res[0].kycrecordscustomeresigned,
          res[0].kycrecordssubmittedtokra,
          res[0].kycrecordskycverified,
          res[0].kycrecordsinprogress,
          res[0].kycrecordsadminsubmissionpending,
          res[0].kycsftppending,
          res[0].kycsftpfailed,
          res[0].kycsftpsubmitted,
          res[0].kycrecordscustomeresignpending,
          res[0].kycholdcount,
          res[0].kycrejectedcount);
      pref.addTransData = data;
    }

    notifyListeners();
  }

  void setSummaryReport(List<SummaryReport> list) {
   // errorToast('SetSummaryDetails');
    summaryReport.clear();

    if (pref.getSummaryReport.isNotEmpty) {

      final newData = list.length;
      final oldData = pref.getSummaryReport.length;

      if(newData == oldData) {

        for (var value in list) {
          var matchingValue1 = pref.getSummaryReport.firstWhere(
                (value1) => value.name == value1.name,
            orElse: () => null!,
          );

          if (matchingValue1 != null) {
            bool alreadyExists = summaryReport.any((report) => report.name == value.name);
            if (!alreadyExists) {
              summaryReport.add(ExistingReport(
                name: value.name,
                count: value.count,
                completedCount: value.count! - matchingValue1.count!,
              ));
            }
          }
        }

        pref.getSummaryReport.clear();
        pref.addSummaryReport = list;

      } else {
        pref.getSummaryReport.clear();
        pref.addSummaryReport = list;

        list.asMap().forEach((key, value) {
          summaryReport.add(ExistingReport(
            name: value.name,
            count: value.count,
            completedCount: 0
          ));
        });
      }

    } else {
      pref.getSummaryReport.clear();
      pref.addSummaryReport = list;

      list.asMap().forEach((key, value) {
        summaryReport.add(ExistingReport(
            name: value.name,
            count: value.count,
            completedCount: 0
        ));
      });
    }
    notifyListeners();
  }
}
