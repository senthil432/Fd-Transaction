import 'package:fd_transaction/provider/home_provider.dart';
import 'package:fd_transaction/ui/fd_transaction_page.dart';
import 'package:fd_transaction/utils/constants/app_colors.dart';
import 'package:fd_transaction/utils/constants/app_text_style.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:get/get.dart';
import 'package:provider/provider.dart';
import 'package:responsive_sizer/responsive_sizer.dart';
import '../base/base_page.dart';
import '../model/kra_report_res.dart';
import '../utils/constants/app_fonts.dart';

class HomePage extends BasePage {
  static const id = 'HomePage';

  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends BaseState<HomePage> with BasicPage {
  late HomeProvider _homeProvider;

  @override
  void initState() {
    WidgetsBinding.instance.addPostFrameCallback((timeStamp) {
      _homeProvider.getToken().then((value) {
        _homeProvider.getKRARecordDetails().then((value) {
          setState(() {});
        });
      });
    });
    super.initState();
  }

  @override
  Widget body() {
    return Consumer<HomeProvider>(builder: (context, provider, _) {
      _homeProvider = provider;
      List<KRAReportDataRes> data = _homeProvider.data;

      return SingleChildScrollView(
        child: Container(
          padding: const EdgeInsets.all(10),
          decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(10), color: AppColors.white),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              hSpace(10),
              Align(
                  alignment: Alignment.topCenter,
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceAround,
                    children: [
                      ElevatedButton(
                          onPressed: () {
                            Get.toNamed(FDTransactionPage.id);
                          },
                          child: Text(
                            'Fd-Transaction',
                            style: AppTextStyle.txt16BoldBlack,
                          )),
                      wSpace(15),
                      ElevatedButton(
                          onPressed: () {
                            _homeProvider.getToken().then((value) {
                              _homeProvider.getKRARecordDetails().then((value) {
                                setState(() {});
                              });
                            });
                          },
                          child: Text(
                            'Refresh',
                            style: AppTextStyle.txt16BoldBlack,
                          )),
                    ],
                  )),
              hSpace(5),
              if (_homeProvider.data.isEmpty)
                const SizedBox()
              else
                Column(
                  children: [
                    listItem2(
                      'KYC Initiated',
                      data[0].kycrecordsinitiated.toString(),
                      AppColors.lightBlue,
                      AppColors.white,
                      AppColors.blue,
                    ),
                    Container(
                      padding: const EdgeInsets.all(10),
                      decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(10),
                          color: AppColors.white),
                      child: Column(
                        children: [
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                            mainAxisSize: MainAxisSize.max,
                            children: [
                              Column(
                                children: [
                                  listItem(
                                    'E-sign Pending',
                                    data[0]
                                        .kycrecordscustomeresignpending
                                        .toString(),
                                    AppColors.lightRed,
                                    AppColors.white,
                                    AppColors.red,
                                  ),
                                  hSpace(10),
                                  listItem(
                                    'Submission Pending',
                                    data[0]
                                        .kycrecordsadminsubmissionpending
                                        .toString(),
                                    AppColors.lightRed,
                                    AppColors.white,
                                    AppColors.red,
                                  ),
                                  hSpace(10),
                                  listItem(
                                    'SFTP Pending',
                                    data[0].kycsftppending.toString(),
                                    AppColors.lightRed,
                                    AppColors.white,
                                    AppColors.red,
                                  ),
                                  hSpace(10),
                                  listItem(
                                    'SFTP Failed',
                                    data[0].kycsftpfailed.toString(),
                                    AppColors.lightRed,
                                    AppColors.white,
                                    AppColors.red,
                                  ),
                                  hSpace(10),
                                  listItem(
                                    'Approval Pending',
                                    data[0]
                                        .kycrecordscustomerapprovalpending
                                        .toString(),
                                    AppColors.lightRed,
                                    AppColors.white,
                                    AppColors.red,
                                  ),
                                ],
                              ),
                              wSpace(2),
                              Column(
                                children: [
                                  listItem(
                                    'Customer E-Signed',
                                    data[0]
                                        .kycrecordscustomeresigned
                                        .toString(),
                                    AppColors.lightGreen,
                                    AppColors.white,
                                    AppColors.green,
                                  ),
                                  hSpace(10),
                                  listItem(
                                    'Submitted to KRA',
                                    data[0].kycrecordssubmittedtokra.toString(),
                                    AppColors.lightGreen,
                                    AppColors.white,
                                    AppColors.green,
                                  ),
                                  hSpace(10),
                                  listItem(
                                    'SFTP Submitted',
                                    data[0].kycsftpsubmitted.toString(),
                                    AppColors.lightGreen,
                                    AppColors.white,
                                    AppColors.green,
                                  ),
                                  hSpace(10),
                                  listItem(
                                    'Records InProgress',
                                    data[0].kycrecordsinprogress.toString(),
                                    AppColors.lightGreen,
                                    AppColors.white,
                                    AppColors.green,
                                  ),
                                  hSpace(10),
                                  listItem(
                                    'KYC Verified',
                                    data[0].kycrecordskycverified.toString(),
                                    AppColors.lightGreen,
                                    AppColors.white,
                                    AppColors.green,
                                  ),
                                ],
                              )
                            ],
                          ),
                        ],
                      ),
                    )
                  ],
                ),
            ],
          ),
        ),
      );
    });
  }

  Widget listItem(String title, String content, Color bgColor, Color txtColor,
      Color circleColor) {
    return Container(
      width: MediaQuery.of(context).size.width * 0.43,
      padding: const EdgeInsets.all(5),
      decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(10), color: bgColor),
      child: Column(
        children: [
          Text(
            title,
            textAlign: TextAlign.center,
            style: AppTextStyle.txt16Black,
          ),
          hSpace(10),
          CircleAvatar(
            backgroundColor: circleColor,
            radius: 30,
            child: Text(content,
                style: TextStyle(
                  fontFamily: AppFonts.openSans,
                  fontSize: 20.sp,
                  fontStyle: FontStyle.normal,
                  fontWeight: FontWeight.bold,
                  color: txtColor,
                )),
          )
        ],
      ),
    );
  }

  Widget listItem2(String title, String content, Color bgColor, Color txtColor,
      Color circleColor) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(5),
      margin: const EdgeInsets.only(top: 5, left: 10, right: 10),
      decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(10), color: bgColor),
      child: Column(
        children: [
          Text(
            title,
            textAlign: TextAlign.center,
            style: AppTextStyle.txt16Black,
          ),
          hSpace(10),
          CircleAvatar(
            backgroundColor: circleColor,
            radius: 40,
            child: Padding(
              padding: const EdgeInsets.all(4),
              child: Text(content,
                  style: TextStyle(
                    fontFamily: AppFonts.openSans,
                    fontSize: 20.sp,
                    fontStyle: FontStyle.normal,
                    fontWeight: FontWeight.bold,
                    color: txtColor,
                  )),
            ),
          )
        ],
      ),
    );
  }

  void clearValues() {}
}
