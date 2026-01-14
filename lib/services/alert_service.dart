import 'package:shared_preferences/shared_preferences.dart';

class AlertService {
  static Future<void> checkAlert(int totalSeconds) async {
    final prefs = await SharedPreferences.getInstance();
    final last = prefs.getInt("lastAlert") ?? 0;

    final hours = (totalSeconds / 3600).floor();
    final milestone = (hours ~/ 250) * 250;

    if (milestone > last && milestone > 0) {
      prefs.setInt("lastAlert", milestone);
      // Show dialog / notification
    }
  }
}
