import 'dart:convert';

KRAReportDataRes kraRecordResFromJson(String str) => KRAReportDataRes.fromJson(json.decode(str));
String kraRecordResToJson(KRAReportDataRes data) => json.encode(data.toJson());

class KRAReportDataRes {
  List<Result>? result;
  List<SummaryReport>? summaryReport;

  KRAReportDataRes({this.result, this.summaryReport});

  KRAReportDataRes.fromJson(Map<String, dynamic> json) {
    if (json['result'] != null) {
      result = <Result>[];
      json['result'].forEach((v) {
        result!.add(Result.fromJson(v));
      });
    }
    if (json['summaryReport'] != null) {
      summaryReport = <SummaryReport>[];
      json['summaryReport'].forEach((v) {
        summaryReport!.add(SummaryReport.fromJson(v));
      });
    }
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    if (result != null) {
      data['result'] = result!.map((v) => v.toJson()).toList();
    }
    if (summaryReport != null) {
      data['summaryReport'] =
          summaryReport!.map((v) => v.toJson()).toList();
    }
    return data;
  }
}

class Result {
  String? intermediaryname;
  String? intermediarycode;
  String? entityname;
  String? poscode;
  String? arnriano;
  int? kycrecordsinitiated;
  int? kycrecordscustomerapproved;
  int? kycrecordscustomerrejected;
  int? kycrecordscustomerapprovalpending;
  int? kycrecordscustomeresigned;
  int? kycrecordsintermediaryapproved;
  int? kycrecordsintermediaryrejected;
  int? kycrecordsintermediaryapprovalpending;
  int? kycrecordssubmittedtokra;
  int? kycrecordskycverified;
  int? kycrecordsrejected;
  int? kycrecordshold;
  int? kycrecordsinprogress;
  int? kycrecordsadminsubmissionpending;
  String? kycupdatetype;
  int? kycsftppending;
  int? kycsftpfailed;
  int? kycsftpsubmitted;
  int? kycrecordscustomeresignpending;
  int? paytmkyccount;
  int? mfuplkyccount;
  int? icarkyccount;
  int? kycholdcount;
  int? kycrejectedcount;
  int? bandhankycCount;

  Result(
      {this.intermediaryname,
        this.intermediarycode,
        this.entityname,
        this.poscode,
        this.arnriano,
        this.kycrecordsinitiated,
        this.kycrecordscustomerapproved,
        this.kycrecordscustomerrejected,
        this.kycrecordscustomerapprovalpending,
        this.kycrecordscustomeresigned,
        this.kycrecordsintermediaryapproved,
        this.kycrecordsintermediaryrejected,
        this.kycrecordsintermediaryapprovalpending,
        this.kycrecordssubmittedtokra,
        this.kycrecordskycverified,
        this.kycrecordsrejected,
        this.kycrecordshold,
        this.kycrecordsinprogress,
        this.kycrecordsadminsubmissionpending,
        this.kycupdatetype,
        this.kycsftppending,
        this.kycsftpfailed,
        this.kycsftpsubmitted,
        this.kycrecordscustomeresignpending,
        this.paytmkyccount,
        this.mfuplkyccount,
        this.icarkyccount,
        this.kycholdcount,
        this.kycrejectedcount,
        this.bandhankycCount});

  Result.fromJson(Map<String, dynamic> json) {
    intermediaryname = json['intermediaryname'];
    intermediarycode = json['intermediarycode'];
    entityname = json['entityname'];
    poscode = json['poscode'];
    arnriano = json['arnriano'];
    kycrecordsinitiated = json['kycrecordsinitiated'];
    kycrecordscustomerapproved = json['kycrecordscustomerapproved'];
    kycrecordscustomerrejected = json['kycrecordscustomerrejected'];
    kycrecordscustomerapprovalpending =
    json['kycrecordscustomerapprovalpending'];
    kycrecordscustomeresigned = json['kycrecordscustomeresigned'];
    kycrecordsintermediaryapproved = json['kycrecordsintermediaryapproved'];
    kycrecordsintermediaryrejected = json['kycrecordsintermediaryrejected'];
    kycrecordsintermediaryapprovalpending =
    json['kycrecordsintermediaryapprovalpending'];
    kycrecordssubmittedtokra = json['kycrecordssubmittedtokra'];
    kycrecordskycverified = json['kycrecordskycverified'];
    kycrecordsrejected = json['kycrecordsrejected'];
    kycrecordshold = json['kycrecordshold'];
    kycrecordsinprogress = json['kycrecordsinprogress'];
    kycrecordsadminsubmissionpending = json['kycrecordsadminsubmissionpending'];
    kycupdatetype = json['kycupdatetype'];
    kycsftppending = json['kycsftppending'];
    kycsftpfailed = json['kycsftpfailed'];
    kycsftpsubmitted = json['kycsftpsubmitted'];
    kycrecordscustomeresignpending = json['kycrecordscustomeresignpending'];
    paytmkyccount = json['paytmkyccount'];
    mfuplkyccount = json['mfuplkyccount'];
    icarkyccount = json['icarkyccount'];
    kycholdcount = json['kycholdcount'];
    kycrejectedcount = json['kycrejectedcount'];
    bandhankycCount = json['bandhankycCount'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['intermediaryname'] = intermediaryname;
    data['intermediarycode'] = intermediarycode;
    data['entityname'] = entityname;
    data['poscode'] = poscode;
    data['arnriano'] = arnriano;
    data['kycrecordsinitiated'] = kycrecordsinitiated;
    data['kycrecordscustomerapproved'] = kycrecordscustomerapproved;
    data['kycrecordscustomerrejected'] = kycrecordscustomerrejected;
    data['kycrecordscustomerapprovalpending'] =
        kycrecordscustomerapprovalpending;
    data['kycrecordscustomeresigned'] = kycrecordscustomeresigned;
    data['kycrecordsintermediaryapproved'] =
        kycrecordsintermediaryapproved;
    data['kycrecordsintermediaryrejected'] =
        kycrecordsintermediaryrejected;
    data['kycrecordsintermediaryapprovalpending'] =
        kycrecordsintermediaryapprovalpending;
    data['kycrecordssubmittedtokra'] = kycrecordssubmittedtokra;
    data['kycrecordskycverified'] = kycrecordskycverified;
    data['kycrecordsrejected'] = kycrecordsrejected;
    data['kycrecordshold'] = kycrecordshold;
    data['kycrecordsinprogress'] = kycrecordsinprogress;
    data['kycrecordsadminsubmissionpending'] =
        kycrecordsadminsubmissionpending;
    data['kycupdatetype'] = kycupdatetype;
    data['kycsftppending'] = kycsftppending;
    data['kycsftpfailed'] = kycsftpfailed;
    data['kycsftpsubmitted'] = kycsftpsubmitted;
    data['kycrecordscustomeresignpending'] =
        kycrecordscustomeresignpending;
    data['paytmkyccount'] = paytmkyccount;
    data['mfuplkyccount'] = mfuplkyccount;
    data['icarkyccount'] = icarkyccount;
    data['kycholdcount'] = kycholdcount;
    data['kycrejectedcount'] = kycrejectedcount;
    data['bandhankycCount'] = bandhankycCount;
    return data;
  }
}

class SummaryReport {
  String? name;
  int? count;

  SummaryReport({this.name, this.count});

  SummaryReport.fromJson(Map<String, dynamic> json) {
    name = json['name'];
    count = json['count'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['name'] = name;
    data['count'] = count;
    return data;
  }
}

class ExistingReport {
  String? name;
  int? count;
  int? completedCount;

  ExistingReport({this.name, this.count, this.completedCount});

  ExistingReport.fromJson(Map<String, dynamic> json) {
    name = json['name'];
    count = json['count'];
    completedCount = json['completedCount'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['name'] = name;
    data['count'] = count;
    data['completedCount'] = completedCount;
    return data;
  }
}

