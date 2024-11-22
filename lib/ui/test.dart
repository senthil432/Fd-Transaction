import 'dart:async';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';

class Test {
  static final FlutterLocalNotificationsPlugin
  _flutterLocalNotificationsPlugin = FlutterLocalNotificationsPlugin();



  // to show periodic notification at regular interval
  static Future showPeriodicNotifications({
    required String title,
    required String body,
    required String payload,
  }) async {
    // print('Periodic Notification');
    const AndroidNotificationDetails androidNotificationDetails =
    AndroidNotificationDetails(
        'boharr_channel',
        'boharr_track',
        channelDescription: 'boharr transaction track',
        importance: Importance.max,
        priority: Priority.high,
        ticker: 'ticker');

    const NotificationDetails notificationDetails =
    NotificationDetails(android: androidNotificationDetails);

    await _flutterLocalNotificationsPlugin.periodicallyShow(
        1,
        title,
        body,
        RepeatInterval.everyMinute,
        notificationDetails,
        androidScheduleMode: AndroidScheduleMode.exactAllowWhileIdle,
        payload: payload);
  }





  // show a simple notification
  static Future showSimpleNotification({
    required String title,
    required String body,
    required String payload,
  }) async {
    const AndroidNotificationDetails androidNotificationDetails =
    AndroidNotificationDetails('your channel id',
        'your channel name',
        channelDescription: 'your channel description',
        importance: Importance.max,
        priority: Priority.high,
        ticker: 'ticker');
    const NotificationDetails notificationDetails =
    NotificationDetails(android: androidNotificationDetails);
    await _flutterLocalNotificationsPlugin
        .show(0, title, body, notificationDetails, payload: payload);
  }




  Future startPeriodicNotifications() async {
    Timer.periodic(const Duration(minutes: 1), (timer) async {
      //  await getKRARecordDetails();
      //  await showFullScreenAlarm();
      // await showIntervalNotification();
    });
  }




  Future<void> showIntervalNotification() async {
    await _flutterLocalNotificationsPlugin.show(
      0,
      'Boharr Track',
      'boharr transaction track notification triggered',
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




  Future<void> showFullScreenAlarm() async {
    const AndroidNotificationDetails androidPlatformChannelSpecifics =
    AndroidNotificationDetails(
      'boharr_channel',
      'boharr_track',
      channelDescription: 'boharr transaction track',
      importance: Importance.max,
      priority: Priority.high,
      fullScreenIntent: true, // Set to true to open in full-screen mode
    );

    const NotificationDetails platformChannelSpecifics =
    NotificationDetails(android: androidPlatformChannelSpecifics);

    await _flutterLocalNotificationsPlugin.show(
      0,
      'Boharr Track',
      'boharr trans',
      platformChannelSpecifics,
    );
  }




  Future<void> showFullScreenNotification() async {
    const String bigPicturePath = 'big_picture'; // Example name for the drawable image in res/drawable
    const AndroidNotificationDetails androidPlatformChannelSpecifics =
    AndroidNotificationDetails(
      'full_screen_channel_id',
      'Full Screen Notifications',
      channelDescription: 'Channel for full-screen notifications',
      priority: Priority.high,
      importance: Importance.max,
      fullScreenIntent: true,              // Enable full-screen intent
      styleInformation: BigPictureStyleInformation(
        DrawableResourceAndroidBitmap(bigPicturePath), // Use the image here
        contentTitle: 'Incoming Call',
        summaryText: 'John Doe is calling',
        htmlFormatContentTitle: true,
        htmlFormatSummaryText: true,
      ),
    );

    const NotificationDetails platformChannelSpecifics =
    NotificationDetails(android: androidPlatformChannelSpecifics);

    await _flutterLocalNotificationsPlugin.show(
      0,
      'Full Screen Notification',
      'This is a full-screen notification with an image.',
      platformChannelSpecifics,
    );
  }


/*  Future<void> tokenApi() async {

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

    final response = await http.post(Uri.parse(baseUrl + apiToken),
      headers: headers,
      body: json.encode(input),);

    print('TokenRes -- ${response.body}');

    final data = jsonDecode(response.body);
    final tokenRes = TokenRes.fromJson(data);

    print('TokenRes -- ${tokenRes}');

    if (response.statusCode == 200) {
      final data = jsonDecode(response.body);
      final tokenRes = TokenRes.fromJson(data);

      showIntervalNotification('Boharr Track - Auth Success');
      await getKRARecordDetails(tokenRes.accessToken ?? '');
      print('Token: ${tokenRes.accessToken}');
      print('SuccessToken:  $tokenRes');

    } else {
      showIntervalNotification('Boharr Track - Auth Failed');
    }
  }


  Future<void> getKRARecordDetails(String token) async {

    print('Record Api Call');

    Map<String, String> headers = {
      'Content-Type': 'application/json',
      'Authorization': 'Bearer $token',
    };

    print('Headers -- ${headers}');

    final response = await http.get(Uri.parse(baseUrl + apiKRARecord),
        headers: headers);

    print('RecordRes -- ${response.body}');

    if (response.statusCode == 200) {
      final data = jsonDecode(response.body);
      final recordRes = KRAReportDataRes.fromJson(data);

      showIntervalNotification('Boharr Track - Total ( ${recordRes.result?[0].kycrecordsinitiated ?? '0'} )');

    } else {

      showIntervalNotification('Boharr Track - Records Failed');
    }
  }*/
}