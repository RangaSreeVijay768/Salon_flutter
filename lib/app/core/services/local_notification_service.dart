//
// import 'dart:io';
//
// import 'package:flutter/services.dart';
// import 'package:flutter_local_notifications/flutter_local_notifications.dart';
// import 'package:open_file/open_file.dart';
// import 'package:url_launcher/url_launcher.dart';
//
// import '../logger/log.dart';
//
// final FlutterLocalNotificationsPlugin flutterLocalNotificationsPlugin =
// FlutterLocalNotificationsPlugin();
//
// class LocalNotificationService {
//   static int notificationId = 0;
//
//   static initialize() async {
//     const AndroidInitializationSettings initializationSettingsAndroid =
//     AndroidInitializationSettings('@mipmap/ic_launcher');
//
//     const DarwinInitializationSettings initializationSettingsDarwin =
//     DarwinInitializationSettings();
//
//     const InitializationSettings initializationSettings = InitializationSettings(
//       android: initializationSettingsAndroid,
//       iOS: initializationSettingsDarwin,
//     );
//
//     await flutterLocalNotificationsPlugin.initialize(
//       initializationSettings,
//       onDidReceiveNotificationResponse: _onSelectNotification,
//     );
//   }
//
//   static Future<void> showDownloadCompletedNotification(
//       String title, String filePath) async {
//     final AndroidNotificationDetails androidPlatformChannelSpecifics =
//     AndroidNotificationDetails(
//       'completed_download_channel',
//       'Download Completed',
//       channelDescription: 'Notification for completed downloads',
//       channelShowBadge: true,
//       importance: Importance.high,
//       priority: Priority.high,
//       showWhen: true,
//       ticker: 'Download Completed',
//     );
//
//     final NotificationDetails platformChannelSpecifics =
//     NotificationDetails(android: androidPlatformChannelSpecifics);
//
//     await flutterLocalNotificationsPlugin.show(
//       _generateUniqueNotificationId(),
//       '$title downloaded successfully!',
//       'Click to view the file\nYou can find it in your file downloads',
//       platformChannelSpecifics,
//       payload: filePath,
//     );
//   }
//
//   static Future<void> _onSelectNotification(
//       NotificationResponse notificationResponse) async {
//     final payload = notificationResponse.payload;
//     if (payload != null && payload.isNotEmpty) {
//       OpenFile.open(payload);
//     }
//   }
//
//
//
//   static int _generateUniqueNotificationId() {
//     notificationId++;
//     return notificationId;
//   }
//
//
//   static Future<void> sendNotification({
//     required String title,
//     required String body,
//     String channelId = 'default_channel',
//     String channelName = 'General Notifications',
//     String? channelDescription,
//     String? payload,
//   }) async {
//     try {
//       final AndroidNotificationDetails androidDetails =
//       AndroidNotificationDetails(
//         channelId,
//         channelName,
//         channelDescription: channelDescription,
//         importance: Importance.high,
//         priority: Priority.high,
//       );
//
//       final NotificationDetails platformDetails =
//       NotificationDetails(android: androidDetails);
//
//       await flutterLocalNotificationsPlugin.show(
//         _generateUniqueNotificationId(),
//         title,
//         body,
//         platformDetails,
//         payload: payload,
//       );
//     } catch (e) {
//       print('Error sending notification: $e');
//     }
//   }
//
//
// }
