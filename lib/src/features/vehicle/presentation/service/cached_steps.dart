import 'package:shared_preferences/shared_preferences.dart';

class StepsCache {
  static const String _isStepsLockedKey = 'isStepsLocked';
  static const String _lastStepKey = 'lastStep';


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


  // ================== lastStep ==================

  /// حفظ آخر خطوة
  static Future<void> saveLastStep(int step) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setInt(_lastStepKey, step);
  }

  /// جلب آخر خطوة
  static Future<int> getLastStep() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getInt(_lastStepKey) ?? 0;
  }

  /// حذف آخر خطوة
  static Future<void> clearLastStep() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.remove(_lastStepKey);
  }

  /// تنظيف الكل (اختياري)
  static Future<void> clearAll() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.remove(_isStepsLockedKey);
    await prefs.remove(_lastStepKey);
  }
}
