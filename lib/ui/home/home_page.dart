import 'package:fd_transaction/provider/home_provider.dart';
import 'package:fd_transaction/ui/fdtrans/fd_transaction_page.dart';
import 'package:fd_transaction/utils/constants/app_colors.dart';
import 'package:fd_transaction/utils/constants/app_text_style.dart';
import 'package:fd_transaction/utils/notification/local_notification.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:provider/provider.dart';
import 'package:responsive_sizer/responsive_sizer.dart';
import '../../base/base_page.dart';
import '../../utils/constants/app_fonts.dart';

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
    notificationPermission();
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
  PreferredSizeWidget? appBar() {
    return AppBar(
      title: const Align(
        alignment: Alignment.center,
        child: Text(
          '',
        ),
      ),
      actions: [
        ElevatedButton(
            onPressed: () {
              Get.toNamed(FDTransactionPage.id);
            },
            child: Text(
              'New',
              style: AppTextStyle.txt16BoldBlack,
            )),
        wSpace(15),
        ElevatedButton(
            onPressed: () {
              Get.toNamed(FDTransactionPage.id);
            },
            child: Text(
              'Fd-Trans',
              style: AppTextStyle.txt16BoldBlack,
            )),
        wSpace(15),
        ElevatedButton(
            onPressed: () {
              /* _homeProvider.getToken().then((value) {
                _homeProvider.getKRARecordDetails().then((value) {
                  setState(() {});
                });
              });*/

              _homeProvider.notificationId++;

              LocalNotifications().showGroupNotification(
                  _homeProvider.notificationId,
                  '${_homeProvider.notificationId} - Boharr track',
                  'boharr transaction triggered.');
            },
            child: Text(
              'Refresh',
              style: AppTextStyle.txt16BoldBlack,
            )),
      ],
      backgroundColor: AppColors.blue,
    );
  }

  @override
  Widget body() {
    return Consumer<HomeProvider>(builder: (context, provider, _) {
      _homeProvider = provider;

      return SingleChildScrollView(
        child: Container(
          decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(10), color: AppColors.white),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                width: double.infinity,
                decoration: const BoxDecoration(
                    color: AppColors.blue,
                    borderRadius: BorderRadius.only(
                        bottomLeft: Radius.circular(20),
                        bottomRight: Radius.circular(20))),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Align(
                      alignment: Alignment.topRight,
                      child: Padding(
                        padding: const EdgeInsets.only(left: 10, right: 10),
                        child: Text(
                            style: AppTextStyle.txt16White,
                            _homeProvider.differData.isEmpty
                                ? 'Just Now'
                                : 'Last sync : ${_homeProvider.differData[0].date} - ${_homeProvider.differData[0].time}'),
                      ),
                    ),
                    hSpace(10),
                  ],
                ),
              ),
              hSpace(10),
              Container(
                margin:
                    const EdgeInsets.only(left: 8, right: 8, top: 8, bottom: 8),
                decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(10),
                    color: AppColors.lightGrey),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Padding(
                      padding: const EdgeInsets.only(left: 8, right: 8, top: 5),
                      child: GridView.builder(
                          gridDelegate:
                              const SliverGridDelegateWithFixedCrossAxisCount(
                                  crossAxisCount: 2,
                                  crossAxisSpacing: 8,
                                  mainAxisSpacing: 8,
                                  mainAxisExtent: 120),
                          itemCount: _homeProvider.summaryReport.length,
                          shrinkWrap: true,
                          physics: const BouncingScrollPhysics(),
                          itemBuilder: (BuildContext context, int pos) {
                            return listItem(
                              _homeProvider.summaryReport[pos].name ?? '',
                              _homeProvider.summaryReport[pos].count.toString(),
                              AppColors.lightOrange,
                              AppColors.white,
                              AppColors.red,
                              _homeProvider.summaryReport[pos].completedCount
                                  .toString(),
                              AppColors.black,
                            );
                          }),
                    ),
                    hSpace(10),
                    totalView(
                      'Total',
                      _homeProvider.result.isEmpty
                          ? '0'
                          : _homeProvider.result[0].kycrecordsinitiated
                              .toString(),
                      AppColors.blue,
                      AppColors.blue,
                      AppColors.white,
                      _homeProvider.differData.isEmpty
                          ? '0'
                          : _homeProvider.differData[0].kycrecordsinitiated
                              .toString(),
                    ),
                  ],
                ),
              ),
              hSpace(20),
              if (_homeProvider.result.isEmpty)
                const SizedBox()
              else
                Column(
                  children: [
                    Container(
                      margin: const EdgeInsets.only(left: 5, right: 5),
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
                                    _homeProvider.result.isEmpty
                                        ? '0'
                                        : _homeProvider.result[0]
                                            .kycrecordscustomeresignpending
                                            .toString(),
                                    AppColors.lightRed,
                                    AppColors.white,
                                    AppColors.red,
                                    _homeProvider.differData.isEmpty
                                        ? '0'
                                        : _homeProvider.differData[0]
                                            .kycrecordscustomeresignpending
                                            .toString(),
                                    AppColors.black,
                                  ),
                                  hSpace(8),
                                  listItem(
                                      'Submission Pending',
                                      _homeProvider.result.isEmpty
                                          ? '0'
                                          : _homeProvider.result[0]
                                              .kycrecordsadminsubmissionpending
                                              .toString(),
                                      AppColors.yellow,
                                      AppColors.yellow,
                                      AppColors.white,
                                      _homeProvider.differData.isEmpty
                                          ? '0'
                                          : _homeProvider.differData[0]
                                              .kycrecordsadminsubmissionpending
                                              .toString(),
                                      AppColors.white),
                                  hSpace(8),
                                  listItem(
                                      'SFTP Failed',
                                      _homeProvider.result.isEmpty
                                          ? '0'
                                          : _homeProvider
                                              .result[0].kycsftpfailed
                                              .toString(),
                                      AppColors.purple,
                                      AppColors.purple,
                                      AppColors.white,
                                      _homeProvider.differData.isEmpty
                                          ? '0'
                                          : _homeProvider
                                              .differData[0].kycsftpfailed
                                              .toString(),
                                      AppColors.white),
                                  hSpace(8),
                                  listItem(
                                      'SFTP Pending',
                                      _homeProvider.result.isEmpty
                                          ? '0'
                                          : _homeProvider
                                              .result[0].kycsftppending
                                              .toString(),
                                      AppColors.lightRed,
                                      AppColors.white,
                                      AppColors.red,
                                      _homeProvider.differData.isEmpty
                                          ? '0'
                                          : _homeProvider
                                              .differData[0].kycsftppending
                                              .toString(),
                                      AppColors.black),
                                  hSpace(8),
                                  listItem(
                                      'Approval Pending',
                                      _homeProvider.result.isEmpty
                                          ? '0'
                                          : _homeProvider.result[0]
                                              .kycrecordscustomerapprovalpending
                                              .toString(),
                                      AppColors.lightRed,
                                      AppColors.white,
                                      AppColors.red,
                                      _homeProvider.differData.isEmpty
                                          ? '0'
                                          : _homeProvider.differData[0]
                                              .kycrecordscustomerapprovalpending
                                              .toString(),
                                      AppColors.black),
                                  hSpace(8),
                                  listItem(
                                      'Kyc Hold',
                                      _homeProvider.result.isEmpty
                                          ? '0'
                                          : _homeProvider.result[0].kycholdcount
                                              .toString(),
                                      AppColors.purple,
                                      AppColors.purple,
                                      AppColors.white,
                                      _homeProvider.differData.isEmpty
                                          ? '0'
                                          : _homeProvider
                                              .differData[0].kycholdcount
                                              .toString(),
                                      AppColors.white),
                                ],
                              ),
                              wSpace(8),
                              Column(
                                children: [
                                  listItem(
                                      'Customer E-Signed',
                                      _homeProvider.result.isEmpty
                                          ? '0'
                                          : _homeProvider.result[0]
                                              .kycrecordscustomeresigned
                                              .toString(),
                                      AppColors.lightGreen,
                                      AppColors.white,
                                      AppColors.green,
                                      _homeProvider.differData.isEmpty
                                          ? '0'
                                          : _homeProvider.differData[0]
                                              .kycrecordscustomeresigned
                                              .toString(),
                                      AppColors.black),
                                  hSpace(8),
                                  listItem(
                                      'Submitted to KRA',
                                      _homeProvider.result.isEmpty
                                          ? '0'
                                          : _homeProvider.result[0]
                                              .kycrecordssubmittedtokra
                                              .toString(),
                                      AppColors.lightGreen,
                                      AppColors.white,
                                      AppColors.green,
                                      _homeProvider.differData.isEmpty
                                          ? '0'
                                          : _homeProvider.differData[0]
                                              .kycrecordssubmittedtokra
                                              .toString(),
                                      AppColors.black),
                                  hSpace(8),
                                  listItem(
                                      'SFTP Submitted',
                                      _homeProvider.result.isEmpty
                                          ? '0'
                                          : _homeProvider
                                              .result[0].kycsftpsubmitted
                                              .toString(),
                                      AppColors.lightGreen,
                                      AppColors.white,
                                      AppColors.green,
                                      _homeProvider.differData.isEmpty
                                          ? '0'
                                          : _homeProvider
                                              .differData[0].kycsftpsubmitted
                                              .toString(),
                                      AppColors.black),
                                  hSpace(8),
                                  listItem(
                                      'Records InProgress',
                                      _homeProvider.result.isEmpty
                                          ? '0'
                                          : _homeProvider
                                              .result[0].kycrecordsinprogress
                                              .toString(),
                                      AppColors.lightGreen,
                                      AppColors.white,
                                      AppColors.green,
                                      _homeProvider.differData.isEmpty
                                          ? '0'
                                          : _homeProvider.differData[0]
                                              .kycrecordsinprogress
                                              .toString(),
                                      AppColors.black),
                                  hSpace(8),
                                  listItem(
                                      'KYC Verified',
                                      _homeProvider.result.isEmpty
                                          ? '0'
                                          : _homeProvider
                                              .result[0].kycrecordskycverified
                                              .toString(),
                                      AppColors.lightGreen,
                                      AppColors.white,
                                      AppColors.green,
                                      _homeProvider.differData.isEmpty
                                          ? '0'
                                          : _homeProvider.differData[0]
                                              .kycrecordskycverified
                                              .toString(),
                                      AppColors.black),
                                  hSpace(8),
                                  listItem(
                                      'KYC Rejected',
                                      _homeProvider.result.isEmpty
                                          ? '0'
                                          : _homeProvider
                                              .result[0].kycrejectedcount
                                              .toString(),
                                      AppColors.red,
                                      AppColors.red,
                                      AppColors.white,
                                      _homeProvider.differData.isEmpty
                                          ? '0'
                                          : _homeProvider
                                              .differData[0].kycrejectedcount
                                              .toString(),
                                      AppColors.white),
                                ],
                              )
                            ],
                          ),
                          hSpace(10),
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

  Widget listItem(
      String title,
      String content,
      Color bgColor,
      Color circleTxtColor,
      Color circleColor,
      String differValue,
      Color txtColor) {
    return Container(
      width: MediaQuery.of(context).size.width * 0.47,
      padding: const EdgeInsets.all(8),
      decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(10), color: bgColor),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            title,
            textAlign: TextAlign.center,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: TextStyle(
              fontFamily: AppFonts.openSans,
              fontSize: 17.sp,
              fontStyle: FontStyle.normal,
              fontWeight: FontWeight.bold,
              color: txtColor,
            ),
          ),
          hSpace(5),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              CircleAvatar(
                backgroundColor: bgColor,
                radius: 30,
                child: Padding(
                  padding: const EdgeInsets.all(4),
                  child: Text(content,
                      style: TextStyle(
                        fontFamily: AppFonts.openSans,
                        fontSize: 17.sp,
                        fontStyle: FontStyle.normal,
                        fontWeight: FontWeight.bold,
                        color: txtColor,
                      )),
                ),
              ),
              differValue.isEmpty || differValue == '0'
                  ? CircleAvatar(
                      backgroundColor: bgColor,
                      radius: 30,
                      child: Padding(
                        padding: const EdgeInsets.all(4),
                        child: Text(differValue,
                            style: TextStyle(
                              fontFamily: AppFonts.openSans,
                              fontSize: 17.sp,
                              fontStyle: FontStyle.normal,
                              fontWeight: FontWeight.bold,
                              color: bgColor,
                            )),
                      ),
                    )
                  : CircleAvatar(
                      backgroundColor: circleColor,
                      radius: 30,
                      child: Padding(
                        padding: const EdgeInsets.all(4),
                        child: Text(differValue,
                            style: TextStyle(
                              fontFamily: AppFonts.openSans,
                              fontSize: 17.sp,
                              fontStyle: FontStyle.normal,
                              fontWeight: FontWeight.bold,
                              color: circleTxtColor,
                            )),
                      ),
                    )
            ],
          ),
        ],
      ),
    );
  }

  Widget totalView(String title, String content, Color bgColor, Color txtColor,
      Color circleColor, String differValue) {
    return Container(
      width: double.infinity,
      margin: const EdgeInsets.only(left: 8, right: 8),
      padding: const EdgeInsets.all(8),
      decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(10), color: bgColor),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            title,
            textAlign: TextAlign.center,
            style: AppTextStyle.txt16BoldWhite,
          ),
          hSpace(8),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              CircleAvatar(
                backgroundColor: bgColor,
                radius: 30,
                child: Padding(
                  padding: const EdgeInsets.all(4),
                  child: Text(content,
                      style: TextStyle(
                        fontFamily: AppFonts.openSans,
                        fontSize: 17.sp,
                        fontStyle: FontStyle.normal,
                        fontWeight: FontWeight.bold,
                        color: AppColors.white,
                      )),
                ),
              ),
              wSpace(20),
              differValue.isEmpty || differValue == '0'
                  ? CircleAvatar(
                      backgroundColor: bgColor,
                      radius: 30,
                      child: Padding(
                        padding: const EdgeInsets.all(4),
                        child: Text(differValue,
                            style: TextStyle(
                              fontFamily: AppFonts.openSans,
                              fontSize: 17.sp,
                              fontStyle: FontStyle.normal,
                              fontWeight: FontWeight.bold,
                              color: bgColor,
                            )),
                      ),
                    )
                  : CircleAvatar(
                      backgroundColor: circleColor,
                      radius: 30,
                      child: Padding(
                        padding: const EdgeInsets.all(4),
                        child: Text(differValue,
                            style: TextStyle(
                              fontFamily: AppFonts.openSans,
                              fontSize: 17.sp,
                              fontStyle: FontStyle.normal,
                              fontWeight: FontWeight.bold,
                              color: txtColor,
                            )),
                      ),
                    )
            ],
          ),
        ],
      ),
    );
  }

  void clearValues() {}
}
