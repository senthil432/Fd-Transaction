import 'dart:convert';

TransactionDetailRes transactionDetailResFromJson(String str) => TransactionDetailRes.fromJson(json.decode(str));
String transactionDetailResToJson(TransactionDetailRes data) => json.encode(data.toJson());

class TransactionDetailRes {
  bool? success;
  String? message;
  String? errorCode;
  EventStatus? eventStatus;
  FdTransactionDetails? fdTransactionDetails;

  TransactionDetailRes(
      {this.success,
        this.message,
        this.errorCode,
        this.eventStatus,
        this.fdTransactionDetails});

  TransactionDetailRes.fromJson(Map<String, dynamic> json) {
    success = json['success'];
    message = json['message'];
    errorCode = json['errorCode'];
    eventStatus = json['eventStatus'] != null
        ? EventStatus.fromJson(json['eventStatus'])
        : null;
    fdTransactionDetails = json['fdTransactionDetails'] != null
        ? FdTransactionDetails.fromJson(json['fdTransactionDetails'])
        : null;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['success'] = success;
    data['message'] = message;
    data['errorCode'] = errorCode;
    if (eventStatus != null) {
      data['eventStatus'] = eventStatus!.toJson();
    }
    if (fdTransactionDetails != null) {
      data['fdTransactionDetails'] = fdTransactionDetails!.toJson();
    }
    return data;
  }
}

class EventStatus {
  String? customerOnBoardUpdateStatus;
  String? customerKYCDocumentUpdateStatus;
  String? fdInitiatedStatus;
  String? pennyDropUpdateStatus;
  String? consentCodeUpdateStatus;
  String? paymentProcessedStatus;
  String? eSignProcessedStatus;
  String? fdSubmissionStatus;
  String? fdAccountCreatedStatus;
  String? redirectWebURLLink;

  EventStatus(
      {this.customerOnBoardUpdateStatus,
        this.customerKYCDocumentUpdateStatus,
        this.fdInitiatedStatus,
        this.pennyDropUpdateStatus,
        this.consentCodeUpdateStatus,
        this.paymentProcessedStatus,
        this.eSignProcessedStatus,
        this.fdSubmissionStatus,
        this.fdAccountCreatedStatus,
        this.redirectWebURLLink});

  EventStatus.fromJson(Map<String, dynamic> json) {
    customerOnBoardUpdateStatus = json['customerOnBoardUpdateStatus'];
    customerKYCDocumentUpdateStatus = json['customerKYCDocumentUpdateStatus'];
    fdInitiatedStatus = json['fdInitiatedStatus'];
    pennyDropUpdateStatus = json['pennyDropUpdateStatus'];
    consentCodeUpdateStatus = json['consentCodeUpdateStatus'];
    paymentProcessedStatus = json['paymentProcessedStatus'];
    eSignProcessedStatus = json['eSignProcessedStatus'];
    fdSubmissionStatus = json['fdSubmissionStatus'];
    fdAccountCreatedStatus = json['fdAccountCreatedStatus'];
    redirectWebURLLink = json['redirectWebURLLink'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['customerOnBoardUpdateStatus'] = customerOnBoardUpdateStatus;
    data['customerKYCDocumentUpdateStatus'] =
        customerKYCDocumentUpdateStatus;
    data['fdInitiatedStatus'] = fdInitiatedStatus;
    data['pennyDropUpdateStatus'] = pennyDropUpdateStatus;
    data['consentCodeUpdateStatus'] = consentCodeUpdateStatus;
    data['paymentProcessedStatus'] = paymentProcessedStatus;
    data['eSignProcessedStatus'] = eSignProcessedStatus;
    data['fdSubmissionStatus'] = fdSubmissionStatus;
    data['fdAccountCreatedStatus'] = fdAccountCreatedStatus;
    data['redirectWebURLLink'] = redirectWebURLLink;
    return data;
  }
}

class FdTransactionDetails {
  String? panNo;
  String? fdRegistrationNo;
  String? fdInitiatedDate;
  String? customerFirstName;
  String? customerLastName;
  String? dateOfBirth;
  String? emailId;
  String? mobileNumber;
  String? nomineeName;
  String? ckycStatus;
  String? productName;
  String? interestType;
  String? interestFrequency;
  double? interestRate;
  double? investmentAmount;
  int? investmentTenureInMonths;
  bool? autoRenewal;
  String? renewalTypeOption;
  String? paymentMode;
  String? paymentGatewayTransactionId;
  String? paymentGatewayStatusRemarks;
  String? fdAccountStatus;
  String? fdAccountID;
  String? fdMaturityDate;
  double? fdMaturityAmount;
  String? fdSubmissionStatusRemarks;

  FdTransactionDetails(
      {this.panNo,
        this.fdRegistrationNo,
        this.fdInitiatedDate,
        this.customerFirstName,
        this.customerLastName,
        this.dateOfBirth,
        this.emailId,
        this.mobileNumber,
        this.nomineeName,
        this.ckycStatus,
        this.productName,
        this.interestType,
        this.interestFrequency,
        this.interestRate,
        this.investmentAmount,
        this.investmentTenureInMonths,
        this.autoRenewal,
        this.renewalTypeOption,
        this.paymentMode,
        this.paymentGatewayTransactionId,
        this.paymentGatewayStatusRemarks,
        this.fdAccountStatus,
        this.fdAccountID,
        this.fdMaturityDate,
        this.fdMaturityAmount,
        this.fdSubmissionStatusRemarks});

  FdTransactionDetails.fromJson(Map<String, dynamic> json) {
    panNo = json['panNo'];
    fdRegistrationNo = json['fdRegistrationNo'];
    fdInitiatedDate = json['fdInitiatedDate'];
    customerFirstName = json['customerFirstName'];
    customerLastName = json['customerLastName'];
    dateOfBirth = json['dateOfBirth'];
    emailId = json['emailId'];
    mobileNumber = json['mobileNumber'];
    nomineeName = json['nomineeName'];
    ckycStatus = json['ckycStatus'];
    productName = json['productName'];
    interestType = json['interestType'];
    interestFrequency = json['interestFrequency'];
    interestRate = json['interestRate'];
    investmentAmount = json['investmentAmount'];
    investmentTenureInMonths = json['investmentTenureInMonths'];
    autoRenewal = json['autoRenewal'];
    renewalTypeOption = json['renewalTypeOption'];
    paymentMode = json['paymentMode'];
    paymentGatewayTransactionId = json['paymentGatewayTransactionId'];
    paymentGatewayStatusRemarks = json['paymentGatewayStatusRemarks'];
    fdAccountStatus = json['fdAccountStatus'];
    fdAccountID = json['fdAccountID'];
    fdMaturityDate = json['fdMaturityDate'];
    fdMaturityAmount = json['fdMaturityAmount'];
    fdSubmissionStatusRemarks = json['fdSubmissionStatusRemarks'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['panNo'] = panNo;
    data['fdRegistrationNo'] = fdRegistrationNo;
    data['fdInitiatedDate'] = fdInitiatedDate;
    data['customerFirstName'] = customerFirstName;
    data['customerLastName'] = customerLastName;
    data['dateOfBirth'] = dateOfBirth;
    data['emailId'] = emailId;
    data['mobileNumber'] = mobileNumber;
    data['nomineeName'] = nomineeName;
    data['ckycStatus'] = ckycStatus;
    data['productName'] = productName;
    data['interestType'] = interestType;
    data['interestFrequency'] = interestFrequency;
    data['interestRate'] = interestRate;
    data['investmentAmount'] = investmentAmount;
    data['investmentTenureInMonths'] = investmentTenureInMonths;
    data['autoRenewal'] = autoRenewal;
    data['renewalTypeOption'] = renewalTypeOption;
    data['paymentMode'] = paymentMode;
    data['paymentGatewayTransactionId'] = paymentGatewayTransactionId;
    data['paymentGatewayStatusRemarks'] = paymentGatewayStatusRemarks;
    data['fdAccountStatus'] = fdAccountStatus;
    data['fdAccountID'] = fdAccountID;
    data['fdMaturityDate'] = fdMaturityDate;
    data['fdMaturityAmount'] = fdMaturityAmount;
    data['fdSubmissionStatusRemarks'] = fdSubmissionStatusRemarks;
    return data;
  }
}
