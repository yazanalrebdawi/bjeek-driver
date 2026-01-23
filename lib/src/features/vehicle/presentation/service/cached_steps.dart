import 'package:shared_preferences/shared_preferences.dart';

class StepsCache {
  static const String _isStepsLockedKey = 'isStepsLocked';

  /// حفظ قيمة isStepsLocked
  static Future<void> saveIsStepsLocked(bool value) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool(_isStepsLockedKey, value);
  }

  /// جلب قيمة isStepsLocked
  static Future<bool> getIsStepsLocked() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getBool(_isStepsLockedKey) ?? false;
  }

  /// حذف القيمة (اختياري)
  static Future<void> clearIsStepsLocked() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.remove(_isStepsLockedKey);
  }
}
