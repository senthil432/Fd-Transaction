import 'dart:convert';

TransactionInitRes transactionInitResFromJson(String str) => TransactionInitRes.fromJson(json.decode(str));
String transactionInitResToJson(TransactionInitRes data) => json.encode(data.toJson());

class TransactionInitRes {
  String? fdRegistrationNo;
  bool? success;
  String? message;
  Null? errorCode;

  TransactionInitRes(
      {this.fdRegistrationNo, this.success, this.message, this.errorCode});

  TransactionInitRes.fromJson(Map<String, dynamic> json) {
    fdRegistrationNo = json['fdRegistrationNo'];
    success = json['success'];
    message = json['message'];
    errorCode = json['errorCode'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['fdRegistrationNo'] = fdRegistrationNo;
    data['success'] = success;
    data['message'] = message;
    data['errorCode'] = errorCode;
    return data;
  }
}
