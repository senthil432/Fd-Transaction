import 'dart:async';
import 'dart:convert';
import 'dart:io';
import 'package:device_info_plus/device_info_plus.dart';
import 'package:fd_transaction/model/token_res.dart';
import 'package:fd_transaction/services/api_urls.dart';
import 'package:fd_transaction/utils/storage/app_preference.dart';
import 'package:flutter/services.dart';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:intl/intl.dart';
import 'package:permission_handler/permission_handler.dart';
import 'package:rxdart/rxdart.dart';
import 'package:http/http.dart' as http;
import '../../model/kra_report_res.dart';

class LocalNotifications {
  static final FlutterLocalNotificationsPlugin
      _flutterLocalNotificationsPlugin = FlutterLocalNotificationsPlugin();
  static final onClickNotification = BehaviorSubject<String>();

  // on tap on any notification
  static void onNotificationTap(NotificationResponse notificationResponse) {
    onClickNotification.add(notificationResponse.payload!);
  }

  Future init() async {
    const AndroidInitializationSettings initializationSettingsAndroid =
        AndroidInitializationSettings('@mipmap/ic_launcher');

    print('Init Notification');

    const InitializationSettings initializationSettings =
        InitializationSettings(android: initializationSettingsAndroid);

    // request notification permissions
    /* _flutterLocalNotificationsPlugin
        .resolvePlatformSpecificImplementation<
            AndroidFlutterLocalNotificationsPlugin>()!
        .requestNotificationsPermission();*/

    _flutterLocalNotificationsPlugin.initialize(initializationSettings,
        onDidReceiveNotificationResponse: onNotificationTap,
        onDidReceiveBackgroundNotificationResponse: onNotificationTap);

    // Check for exact alarm permission (API 33+)
    if (Platform.isAndroid && await _needsExactAlarmPermission()) {
      await _requestExactAlarmPermission();
    }
  }

  Future<bool> _needsExactAlarmPermission() async {
    if (Platform.isAndroid) {
      final deviceInfo = DeviceInfoPlugin();
      final androidInfo = await deviceInfo.androidInfo;
      if (androidInfo.version.sdkInt >= 33) {
        // Check for SCHEDULE_EXACT_ALARM permission on Android 13+
        return !(await Permission.scheduleExactAlarm.isGranted);
      }
    }
    return false;
  }

  Future<void> _requestExactAlarmPermission() async {
    try {
      if (await Permission.scheduleExactAlarm.isDenied) {
        // Open the settings page for the user to grant the exact alarm permission
        await openAppSettings();
      }
    } on PlatformException catch (e) {
      // print("Failed to request exact alarm permission: $e");
    }
  }

  Future startPeriodicNotifications() async {
    // Timer.periodic(const Duration(minutes: 1), (timer) async {
    //  await getKRARecordDetails();
    //  await showFullScreenAlarm();
    // await showIntervalNotification();
    // });
  }

  Future<void> showIntervalNotification(String title, String message) async {
    await _flutterLocalNotificationsPlugin.show(
      0,
      title,
      message,
      const NotificationDetails(
        android: AndroidNotificationDetails(
          'boharr_channel',
          'boharr_track',
          channelDescription: 'boharr transaction track',
          importance: Importance.defaultImportance,
          priority: Priority.defaultPriority,
        ),
      ),
    );
  }

  Future<void> tokenApi() async {
    Map<String, String> input = {
      "partnerCode": "SANDBOXFD",
      "entityCode": "FDUAT",
      "productCode": "FD",
      "partnerUserName": "3975169382",
      "partnerPassword": "bH1Ys3\$tXd8(wq@Y"
    };

    Map<String, String> headers = {
      'Content-Type': 'application/json',
    };

    // Time
    DateTime now = DateTime.now();
    String time = DateFormat('hh:mm a').format(now);

    // App Preference
    var pref = await AppSharedPref.getInstance();
    await pref.initSetup();

    final response = await http.post(Uri.parse(baseUrl + apiToken),
        headers: headers, body: json.encode(input));

    if (response.statusCode == 200) {
      final data = jsonDecode(response.body);
      final tokenRes = TokenRes.fromJson(data);

      await getKRARecordDetails(tokenRes.accessToken ?? '', time);
    } else {
      showGroupedNotification(
          pref.notificationId,
          'Boharr Track - $time - Auth Failed',
          '${pref.notificationId}.boharr transaction token status code - ${response.statusCode}');
      pref.notificationId ++;
    }
  }

  Future<void> getKRARecordDetails(String token, String time) async {
    // App Preference
    var pref = await AppSharedPref.getInstance();
    await pref.initSetup();
    int count = pref.kycRecords;

    if (token.isEmpty) {
      showGroupedNotification(
          pref.notificationId,
          'Boharr Track - $time - Empty Token',
          '${pref.notificationId}.boharr transaction track token is empty');
      pref.notificationId ++;
      return;
    }

    Map<String, String> headers = {
      'Content-Type': 'application/json',
      'Authorization': 'Bearer $token',
    };

    final response =
        await http.get(Uri.parse(baseUrl + apiKRARecord), headers: headers);

    if (response.statusCode == 200) {
      final data = jsonDecode(response.body);
      final recordRes = KRAReportDataRes.fromJson(data);

      int existCount = 0;
      if (count != 0) {
        existCount = recordRes.result?[0].kycrecordsinitiated! ?? 0 - count;
      }

      String title =
          'Boharr - $time - Total ${recordRes.result?[0].kycrecordsinitiated ?? '0'} ($existCount)';
      String message =
          '${pref.notificationId}.boharr transaction api status code - ${response.statusCode}';

      showGroupedNotification(pref.notificationId, title, message);

      pref.kycRecords = recordRes.result?[0].kycrecordsinitiated ?? 0;
      pref.notificationId ++;

    } else {
      showGroupedNotification(
          pref.notificationId,
          'Boharr Track - $time - Records Failed',
          '${pref.notificationId}.boharr transaction track notification triggered');
      pref.notificationId ++;
    }
  }

  Future<void> showGroupedNotification(
      int id, String title, String body) async {
    const String groupKey = 'com.example.boharr.track';

    const AndroidNotificationDetails androidNotificationDetails =
        AndroidNotificationDetails(
      'boharr_channel',
      'Boharr Track',
      channelDescription: 'Channel for boharr track',
      importance: Importance.high,
      priority: Priority.high,
      groupKey: groupKey,
    );

    const NotificationDetails notificationDetails =
        NotificationDetails(android: androidNotificationDetails);

    // Send individual notification with a unique ID each time
    await _flutterLocalNotificationsPlugin.show(
      id, // unique id for each notification
      title,
      body,
      notificationDetails,
    );

    // Create a summary notification to display the group
    await _flutterLocalNotificationsPlugin.show(
      0, // The ID of the summary notification
      'Boharr Track',
      'You have multiple notifications',
      NotificationDetails(
        android: AndroidNotificationDetails(
          'boharr_channel',
          'Boharr Track',
          channelDescription: 'boharr transaction track',
          styleInformation: InboxStyleInformation(
            [], // Can include titles of each notification
            contentTitle: 'Boharr Track',
            summaryText: 'You have ${id + 1} new notifications',
          ),
          groupKey: groupKey,
          setAsGroupSummary: true, // Set this as the summary notification
        ),
      ),
    );
  }

  Future<void> showGroupNotification(int id, String title, String body) async {
    const String groupKey = 'com.example.GROUP_KEY'; // Unique key for the group

    const AndroidNotificationDetails androidNotificationDetails =
    AndroidNotificationDetails(
      'grouped_channel_id',
      'Grouped Notifications',
      channelDescription: 'Channel for grouped notifications',
      importance: Importance.high,
      priority: Priority.high,
      groupKey: groupKey,
    );

    const NotificationDetails notificationDetails =
    NotificationDetails(android: androidNotificationDetails);

    // Send individual notification with a unique ID each time
    await _flutterLocalNotificationsPlugin.show(
      id, // unique id for each notification
      title,
      body,
      notificationDetails,
    );

    // Create a summary notification to display the group
    await _flutterLocalNotificationsPlugin.show(
      0, // The ID of the summary notification
      'Grouped Notifications',
      'You have multiple notifications',
      NotificationDetails(
        android: AndroidNotificationDetails(
          'grouped_channel_id',
          'Grouped Notifications',
          channelDescription: 'Channel for grouped notifications',
          styleInformation: InboxStyleInformation(
            [], // Can include titles of each notification
            contentTitle: 'Grouped Notifications',
            summaryText: 'You have ${id + 1} new notifications',
          ),
          groupKey: groupKey,
          setAsGroupSummary: true, // Set this as the summary notification
        ),
      ),
    );
  }

}
