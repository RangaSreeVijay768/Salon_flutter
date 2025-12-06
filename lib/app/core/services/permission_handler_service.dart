// import 'dart:io';
// import 'package:injectable/injectable.dart';
// import 'package:permission_handler/permission_handler.dart';
//
// Future<bool> requestPermission() async {
//   if (Platform.isAndroid) {
//     // Handle notification permission for Android 13+
//     if (await Permission.notification.isGranted) {
//       return true;
//     }
//     if (await Permission.notification.request().isGranted) {
//       return true;
//     } else {
//       return false;
//     }
//   } else if (Platform.isIOS) {
//     // Handle location permission for iOS
//     var status = await Permission.locationWhenInUse.status;
//
//     if (status.isGranted) {
//       return true;
//     }
//
//     // Request "When In Use" location permission
//     if (await Permission.locationWhenInUse.request().isGranted) {
//       return true;
//     }
//
//     // (Optional) if you also want to ask for Always-on location:
//     // if (await Permission.locationAlways.request().isGranted) {
//     //   return true;
//     // }
//
//     return false;
//   }
//
//   return false; // Other platforms
// }
