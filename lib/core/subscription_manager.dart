import 'package:shared_preferences/shared_preferences.dart';

class SubscriptionManager {
  static Future<bool> isActive() async {
    final prefs = await SharedPreferences.getInstance();
    final expiry = prefs.getInt("subscriptionExpiry");
    if (expiry == null) return false;
    return DateTime.now().millisecondsSinceEpoch < expiry;
  }

  static Future<void> activate30Days() async {
    final prefs = await SharedPreferences.getInstance();
    final expiry =
        DateTime.now().add(const Duration(days: 30)).millisecondsSinceEpoch;
    await prefs.setInt("subscriptionExpiry", expiry);
  }
}
