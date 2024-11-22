import 'package:flutter/material.dart';
import 'package:permission_handler/permission_handler.dart';
import 'package:workmanager/workmanager.dart';
import '../utils/constants/app_colors.dart';
import '../utils/constants/app_text_style.dart';
import '../utils/di/app_di.dart';
import '../utils/storage/app_preference.dart';

abstract class BasePage extends StatefulWidget {
  const BasePage({super.key});
}

abstract class BaseState<Page extends BasePage> extends State<Page> {
  AppSharedPref pref = getIt<AppSharedPref>();

  hideKeyboard() {
    FocusScope.of(context).unfocus();
  }

  Widget divider() {
    return Divider(
      thickness: 0.5,
      color: Colors.grey[400],
    );
  }
}

mixin BasicPage<Page extends BasePage> on BaseState<Page> {
  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        FocusScope.of(context).unfocus();
      },
      child: Scaffold(
        resizeToAvoidBottomInset: true,
        backgroundColor: bgColor(),
        appBar: appBar(),
        drawer: drawer(),
        body: SafeArea(child: body()),
        bottomNavigationBar: bottomNav(),
      ),
    );
  }

  Color bgColor() {
    return AppColors.background;
  }

  Widget hSpace(double height) {
    return SizedBox(
      height: height,
    );
  }

  Widget wSpace(double width) {
    return SizedBox(
      width: width,
    );
  }

  Future<bool> onWillPop() {
    return Future.value(true);
  }

  PreferredSizeWidget? appBar() {
    return null;
  }

  Widget? drawer() {
    return null;
  }

  Widget body();

  Widget? bottomNav() {
    return null;
  }

  void alertDialog(String title, String message, Function() onYes) {
    showDialog(
        context: context,
        builder: (context) => AlertDialog(
          backgroundColor: AppColors.white,
            title: Text(
              title,
              style: AppTextStyle.txt16Black,
            ),
            content: Text(
              message,
              style: AppTextStyle.txt16Black
            ),
            actions: [
              TextButton(
                onPressed: () {
                  Navigator.pop(context);
                },
                child:  Text(
                  'Cancel',
                  style:AppTextStyle.txt16Black
                ),
              ),
              TextButton(
                onPressed: () {
                  onYes();
                },
                child:  Text(
                  'Ok',
                  style: AppTextStyle.txt16Black,
                ),
              ),
            ]));
  }


  Future<void> notificationPermission() async {
    const permission = Permission.notification;

    if (await permission.isDenied) {
      final result = await permission.request();

      if (result.isGranted) {
        // WorkManager Register
        Workmanager().registerPeriodicTask(
            "BoharrTrack",
            "TrackNotification",
            frequency: const Duration(minutes: 15)
        );

        print('Work Registered');

      } else if (result.isDenied) {
        await permission.request();
      } else if (result.isPermanentlyDenied) {
        openAppSettings();
      }
    }
  }
}
