import 'dart:convert';

List<KRAReportDataRes> kraRecordResFromJson(List<dynamic> jsonList) {
  return jsonList.map((json) => KRAReportDataRes.fromJson(json)).toList();
}
String kraRecordResToJson(KRAReportDataRes data) => json.encode(data.toJson());

class KRAReportDataRes {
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

  KRAReportDataRes(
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
        this.kycrecordscustomeresignpending});

  KRAReportDataRes.fromJson(Map<String, dynamic> json) {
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
    return data;
  }
}
