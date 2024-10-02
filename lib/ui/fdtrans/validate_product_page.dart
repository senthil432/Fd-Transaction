import 'package:fd_transaction/provider/validate_product_provider.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:provider/provider.dart';
import '../../base/base_page.dart';
import '../../utils/constants/app_colors.dart';
import '../../utils/constants/app_text_style.dart';

class ValidateProductPage extends BasePage {
  static const id = 'ValidateProductPage';

  const ValidateProductPage({super.key});

  @override
  State<ValidateProductPage> createState() => _ValidateProductPageState();
}

class _ValidateProductPageState extends BaseState<ValidateProductPage>
    with BasicPage {
  late ValidateProductProvider _provider;

  @override
  void initState() {
    WidgetsBinding.instance.addPostFrameCallback((timeStamp) {
      var args = Get.arguments;
      _provider.panNo.text = args["PanNo"];
      _provider.transactionNo = args["TransactionNo"];
    });
    super.initState();
  }

  @override
  Widget body() {
    return Consumer<ValidateProductProvider>(builder: (context, provider, _) {
      _provider = provider;
      return SingleChildScrollView(
        child: Container(
          margin: const EdgeInsets.all(10),
          padding: const EdgeInsets.all(10),
          decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(10), color: AppColors.white),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Pan No',
                style: AppTextStyle.txt16Blue,
              ),
              TextField(
                controller: _provider.panNo,
                keyboardType: TextInputType.text,
              ),
              hSpace(20),
              Text(
                'Code',
                style: AppTextStyle.txt16Blue,
              ),
              TextField(
                controller: _provider.code,
                keyboardType: TextInputType.text,
              ),
              hSpace(20),
              Align(
                alignment: Alignment.topRight,
                child: TextButton(
                    onPressed: () {
                      _provider.getToken().then((value) {
                        _provider.sendCode();
                      });
                    },
                    child: Text(
                      'Resend Code',
                      style: AppTextStyle.txt16BoldBlack,
                    )),
              ),
              hSpace(20),
              Align(
                alignment: Alignment.center,
                child: ElevatedButton(
                    onPressed: () {
                      _provider.checkSubmit();
                    },
                    child: Text(
                      'Initiate Payment',
                      style: AppTextStyle.txt16BoldBlack,
                    )),
              )
            ],
          ),
        ),
      );
    });
  }

  @override
  void dispose() {
    _provider.panNo.text = '';
    _provider.transactionNo = '';
    _provider.code.text = '';
    super.dispose();
  }
}
