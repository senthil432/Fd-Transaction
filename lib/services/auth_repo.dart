import 'dart:convert';
import 'package:dartz/dartz.dart';
import 'package:fd_transaction/model/send_code_res.dart';
import 'package:fd_transaction/model/transaction_detail_res.dart';
import 'package:fd_transaction/model/validate_product_res.dart';
import 'package:fd_transaction/services/api_urls.dart';
import '../base/base_repo.dart';
import '../model/kra_report_res.dart';
import '../model/token_res.dart';
import '../model/transaction_init_res.dart';
import 'api_methods.dart';

class AuthRepo extends BaseRepo {

  String token() {
    var token = '';
    if(pref.token.isNotEmpty) {
      token = 'Bearer ${pref.token}';
    }
    return token;
  }

  // Token
  Future<Either<dynamic, TokenRes>> getToken(Map<String, String> input) async {
    try {
      final response = await apiClient.apiClient(
        path: apiToken,
        method: ApiMethod.post,
        header: tokenHeader(''),
        body: input,
      );
      return response.fold((l) {
        return Left(l);
      }, (r) {
        final response = tokenResFromJson(r.toString());
        return Right(response);
      });
    } catch (e) {
      return Left(e.toString());
    }
  }

  // Fd Transaction Init
  Future<Either<dynamic, TransactionInitRes>> transactionInit(Map<String, dynamic> input) async {
    try {
      final response = await apiClient.apiClient(
        path: apiFdInitTransaction,
        method: ApiMethod.post,
        header: tokenHeader(token()),
        body: input,
      );
      return response.fold((l) {
        return Left(l);
      }, (r) {
        final response = transactionInitResFromJson(r.toString());
        return Right(response);
      });
    } catch (e) {
      return Left(e.toString());
    }
  }

  // Transaction Detail
  Future<Either<dynamic, TransactionDetailRes>> transactionDetails(Map<String, String> input) async {
    try {
      final response = await apiClient.apiClient(
        path: apiTransactionDetails,
        method: ApiMethod.post,
        header: tokenHeader(token()),
        body: input,
      );
      return response.fold((l) {
        return Left(l);
      }, (r) {
        final response = transactionDetailResFromJson(r.toString());
        return Right(response);
      });
    } catch (e) {
      return Left(e.toString());
    }
  }

  // Validate Product
  Future<Either<dynamic, ValidateProductRes>> validateProduct(Map<String, String> input) async {
    try {
      final response = await apiClient.apiClient(
        path: apiValidateProduct,
        method: ApiMethod.post,
        header: tokenHeader(token()),
        body: input,
      );
      return response.fold((l) {
        return Left(l);
      }, (r) {
        final response = validateProductResFromJson(r.toString());
        return Right(response);
      });
    } catch (e) {
      return Left(e.toString());
    }
  }

  // Send Code
  Future<Either<dynamic, SendCodeRes>> sendCode(Map<String, String> input) async {
    try {
      final response = await apiClient.apiClient(
        path: apiSendCode,
        method: ApiMethod.post,
        header: tokenHeader(token()),
        body: input,
      );
      return response.fold((l) {
        return Left(l);
      }, (r) {
        final response = sendCodeResFromJson(r.toString());
        return Right(response);
      });
    } catch (e) {
      return Left(e.toString());
    }
  }

  // KRA Record
  Future<Either<dynamic, List<KRAReportDataRes>>> getKRARecord(Map<String, String> input) async {
    try {
      final response = await apiClient.apiClient(
        path: apiKRARecord,
        method: ApiMethod.get,
        header: tokenHeader(token()),
        body: input,
      );
      return response.fold((l) {
        return Left(l);
      }, (r) {
        List<dynamic> jsonList = jsonDecode(r);
        final response = kraRecordResFromJson(jsonList);
        return Right(response);
      });
    } catch (e) {
      return Left(e.toString());
    }
  }
}