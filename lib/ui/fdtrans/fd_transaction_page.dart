import 'package:fd_transaction/provider/fd_transaction_provider.dart';
import 'package:fd_transaction/utils/constants/app_colors.dart';
import 'package:fd_transaction/utils/constants/app_text_style.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../base/base_page.dart';

class FDTransactionPage extends BasePage {
  static const id = 'FDTransactionPage';

  const FDTransactionPage({super.key});

  @override
  State<FDTransactionPage> createState() => _FDTransactionPageState();
}

class _FDTransactionPageState extends BaseState<FDTransactionPage> with BasicPage {
  late FDTransactionProvider _fdTransProvider;

  @override
  void initState() {
    WidgetsBinding.instance.addPostFrameCallback((timeStamp) {
      _fdTransProvider.getToken().then((value) {
        setState(() {});
      });
    });
    super.initState();
  }

  @override
  Widget body() {
    return Consumer<FDTransactionProvider>(builder: (context, provider, _) {
      _fdTransProvider = provider;
      return SingleChildScrollView(
        child: Container(
          margin: const EdgeInsets.all(10),
          padding: const EdgeInsets.all(10),
          decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(10), color: AppColors.white),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Align(
                alignment: Alignment.topRight,
                child: ElevatedButton(
                    onPressed: () {
                      clearValues();
                    },
                    child: Text(
                      'Clear Values',
                      style: AppTextStyle.txt16BoldBlack,
                    )),
              ),
              Visibility(
                visible: _fdTransProvider.enableErrorView,
                child: Container(
                  padding: const EdgeInsets.all(10),
                  decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(10),
                      color: AppColors.background
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      hSpace(10),
                      Text('Api Name', style: AppTextStyle.txt16Black,),
                      Text(_fdTransProvider.apiName, style: AppTextStyle.txt16Blue,),
                      hSpace(10),
                      Text('Input', style: AppTextStyle.txt16Black,),
                      Text(_fdTransProvider.apiInput, style: AppTextStyle.txt16Blue,),
                      hSpace(10),
                      Text('Output', style: AppTextStyle.txt16Black,),
                      Text(_fdTransProvider.apiOutput, style: AppTextStyle.txt16Blue,),
                      hSpace(10),
                    ],
                  ),
                ),
              ),
              hSpace(10),
              Text(
                'Pan No',
                style: AppTextStyle.txt16Blue,
              ),
              Row(
                children: [
                  Radio(
                    value: 'APEPS3104C',
                    onChanged: (val) {
                      setState(() {
                        _fdTransProvider.panNo = "APEPS3104C";
                      });
                    },
                    groupValue: _fdTransProvider.panNo,
                  ),
                  Text(
                    'APEPS3104C',
                    style: AppTextStyle.txt15Black,
                  ),
                  wSpace(10),
                  Radio(
                    value: 'ABPPV9687A',
                    onChanged: (val) {
                      setState(() {
                        _fdTransProvider.panNo = "ABPPV9687A";
                      });
                    },
                    groupValue: _fdTransProvider.panNo,
                  ),
                  Text(
                    'PNB-ABPPV9687A',
                    style: AppTextStyle.txt15Black,
                  ),
                ],
              ),
              hSpace(20),
              Text(
                'Issuer Code',
                style: AppTextStyle.txt16Blue,
              ),
              Row(
                children: [
                  Radio(
                    value: 'BajajFD',
                    onChanged: (val) {
                      setState(() {
                        _fdTransProvider.issuerCode = "BajajFD";
                      });
                    },
                    groupValue: _fdTransProvider.issuerCode,
                  ),
                  Text(
                    'BajajFD',
                    style: AppTextStyle.txt15Black,
                  ),
                  wSpace(30),
                  Radio(
                    value: 'MahindraFD',
                    onChanged: (val) {
                      setState(() {
                        _fdTransProvider.issuerCode = "MahindraFD";
                      });
                    },
                    groupValue: _fdTransProvider.issuerCode,
                  ),
                  Text(
                    'MahindraFD',
                    style: AppTextStyle.txt15Black,
                  ),
                ],
              ),
              Row(
                children: [
                  Radio(
                    value: 'PNBHFLFD',
                    onChanged: (val) {
                      setState(() {
                        _fdTransProvider.issuerCode = "PNBHFLFD";
                      });
                    },
                    groupValue: _fdTransProvider.issuerCode,
                  ),
                  Text(
                    'PNBHFLFD',
                    style: AppTextStyle.txt15Black,
                  ),
                  wSpace(30),
                  Radio(
                    value: 'ShriramFD',
                    onChanged: (val) {
                      setState(() {
                        _fdTransProvider.issuerCode = "ShriramFD";
                      });
                    },
                    groupValue: _fdTransProvider.issuerCode,
                  ),
                  Text(
                    'ShriramFD',
                    style: AppTextStyle.txt15Black,
                  ),
                ],
              ),
              hSpace(20),
              Text(
                'Product Name',
                style: AppTextStyle.txt16Blue,
              ),
              Row(
                children: [
                  Radio(
                    value: 'Bajaj Fixed Deposit',
                    onChanged: (val) {
                      setState(() {
                        _fdTransProvider.productName = "Bajaj Fixed Deposit";
                      });
                    },
                    groupValue: _fdTransProvider.productName,
                  ),
                  Text(
                    'Bajaj',
                    style: AppTextStyle.txt15Black,
                  ),
                  wSpace(30),
                  Radio(
                    value: 'Mahindra Fixed Deposit',
                    onChanged: (val) {
                      setState(() {
                        _fdTransProvider.productName = "Mahindra Fixed Deposit";
                      });
                    },
                    groupValue: _fdTransProvider.productName,
                  ),
                  Text(
                    'Mahindra',
                    style: AppTextStyle.txt15Black,
                  ),
                ],
              ),
              Row(
                children: [
                  Radio(
                    value: 'PNB Housing Finance Limited',
                    onChanged: (val) {
                      setState(() {
                        _fdTransProvider.productName =
                        "PNB Housing Finance Limited";
                      });
                    },
                    groupValue: _fdTransProvider.productName,
                  ),
                  Text(
                    'PNB',
                    style: AppTextStyle.txt15Black,
                  ),
                  wSpace(30),
                  Radio(
                    value: 'Shriram Fixed Deposit',
                    onChanged: (val) {
                      setState(() {
                        _fdTransProvider.productName = "Shriram Fixed Deposit";
                      });
                    },
                    groupValue: _fdTransProvider.productName,
                  ),
                  Text(
                    'Shriram',
                    style: AppTextStyle.txt15Black,
                  ),
                ],
              ),
              hSpace(20),
              Text(
                'Interest Type',
                style: AppTextStyle.txt16Blue,
              ),
              Row(
                children: [
                  Radio(
                    value: 'Cumulative',
                    onChanged: (val) {
                      setState(() {
                        _fdTransProvider.interestType = "Cumulative";
                      });
                    },
                    groupValue: _fdTransProvider.interestType,
                  ),
                  Text(
                    'Cumulative',
                    style: AppTextStyle.txt15Black,
                  ),
                  wSpace(30),
                  Radio(
                    value: 'Non-Cumulative',
                    onChanged: (val) {
                      setState(() {
                        _fdTransProvider.interestType = "Non-Cumulative";
                      });
                    },
                    groupValue: _fdTransProvider.interestType,
                  ),
                  Text(
                    'Non-Cumulative',
                    style: AppTextStyle.txt15Black,
                  ),
                ],
              ),
              hSpace(20),
              Text(
                'Interest Frequency',
                style: AppTextStyle.txt16Blue,
              ),
              Row(
                children: [
                  Radio(
                    value: 'Monthly',
                    onChanged: (val) {
                      setState(() {
                        _fdTransProvider.interestFreq = "Monthly";
                      });
                    },
                    groupValue: _fdTransProvider.interestFreq,
                  ),
                  Text(
                    'Monthly',
                    style: AppTextStyle.txt15Black,
                  ),
                  wSpace(30),
                  Radio(
                    value: 'Quarterly',
                    onChanged: (val) {
                      setState(() {
                        _fdTransProvider.interestFreq = "Quarterly";
                      });
                    },
                    groupValue: _fdTransProvider.interestFreq,
                  ),
                  Text(
                    'Quarterly',
                    style: AppTextStyle.txt15Black,
                  ),
                ],
              ),
              Row(
                children: [
                  Radio(
                    value: 'Half Yearly',
                    onChanged: (val) {
                      setState(() {
                        _fdTransProvider.interestFreq = "Half Yearly";
                      });
                    },
                    groupValue: _fdTransProvider.interestFreq,
                  ),
                  Text(
                    'Half Yearly',
                    style: AppTextStyle.txt15Black,
                  ),
                  wSpace(30),
                  Radio(
                    value: 'Annual',
                    onChanged: (val) {
                      setState(() {
                        _fdTransProvider.interestFreq = "Annual";
                      });
                    },
                    groupValue: _fdTransProvider.interestFreq,
                  ),
                  Text(
                    'Annual',
                    style: AppTextStyle.txt15Black,
                  ),
                ],
              ),
              hSpace(20),
              Text(
                'Interest Rate',
                style: AppTextStyle.txt16Blue,
              ),
              TextField(
                controller: _fdTransProvider.interestRate,
                keyboardType: TextInputType.number,
              ),
              hSpace(20),
              Text(
                'Investment TenureInMonth',
                style: AppTextStyle.txt16Blue,
              ),
              TextField(
                controller: _fdTransProvider.tenureMonth,
                keyboardType: TextInputType.number,
              ),
              hSpace(20),
              Align(
                alignment: Alignment.center,
                child: ElevatedButton(
                    onPressed: () {
                      _fdTransProvider.checkInitTransaction();
                    },
                    child: Text(
                      'Initiate FD Transaction',
                      style: AppTextStyle.txt16BoldBlack,
                    )),
              )
            ],
          ),
        ),
      );
    });
  }

  void clearValues() {
    setState(() {
      _fdTransProvider.panNo = '';
      _fdTransProvider.issuerCode = '';
      _fdTransProvider.productName = '';
      _fdTransProvider.interestType = '';
      _fdTransProvider.interestFreq = '';
      _fdTransProvider.interestRate.text = '';
      _fdTransProvider.tenureMonth.text = '';

      _fdTransProvider.enableErrorView = false;
      _fdTransProvider.apiName = '';
      _fdTransProvider.apiInput = '';
      _fdTransProvider.apiOutput = '';

    });
  }
}
