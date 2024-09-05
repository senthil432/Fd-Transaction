import 'dart:convert';

ValidateProductRes validateProductResFromJson(String str) => ValidateProductRes.fromJson(json.decode(str));
String validateProductResToJson(ValidateProductRes data) => json.encode(data.toJson());

class ValidateProductRes {
  bool? success;
  String? message;
  String? errorCode;

  ValidateProductRes({this.success, this.message, this.errorCode});

  ValidateProductRes.fromJson(Map<String, dynamic> json) {
    success = json['success'];
    message = json['message'];
    errorCode = json['errorCode'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['success'] = success;
    data['message'] = message;
    data['errorCode'] = errorCode;
    return data;
  }
}
