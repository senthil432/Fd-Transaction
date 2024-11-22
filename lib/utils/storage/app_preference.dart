import 'dart:convert';
import 'package:shared_preferences/shared_preferences.dart';
import '../../model/kra_report_res.dart';

class AppSharedPref {
  final String _token = "Token";
  final String _transData = "TransData";
  final String _summaryReport = "SummaryReport";
  final String _kycRecords = "KycRecords";
  final String _notificationId = "NotificationId";

  static SharedPreferences? _preferences;

  AppSharedPref._privateConstructor();

  static final AppSharedPref instance = AppSharedPref._privateConstructor();

  static Future<AppSharedPref> getInstance() async {
    return AppSharedPref.instance;
  }

  initSetup() async {
    _preferences = await SharedPreferences.getInstance();
  }

  void _saveToDisk<T>(String key, T content) {
    if (content is String) {
      _preferences?.setString(key, content);
    }
    if (content is bool) {
      _preferences?.setBool(key, content);
    }
    if (content is int) {
      _preferences?.setInt(key, content);
    }
    if (content is double) {
      _preferences?.setDouble(key, content);
    }
    if (content is List<String>) {
      _preferences?.setStringList(key, content);
    }
  }

  dynamic _getFromDisk(String key) {
    var value = _preferences!.get(key);
    return value;
  }

  // Token
  set token(String value) {
    _saveToDisk(_token, value);
  }

  String get token {
    var data = _getFromDisk(_token);
    if (data != null) {
      return data;
    }
    return '';
  }

  // Kyc Records
  set kycRecords(int value) {
    _saveToDisk(_kycRecords, value);
  }

  int get kycRecords {
    var data = _getFromDisk(_kycRecords);
    if (data != null) {
      return data;
    }
    return 0;
  }

  // Notification Id
  set notificationId(int value) {
    _saveToDisk(_notificationId, value);
  }

  int get notificationId {
    var data = _getFromDisk(_notificationId);
    if (data != null) {
      return data;
    }
    return 0;
  }

  // Transaction Data
  set addTransData(TransactionData transactionData) {
    _saveToDisk(_transData, json.encode(transactionData.toJson()));
  }

  TransactionData? get getTransData {
    String? transData = _getFromDisk(_transData);
    if (transData != null) {
      return TransactionData.fromJson(jsonDecode(transData));
    }
    return null;
  }

  // Summary Report
  set addSummaryReport(List<SummaryReport> report) {
    List<String> jsonStringList =
        report.map((person) => jsonEncode(person.toJson())).toList();
    _saveToDisk(_summaryReport, jsonStringList);
  }

  List<SummaryReport> get getSummaryReport {
    List<dynamic> jsonStringList = _getFromDisk(_summaryReport) ?? [];
    List<String> safeJsonStringList = jsonStringList.whereType<String>().toList();

    if (safeJsonStringList.isNotEmpty) {
      return safeJsonStringList
          .map((jsonString) => SummaryReport.fromJson(jsonDecode(jsonString)))
          .toList();
    }
    return [];
  }
}

class TransactionData {
  String? date;
  String? time;
  int? kycrecordsinitiated;
  int? kycrecordscustomerapprovalpending;
  int? kycrecordscustomeresigned;
  int? kycrecordssubmittedtokra;
  int? kycrecordskycverified;
  int? kycrecordsinprogress;
  int? kycrecordsadminsubmissionpending;
  int? kycsftppending;
  int? kycsftpfailed;
  int? kycsftpsubmitted;
  int? kycrecordscustomeresignpending;
  int? kycholdcount;
  int? kycrejectedcount;

  TransactionData(
      this.date,
      this.time,
      this.kycrecordsinitiated,
      this.kycrecordscustomerapprovalpending,
      this.kycrecordscustomeresigned,
      this.kycrecordssubmittedtokra,
      this.kycrecordskycverified,
      this.kycrecordsinprogress,
      this.kycrecordsadminsubmissionpending,
      this.kycsftppending,
      this.kycsftpfailed,
      this.kycsftpsubmitted,
      this.kycrecordscustomeresignpending,
      this.kycholdcount,
      this.kycrejectedcount);

  TransactionData.fromJson(Map<String, dynamic> json) {
    date = json['date'];
    time = json['time'];
    kycrecordsinitiated = json['kycrecordsinitiated'];
    kycrecordscustomerapprovalpending =
        json['kycrecordscustomerapprovalpending'];
    kycrecordscustomeresigned = json['kycrecordscustomeresigned'];
    kycrecordssubmittedtokra = json['kycrecordssubmittedtokra'];
    kycrecordskycverified = json['kycrecordskycverified'];
    kycrecordsinprogress = json['kycrecordsinprogress'];
    kycrecordsadminsubmissionpending = json['kycrecordsadminsubmissionpending'];
    kycsftppending = json['kycsftppending'];
    kycsftpfailed = json['kycsftpfailed'];
    kycsftpsubmitted = json['kycsftpsubmitted'];
    kycrecordscustomeresignpending = json['kycrecordscustomeresignpending'];
    kycholdcount = json['kycholdcount'];
    kycrejectedcount = json['kycrejectedcount'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['date'] = date;
    data['time'] = time;
    data['kycrecordsinitiated'] = kycrecordsinitiated;
    data['kycrecordscustomerapprovalpending'] =
        kycrecordscustomerapprovalpending;
    data['kycrecordscustomeresigned'] = kycrecordscustomeresigned;
    data['kycrecordssubmittedtokra'] = kycrecordssubmittedtokra;
    data['kycrecordskycverified'] = kycrecordskycverified;
    data['kycrecordsinprogress'] = kycrecordsinprogress;
    data['kycrecordsadminsubmissionpending'] = kycrecordsadminsubmissionpending;
    data['kycsftppending'] = kycsftppending;
    data['kycsftpfailed'] = kycsftpfailed;
    data['kycsftpsubmitted'] = kycsftpsubmitted;
    data['kycrecordscustomeresignpending'] = kycrecordscustomeresignpending;
    data['kycholdcount'] = kycholdcount;
    data['kycrejectedcount'] = kycrejectedcount;
    return data;
  }
}
