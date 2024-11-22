import 'package:fd_transaction/provider/fd_payment_provider.dart';
import 'package:fd_transaction/provider/fd_transaction_provider.dart';
import 'package:fd_transaction/provider/home_provider.dart';
import 'package:fd_transaction/provider/validate_product_provider.dart';
import 'package:fd_transaction/ui/home/home_page.dart';
import 'package:fd_transaction/ui/intro/splash_page.dart';
import 'package:fd_transaction/utils/constants/app_loader.dart';
import 'package:fd_transaction/utils/di/app_di.dart';
import 'package:fd_transaction/utils/notification/local_notification.dart';
import 'package:fd_transaction/utils/router/app_router.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:get/get.dart';
import 'package:overlay_support/overlay_support.dart';
import 'package:provider/provider.dart';
import 'package:responsive_sizer/responsive_sizer.dart';
import 'package:workmanager/workmanager.dart';

FlutterLocalNotificationsPlugin flutterLocalNotificationsPlugin =
    FlutterLocalNotificationsPlugin();

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await setPreferredOrientations();
  await setupLocator();

  await LocalNotifications().init();

  Workmanager().initialize(callbackDispatcher, isInDebugMode: false);

  var initialNotification =
      await flutterLocalNotificationsPlugin.getNotificationAppLaunchDetails();

  if (initialNotification?.didNotificationLaunchApp == true) {
    Future.delayed(const Duration(seconds: 1), () {
      Get.toNamed(HomePage.id);
    });
  }

  runApp(const MyApp());
}

@pragma('vm:entry-point')
void callbackDispatcher() {
  Workmanager().executeTask((task, inputData) async {
    try {
      //  print('Task Execute Start');
      //  await LocalNotifications().showIntervalNotification('Boharr Track');

      // Get the current hour
      final now = DateTime.now();
      final hour = now.hour;

      // Define the "do-not-disturb" period (11 PM to 8 AM)
      const doNotDisturbStart = 23; // 11 PM
      const doNotDisturbEnd = 8; // 8 AM

      // Check if the current hour is within the "do-not-disturb" period
      if (hour >= doNotDisturbStart || hour < doNotDisturbEnd) {
       // print("It's within the do-not-disturb hours. No notification sent.");
        return Future.value(true); // Complete the task without sending a notification
      }

      await LocalNotifications().tokenApi();

      //  print('Task Execute End');

      return Future.value(true); // Task succeeded
    } catch (e) {
      //  print('Error : $e');
      return Future.value(false); // Task failed
    }
  });
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => HomeProvider()),
        ChangeNotifierProvider(create: (_) => FDTransactionProvider()),
        ChangeNotifierProvider(create: (_) => FdPaymentProvider()),
        ChangeNotifierProvider(create: (_) => ValidateProductProvider()),
      ],
      child: ResponsiveSizer(builder: (context, orientation, screenType) {
        return OverlaySupport.global(
          child: GetMaterialApp(
            debugShowCheckedModeBanner: false,
            title: 'Fd Transaction',
            theme: ThemeData(
              useMaterial3: true,
              cardTheme: const CardTheme(surfaceTintColor: Colors.white),
            ),
            builder: (context, child) {
              return MediaQuery(
                data: MediaQuery.of(context).copyWith(textScaleFactor: 1),
                child: LoaderView(
                  child: child!,
                ),
              );
            },
            onGenerateRoute: AppRouter.generateRoute,
            home: const SplashPage(),
          ),
        );
      }),
    );
  }
}

Future<void> setPreferredOrientations() {
  return SystemChrome.setPreferredOrientations([
    DeviceOrientation.portraitUp,
  ]);
}
