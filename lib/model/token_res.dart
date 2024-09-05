import 'dart:convert';

TokenRes tokenResFromJson(String str) => TokenRes.fromJson(json.decode(str));
String tokenResToJson(TokenRes data) => json.encode(data.toJson());

class TokenRes {
  bool? success;
  String? message;
  String? errorCode;
  String? accessToken;

  TokenRes({this.success, this.message, this.errorCode, this.accessToken});

  TokenRes.fromJson(Map<String, dynamic> json) {
    success = json['success'];
    message = json['message'];
    errorCode = json['errorCode'];
    accessToken = json['accessToken'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['success'] = success;
    data['message'] = message;
    data['errorCode'] = errorCode;
    data['accessToken'] = accessToken;
    return data;
  }
}
