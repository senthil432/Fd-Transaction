import 'dart:convert';
import 'package:fd_transaction/utils/constants/app_text_style.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:provider/provider.dart';
import 'package:webview_flutter/webview_flutter.dart';
import '../../base/base_page.dart';
import '../../provider/fd_payment_provider.dart';
import '../../utils/constants/app_colors.dart';

class FdPaymentPage extends BasePage {
  static const id = 'FdPaymentPage';

  const FdPaymentPage({super.key});

  @override
  State<FdPaymentPage> createState() => _FdPaymentPageState();
}

class _FdPaymentPageState extends BaseState<FdPaymentPage> with BasicPage {
  late FdPaymentProvider _provider;
  String url = '';
  String productName = '';
  WebViewController? controller;

  @override
  void initState() {
    var args = Get.arguments;
    url = args['Url'];
    productName = args['Product'];
    initController();
    super.initState();
  }

  void initController() {
    controller = WebViewController()
      ..setJavaScriptMode(JavaScriptMode.unrestricted)
      ..setBackgroundColor(const Color(0x00000000))
      ..setNavigationDelegate(
        NavigationDelegate(
          onProgress: (int progress) {},
          onPageStarted: (String url) {
            print('URL--${url}');

            if (url.contains('fdresult')) {
              final uri = Uri.parse(url);
              final kycResult = uri.queryParameters['fdresult'];

              if (kycResult != null) {
                decodeBase64ToJson(kycResult);
              }
            }
          },
          onPageFinished: (String url) {},
          onWebResourceError: (WebResourceError error) {},
        ),
      )
      ..loadRequest(Uri.parse(url));
  }

  void decodeBase64ToJson(String base64String) {
    try {
      final decodedBytes = base64Decode(base64String);
      final decodedString = utf8.decode(decodedBytes);

      setState(() {
        _provider.jsonObject = jsonDecode(decodedString);
      });

      print("JSON--${_provider.jsonObject}");


      final paymentStatus = _provider.jsonObject['PaymentProcessedStatus'] ?? '';
      final eSignStatus = _provider.jsonObject['eSignProcessedStatus'] ?? '';

      if (paymentStatus == "Paid" && eSignStatus == "Completed") {
        setState(() {
          _provider.visibleWebView = false;
          _provider.visibleStatus = false;
        });
        alertPaymentSuccess('Fd Transaction and E-sign Completed');

      } else if (paymentStatus == "Paid" && eSignStatus == "Pending") {
        setState(() {
          _provider.visibleWebView = false;
          _provider.visibleStatus = true;
        });

      }  else {
        alertPaymentSuccess('Something went wrong. Try again later.!');
      }

    } catch (e) {
      alertPaymentSuccess('Something went wrong. Try again later.!\nError$e');
    }
  }

  void alertPaymentSuccess(String msg) {
    showCupertinoDialog(
        context: Get.context!,
        builder: (context) => CupertinoAlertDialog(
              content: Text(msg),
              actions: [
                CupertinoDialogAction(
                    onPressed: () {
                      Navigator.pop(context);
                      Get.back();
                    },
                    child: const Text("Ok")),
              ],
            ));
  }

  @override
  Widget body() {
    return Consumer<FdPaymentProvider>(builder: (context, provider, _) {
      _provider = provider;
      return Column(
        children: [
          _provider.visibleWebView == true
              ? Expanded(
                  child: WebViewWidget(
                    controller: controller!,
                  ),
                )
              : _provider.visibleStatus == true && _provider.jsonObject != null
                  ? Container(
                      margin: const EdgeInsets.all(10),
                      padding: const EdgeInsets.all(10),
                      decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(10),
                          color: AppColors.white),
                      child: Column(
                        children: [
                          hSpace(30),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Text(
                                'CustomerOnBoardUpdateStatus',
                                style: AppTextStyle.txt15Black,
                              ),
                              Text(
                                _provider.jsonObject[
                                        "CustomerOnBoardUpdateStatus"] ??
                                    '',
                                style: AppTextStyle.txt15Blue,
                              ),
                            ],
                          ),
                          hSpace(30),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Text(
                                'CustomerKYCDocumentUpdateStatus',
                                style: AppTextStyle.txt15Black,
                              ),
                              Text(
                                _provider.jsonObject[
                                        "CustomerKYCDocumentUpdateStatus"] ??
                                    '',
                                style: AppTextStyle.txt15Blue,
                              ),
                            ],
                          ),
                          hSpace(30),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Text(
                                'FDInitiatedStatus',
                                style: AppTextStyle.txt15Black,
                              ),
                              Text(
                                _provider.jsonObject["FDInitiatedStatus"] ?? '',
                                style: AppTextStyle.txt15Blue,
                              ),
                            ],
                          ),
                          hSpace(30),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Text(
                                'PennyDropUpdateStatus',
                                style: AppTextStyle.txt15Black,
                              ),
                              Text(
                                _provider.jsonObject["PennyDropUpdateStatus"] ??
                                    '',
                                style: AppTextStyle.txt15Blue,
                              ),
                            ],
                          ),
                          hSpace(30),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Text(
                                'ConsentCodeUpdateStatus',
                                style: AppTextStyle.txt15Black,
                              ),
                              Text(
                                _provider.jsonObject[
                                        "ConsentCodeUpdateStatus"] ??
                                    '',
                                style: AppTextStyle.txt15Blue,
                              ),
                            ],
                          ),
                          hSpace(30),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Text(
                                'PaymentProcessedStatus',
                                style: AppTextStyle.txt15Black,
                              ),
                              Text(
                                _provider
                                        .jsonObject["PaymentProcessedStatus"] ??
                                    '',
                                style: AppTextStyle.txt15Blue,
                              ),
                            ],
                          ),
                          hSpace(30),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Text(
                                'eSignProcessedStatus',
                                style: AppTextStyle.txt15Black,
                              ),
                              Text(
                                _provider.jsonObject["eSignProcessedStatus"] ??
                                    '',
                                style: AppTextStyle.txt15Blue,
                              ),
                            ],
                          ),
                          hSpace(30),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Text(
                                'FDSubmissionStatus',
                                style: AppTextStyle.txt15Black,
                              ),
                              Text(
                                _provider.jsonObject["FDSubmissionStatus"] ??
                                    '',
                                style: AppTextStyle.txt15Blue,
                              ),
                            ],
                          ),
                          hSpace(30),
                          productName == "PNBHFLFD" &&
                                  _provider.jsonObject["eSignProcessedStatus"] == "Pending"
                              ? ElevatedButton(
                                  onPressed: () {
                                    _provider.transactionDetails().then((value) {
                                      if(value.isNotEmpty) {
                                        setState(() {
                                           _provider.visibleWebView = true;
                                           _provider.visibleStatus = false;
                                           _provider.jsonObject = null;
                                           url = value;
                                           controller?.reload();
                                        });
                                      }
                                    });
                                  },
                                  child: Text(
                                    'Initiate E-Sign',
                                    style: AppTextStyle.txt16BoldBlack,
                                  ))
                              : ElevatedButton(
                                  onPressed: () {
                                    Get.back();
                                  },
                                  child: Text(
                                    'Go Back',
                                    style: AppTextStyle.txt16BoldBlack,
                                  ))
                        ],
                      ),
                    )
                  : const SizedBox()
        ],
      );
    });
  }

  @override
  void dispose() {
    url = '';
    productName = '';
    _provider.jsonObject = null;
    _provider.visibleWebView = true;
    _provider.visibleStatus = false;
    super.dispose();
  }
}
