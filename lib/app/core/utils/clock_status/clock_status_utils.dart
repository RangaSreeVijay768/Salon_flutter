import 'package:shared_preferences/shared_preferences.dart';

class ClockStatusUtils {
  static const String clockStatusKey = 'isClockedIn';

  static Future<void> setClockedIn(bool isClockedIn) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool(clockStatusKey, isClockedIn);
  }

  static Future<bool> isClockedIn() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getBool(clockStatusKey) ?? false; // default is logged out
  }
}
